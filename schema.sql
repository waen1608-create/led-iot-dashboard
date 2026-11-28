-- ===================================================================
--  SQL คำสั่งสร้างตารางสำหรับ IoT Hand LED Dashboard บน Supabase
--  วิธีใช้: 
--    1. ไปที่ Supabase (supabase.com) -> เลือกโปรเจกต์ของคุณ
--    2. เมนูด้านซ้ายคลิก "SQL Editor"
--    3. วางโค้ดนี้ลงไป แล้วกดปุ่ม "RUN"
-- ===================================================================

-- 1. สร้างตาราง hand_led_logs
create table if not exists hand_led_logs (
    id bigint generated always as identity primary key,
    created_at timestamp with time zone default timezone('utc'::text, now()) not null,
    distance numeric(6, 2),        -- ระยะห่างระหว่างนิ้ว (px)
    brightness integer,            -- ค่า PWM (0 - 255)
    percent integer                -- ความสว่าง (0 - 100%)
);

-- 2. เปิดใช้งาน Realtime สำหรับตารางนี้ (เพื่อให้หน้าเว็บอัปเดตแบบสดๆ ทันที)
alter publication supabase_realtime add table hand_led_logs;

-- 3. เปิดสิทธิ์ให้หน้าเว็บและ Python อ่าน/เขียนข้อมูลได้ (RLS Policy)
alter table hand_led_logs enable row level security;

create policy "Allow all insert"
on hand_led_logs for insert
to anon
with check (true);

create policy "Allow all select"
on hand_led_logs for select
to anon
using (true);

