-- Database creation
CREATE DATABASE IF NOT EXISTS QuanLySinhVien;
USE QuanLySinhVien;

-- 1. KHOA
CREATE TABLE Khoa (
    MaKhoa     VARCHAR(10) PRIMARY KEY,
    TenKhoa    VARCHAR(100) NOT NULL
);

-- 2. DON VI CAP BANG
CREATE TABLE DonViCapBang (
    MaDonVi    VARCHAR(10) PRIMARY KEY,
    TenDonVi   VARCHAR(100) NOT NULL
);

-- 3. KHOA HOC
CREATE TABLE KhoaHoc (
    MaKhoaHoc  VARCHAR(10) PRIMARY KEY,
    NamBatDau  INT NOT NULL,
    NamKetThuc INT NOT NULL
);

-- 4. NGANH
CREATE TABLE Nganh (
    MaNganh    VARCHAR(10) PRIMARY KEY,
    MaKhoa     VARCHAR(10) NOT NULL,
    TenNganh   VARCHAR(100) NOT NULL,
    FOREIGN KEY (MaKhoa) REFERENCES Khoa(MaKhoa)
);

-- 5. MON HOC
CREATE TABLE MonHoc (
    MaMonHoc   VARCHAR(10) PRIMARY KEY,
    MaKhoa     VARCHAR(10) NOT NULL,
    TenMonHoc  VARCHAR(100) NOT NULL,
    TongSoTiet INT NOT NULL,
    SoTinChi   INT NOT NULL,
    FOREIGN KEY (MaKhoa) REFERENCES Khoa(MaKhoa)
);

-- 6. GIANG VIEN
CREATE TABLE GiangVien (
    MaGV      VARCHAR(10) PRIMARY KEY,
    MaKhoa    VARCHAR(10) NOT NULL,
    TenGV     VARCHAR(100) NOT NULL,
    Email     VARCHAR(100),
    HocVi     VARCHAR(50),
    FOREIGN KEY (MaKhoa) REFERENCES Khoa(MaKhoa)
);

-- 7. CHUONG TRINH HOC
CREATE TABLE ChuongTrinhHoc (
    MaCTH     VARCHAR(10) PRIMARY KEY,
    MaNganh   VARCHAR(10) NOT NULL,
    MaDonVi   VARCHAR(10) NOT NULL,
    TenCTH    VARCHAR(100) NOT NULL,
    SoTinChi  INT NOT NULL,
    FOREIGN KEY (MaNganh) REFERENCES Nganh(MaNganh),
    FOREIGN KEY (MaDonVi) REFERENCES DonViCapBang(MaDonVi)
);

-- 8. LOP
CREATE TABLE Lop (
    MaLop      VARCHAR(10) PRIMARY KEY,
    MaCTH      VARCHAR(10) NOT NULL,
    MaKhoaHoc  VARCHAR(10) NOT NULL,
    TenLop     VARCHAR(100) NOT NULL,
    FOREIGN KEY (MaCTH)     REFERENCES ChuongTrinhHoc(MaCTH),
    FOREIGN KEY (MaKhoaHoc) REFERENCES KhoaHoc(MaKhoaHoc)
);

-- 9. SINH VIEN
CREATE TABLE SinhVien (
    MaSV      VARCHAR(10) PRIMARY KEY,
    MaLop     VARCHAR(10) NOT NULL,
    HoVaTen   VARCHAR(100) NOT NULL,
    NgaySinh  DATE,
    Email     VARCHAR(100),
    FOREIGN KEY (MaLop) REFERENCES Lop(MaLop)
);

-- 10. THOI KHOA BIEU
CREATE TABLE ThoiKhoaBieu (
    MaTKB     VARCHAR(10) PRIMARY KEY,
    MaMonHoc  VARCHAR(10) NOT NULL,
    MaGV      VARCHAR(10) NOT NULL,
    MaLop     VARCHAR(10) NOT NULL,
    PhongHoc  VARCHAR(50),
    SoTietBuoi INT,
    FOREIGN KEY (MaMonHoc) REFERENCES MonHoc(MaMonHoc),
    FOREIGN KEY (MaGV)     REFERENCES GiangVien(MaGV),
    FOREIGN KEY (MaLop)    REFERENCES Lop(MaLop)
);

-- 11. DIEM SO
CREATE TABLE DiemSo (
    MaDiemSo    VARCHAR(10) PRIMARY KEY,
    MaMonHoc    VARCHAR(10) NOT NULL,
    MaSV        VARCHAR(10) NOT NULL,
    DiemQT      DECIMAL(4,2),
    DiemThi     DECIMAL(4,2),
    DiemTongKet DECIMAL(4,2),
    KetQua      VARCHAR(20),
    FOREIGN KEY (MaMonHoc) REFERENCES MonHoc(MaMonHoc),
    FOREIGN KEY (MaSV)     REFERENCES SinhVien(MaSV)
);

-- Sample data
INSERT INTO Khoa (MaKhoa, TenKhoa) VALUES
('CNTT', 'Khoa Công Nghệ Thông Tin'),
('QTKD', 'Khoa Quản Trị Kinh Doanh'),
('DDT',  'Khoa Điện - Điện Tử');

INSERT INTO DonViCapBang (MaDonVi, TenDonVi) VALUES
('DV01', 'Trường Đại học Quốc gia Hà Nội'),
('DV02', 'Trường Đại học Bách Khoa Hà Nội');

INSERT INTO KhoaHoc (MaKhoaHoc, NamBatDau, NamKetThuc) VALUES
('K2021', 2021, 2025),
('K2022', 2022, 2026);

