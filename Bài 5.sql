-- Bản chất room_id NOT IN (SELECT room_id FROM Bookings) thì sẽ truy xuất toàn bộ bảng Booking 
-- Trong khi truy xuất thì nếu có 1 cái null thì sẽ trả về giá trị là unkown -> chỉ cần có 1 cái unknown trong where thì sẽ bị loại -> sẽ trả về 0 records
-- Cách sửa:
SELECT r.room_id, r.room_name
FROM Rooms r
LEFT JOIN Bookings b 
ON r.room_id = b.room_id
WHERE b.room_id IS NULL;

