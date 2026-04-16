use homework_ss3;
set SQL_SAFE_UPDATES = 0;

-- 1. Cau truc bang ban dau
CREATE TABLE SHIPPERS (
ShipperID INT PRIMARY KEY auto_increment,
ShipperName VARCHAR(255),
Phone VARCHAR(20)
);

-- 2. DÒNG LỆNH LÔI 1: Hệ thong bao "Syntax Error"
-- giá trị giao hàng nhanh bị thiếu lỗi nháy đơn kết thúc
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Giao Hang Nhanh', '0901234567' );

-- 3. DÒNG LỆNH LÔI 2: Hệ thông chạy được nhưng dữ liệu bị "Kẹt" (Thiêu thông tin)
-- tại vì giá trị thêm vào thiếu dữ liệu cho phone và phần tạo bảng thiếu ràng buộc not null cho sdt
INSERT INTO SHIPPERS (ShipperName, Phone)
VALUES ('Viettel Post' , '0123456975');

-- thêm ràng buộc cho phone và shippername
ALTER TABLE SHIPPERS
MODIFY Phone VARCHAR(20) NOT NULL,
MODIFY ShipperName VARCHAR(255) NOT NULL;