INSERT INTO Nganh (MaNganh, MaKhoa, TenNganh) VALUES
('CNTT01', 'CNTT', 'Công nghệ thông tin'),
('CNTT02', 'CNTT', 'Khoa học dữ liệu'),
('QTKD01', 'QTKD', 'Quản trị kinh doanh'),
('DDT01',  'DDT',  'Kỹ thuật điện tử viễn thông');

INSERT INTO MonHoc (MaMonHoc, MaKhoa, TenMonHoc, TongSoTiet, SoTinChi) VALUES
('IT001', 'CNTT', 'Lập trình Python', 45, 3),
('IT002', 'CNTT', 'Cơ sở dữ liệu', 45, 3),
('IT003', 'CNTT', 'Cấu trúc dữ liệu và giải thuật', 60, 4),
('BA001', 'QTKD', 'Nguyên lý kế toán', 45, 3),
('EE001', 'DDT',  'Mạch điện tử', 60, 4),
('EE002', 'DDT',  'Truyền thông số', 45, 3);

INSERT INTO GiangVien (MaGV, MaKhoa, TenGV, Email, HocVi) VALUES
('GV001', 'CNTT', 'Nguyễn Văn An', 'an.nguyen@univ.edu', 'Thạc sĩ'),
('GV002', 'CNTT', 'Trần Thị Bình', 'binh.tran@univ.edu', 'Tiến sĩ'),
('GV003', 'QTKD', 'Phạm Quốc Cường', 'cuong.pham@univ.edu', 'Thạc sĩ'),
('GV004', 'DDT',  'Lê Thị Duyên', 'duyen.le@univ.edu', 'Tiến sĩ'),
('GV005', 'DDT',  'Hoàng Văn Em', 'em.hoang@univ.edu', 'Thạc sĩ');

INSERT INTO ChuongTrinhHoc (MaCTH, MaNganh, MaDonVi, TenCTH, SoTinChi) VALUES
('CTH01', 'CNTT01', 'DV01', 'Cử nhân Công nghệ thông tin', 130),
('CTH02', 'CNTT02', 'DV02', 'Cử nhân Khoa học dữ liệu', 135),
('CTH03', 'QTKD01', 'DV01', 'Cử nhân Quản trị kinh doanh', 125);

INSERT INTO Lop (MaLop, MaCTH, MaKhoaHoc, TenLop) VALUES
('CNTT21A', 'CTH01', 'K2021', 'CNTT K21A'),
('CNTT22B', 'CTH02', 'K2022', 'KHDL K22B'),
('QTKD21A', 'CTH03', 'K2021', 'QTKD K21A');

INSERT INTO SinhVien (MaSV, MaLop, HoVaTen, NgaySinh, Email) VALUES
('SV001', 'CNTT21A', 'Nguyễn Minh Hải', '2003-03-15', 'hai.nguyen@sv.edu'),
('SV002', 'CNTT21A', 'Trần Thu Hà', '2003-07-21', 'ha.tran@sv.edu'),
('SV003', 'CNTT21A', 'Lê Hoàng Nam', '2003-12-02', 'nam.le@sv.edu'),
('SV004', 'CNTT22B', 'Phạm Thị Oanh', '2004-01-18', 'oanh.pham@sv.edu'),
('SV005', 'CNTT22B', 'Đỗ Tuấn Kiệt', '2004-05-05', 'kiet.do@sv.edu'),
('SV006', 'CNTT22B', 'Vũ Hồng Sơn', '2004-08-19', 'son.vu@sv.edu'),
('SV007', 'QTKD21A', 'Nguyễn Bảo Trang', '2003-04-11', 'trang.nguyen@sv.edu'),
('SV008', 'QTKD21A', 'Đặng Quốc Việt', '2003-09-27', 'viet.dang@sv.edu'),
('SV009', 'QTKD21A', 'Bùi Thị Xuân', '2003-11-08', 'xuan.bui@sv.edu'),
('SV010', 'QTKD21A', 'Hoàng Đức Long', '2003-06-30', 'long.hoang@sv.edu');

INSERT INTO ThoiKhoaBieu (MaTKB, MaMonHoc, MaGV, MaLop, PhongHoc, SoTietBuoi) VALUES
('TKB001', 'IT001', 'GV001', 'CNTT21A', 'A101', 3),
('TKB002', 'IT002', 'GV002', 'CNTT21A', 'B202', 3),
('TKB003', 'IT003', 'GV001', 'CNTT22B', 'C303', 4),
('TKB004', 'BA001', 'GV003', 'QTKD21A', 'D404', 3),
('TKB005', 'EE001', 'GV004', 'CNTT22B', 'E505', 4);

INSERT INTO DiemSo (MaDiemSo, MaMonHoc, MaSV, DiemQT, DiemThi, DiemTongKet, KetQua) VALUES
('DS001', 'IT001', 'SV001', 8.0, 8.5, 8.3, 'Đạt'),
('DS002', 'IT001', 'SV002', 7.5, 7.0, 7.2, 'Đạt'),
('DS003', 'IT002', 'SV003', 6.5, 6.8, 6.7, 'Đạt'),
('DS004', 'IT002', 'SV004', 8.2, 8.0, 8.1, 'Đạt'),
('DS005', 'IT003', 'SV005', 7.0, 7.5, 7.3, 'Đạt'),
('DS006', 'IT003', 'SV006', 5.5, 6.0, 5.8, 'Học lại'),
('DS007', 'BA001', 'SV007', 8.8, 9.0, 8.9, 'Đạt'),
('DS008', 'BA001', 'SV008', 7.5, 7.8, 7.7, 'Đạt'),
('DS009', 'BA001', 'SV009', 6.0, 6.2, 6.1, 'Đạt'),
('DS010', 'BA001', 'SV010', 4.5, 5.0, 4.8, 'Học lại');
