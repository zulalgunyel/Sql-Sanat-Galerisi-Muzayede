CREATE DATABASE sanat_galerisi_muzayede_projesi;
USE sanat_galerisi_muzayede_projesi;
SELECT DATABASE();

CREATE TABLE Artists (
    sanatci_id INT AUTO_INCREMENT PRIMARY KEY,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    dogum_yili INT NOT NULL,
    olum_yili INT,
    uyruk VARCHAR(50),
    biyografi TEXT,
    CHECK (olum_yili IS NULL OR olum_yili >= dogum_yili)
);
DESCRIBE Artists;

CREATE TABLE Categories (
    kategori_id INT AUTO_INCREMENT PRIMARY KEY,
    kategori_adi VARCHAR(50) NOT NULL UNIQUE,
    aciklama TEXT
);
DESCRIBE Categories;

CREATE TABLE Auctions (
    muzayede_id INT AUTO_INCREMENT PRIMARY KEY,
    muzayede_adi VARCHAR(100) NOT NULL,
    tarih DATETIME NOT NULL,
    konum VARCHAR(100),
    tur ENUM('Online', 'Fiziksel') NOT NULL
);
DESCRIBE Auctions;

CREATE TABLE Artworks (
    eser_id INT AUTO_INCREMENT PRIMARY KEY,
    eser_adi VARCHAR(100) NOT NULL,
    yapim_yili INT,
    teknik VARCHAR(100),
    baslangic_fiyati DECIMAL(10,2) NOT NULL,
    durum ENUM('Depoda', 'Muzayedede', 'Satildi') DEFAULT 'Depoda',

    sanatci_id INT,
    kategori_id INT,
    muzayede_id INT,

    CHECK (baslangic_fiyati > 0),

    FOREIGN KEY (sanatci_id)
        REFERENCES Artists(sanatci_id)
        ON DELETE SET NULL,

    FOREIGN KEY (kategori_id)
        REFERENCES Categories(kategori_id)
        ON DELETE SET NULL,

    FOREIGN KEY (muzayede_id)
        REFERENCES Auctions(muzayede_id)
        ON DELETE SET NULL
);
DESCRIBE Artworks;

CREATE TABLE Bids (
    teklif_id INT AUTO_INCREMENT PRIMARY KEY,
    teklif_tutari DECIMAL(10,2) NOT NULL,
    teklif_zamani DATETIME DEFAULT CURRENT_TIMESTAMP,

    eser_id INT NOT NULL,
    musteri_id INT NOT NULL,
    muzayede_id INT NOT NULL,

    CHECK (teklif_tutari > 0),

    FOREIGN KEY (eser_id)
        REFERENCES Artworks(eser_id)
        ON DELETE CASCADE,

    FOREIGN KEY (musteri_id)
        REFERENCES Customers(musteri_id)
        ON DELETE CASCADE,

    FOREIGN KEY (muzayede_id)
        REFERENCES Auctions(muzayede_id)
        ON DELETE CASCADE
);

DELETE FROM Bids;

CREATE TABLE Customers (
    musteri_id INT AUTO_INCREMENT PRIMARY KEY,
    ad VARCHAR(50) NOT NULL,
    soyad VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefon VARCHAR(20),
    butce_limiti DECIMAL(10,2) NOT NULL,
    CHECK (butce_limiti > 0)
);
DESCRIBE Customers;

CREATE TABLE Bids (
    teklif_id INT AUTO_INCREMENT PRIMARY KEY,
    teklif_tutari DECIMAL(10,2) NOT NULL,
    teklif_zamani DATETIME DEFAULT CURRENT_TIMESTAMP,

    eser_id INT NOT NULL,
    musteri_id INT NOT NULL,
    muzayede_id INT NOT NULL,

    CHECK (teklif_tutari > 0),

    FOREIGN KEY (eser_id)
        REFERENCES Artworks(eser_id)
        ON DELETE CASCADE,

    FOREIGN KEY (musteri_id)
        REFERENCES Customers(musteri_id)
        ON DELETE CASCADE,

    FOREIGN KEY (muzayede_id)
        REFERENCES Auctions(muzayede_id)
        ON DELETE CASCADE
);
DESCRIBE Bids;

CREATE TABLE Certificates (
    sertifika_id INT AUTO_INCREMENT PRIMARY KEY,
    sertifika_kodu VARCHAR(50) NOT NULL UNIQUE,
    verilis_tarihi DATE NOT NULL,
    uzman_adi VARCHAR(100),

    eser_id INT UNIQUE,

    FOREIGN KEY (eser_id)
        REFERENCES Artworks(eser_id)
        ON DELETE CASCADE
);
DESCRIBE Certificates;

INSERT INTO Artists (ad, soyad, dogum_yili, olum_yili, uyruk, biyografi)
VALUES
('Osman', 'Hamdi Bey', 1842, 1910, 'Türk', 'Türk resim sanatının öncülerinden olup aynı zamanda arkeolog ve müzeci kimliğiyle tanınır.'),
('İbrahim', 'Çallı', 1882, 1960, 'Türk', 'İbrahim Çallı, Türk resminde Çallı Kuşağı’nın en önemli temsilcilerinden biridir.'),
('Bedri', 'Rahmi Eyüboğlu', 1911, 1975, 'Türk', 'Bedri Rahmi Eyüboğlu, ressam ve şair kimliğiyle Anadolu motiflerini modern sanatla birleştirmiştir.'),
('Fahrelnissa', 'Zeid', 1901, 1991, 'Türk', 'Fahrelnissa Zeid, soyut sanat alanında uluslararası başarı elde etmiş önemli bir Türk ressamdır.'),
('Devrim', 'Erbil', 1937, NULL, 'Türk', 'Devrim Erbil, İstanbul temalı eserleriyle tanınan çağdaş Türk ressamlarından biridir.'),
('Abidin', 'Dino', 1913, 1993, 'Türk', 'Türk ressam, yazar ve yönetmen olan Dino, çağdaş Türk resminin en önemli isimlerinden biridir.'),
('Nuri', 'İyem', 1915, 2005, 'Türk', 'Anadolu kadın portreleriyle tanınan, toplumsal gerçekçi sanat akımının öncülerindendir.'),
('Fikret', 'Mualla', 1903, 1967, 'Türk', 'Paris yaşamını yansıtan bohem tarzı ve guaj tablolarıyla ünlü Türk ressamdır.'),
('Şeker', 'Ahmet Paşa', 1841, 1907, 'Türk', 'Osmanlı döneminin en önemli ressamlarından biri olup natürmortlarıyla tanınır.'),
('Hale', 'Asaf', 1905, 1938, 'Türk', 'Cumhuriyet döneminin ilk kadın ressamlarından biridir ve Paris ekolünden etkilenmiştir.'),
('Pablo', 'Picasso', 1881, 1973, 'İspanyol', 'Kübizm akımının öncüsü olan dünyaca ünlü ressam, heykeltıraş ve sahne tasarımcısıdır.'),
('Frida', 'Kahlo', 1907, 1954, 'Meksikalı', 'Kendi acılarını ve Meksika kültürünü yansıtan otoportreleriyle tanınan sürrealist sanatçıdır.'),
('Johannes', 'Vermeer', 1632, 1675, 'Hollandalı', 'İnci Küpeli Kız tablosuyla tanınan, ışık ve gölge kullanımında usta barok ressamıdır.'),
('Michelangelo', 'Buonarroti', 1475, 1564, 'İtalyan', 'Rönesans döneminin dahi sanatçısı; heykeltıraş, ressam ve mimardır.'),
('Rembrandt', 'van Rijn', 1606, 1669, 'Hollandalı', 'Işığın ressamı olarak bilinir; portreleri ve otoportreleri dünya çapında ünlüdür.'),
('Gustav', 'Klimt', 1862, 1918, 'Avusturyalı', 'Sembolizm akımının en önemli temsilcilerinden olup altın varaklı tablolarıyla tanınır.'),
('Andy', 'Warhol', 1928, 1987, 'Amerikalı', 'Pop-Art akımının kurucusu ve en tanınmış ismidir.'),
('Banksy', 'Unknown', 1974, NULL, 'İngiliz', 'Kimliği bilinmeyen, politik ve toplumsal içerikli eserleriyle ünlü sokak sanatçısıdır.'),
('Hikmet', 'Onat', 1882, 1977, 'Türk', 'İstanbul manzaraları ve deniz temalı tablolarıyla tanınan Türk ressamıdır.'),
('Avni', 'Arbaş', 1919, 2003, 'Türk', 'Atatürk portreleri ve atlı temalarıyla tanınan önemli bir figüratif ressamdır.'),
('Nurullah', 'Berk', 1906, 1982, 'Türk', 'D Grubu kurucularından olup Türk resmine kübik ve geometrik düzeni getirmeye çalışmıştır.'),
('Cihat', 'Burak', 1915, 1994, 'Türk', 'Mimar ve ressam olan sanatçı, fantastik ve hicivli eserleriyle tanınır.'),
('Komet', 'Gürkan Coşkun', 1941, 2022, 'Türk', 'Şiirsel ve figüratif eserleriyle Türk çağdaş sanatında özgün bir yere sahiptir.'),
('Adnan', 'Çoker', 1927, 2022, 'Türk', 'Soyut-minimalist tarzı ve siyah üzerine yaptığı geometrik formlarla bilinir.'),
('Ergin', 'İnan', 1943, NULL, 'Türk', 'Böcekler ve insan yüzlerini konu alan detaylı, mistik eserleriyle tanınır.'),
('Selçuk', 'Demirel', 1954, NULL, 'Türk', 'Uluslararası alanda tanınan Türk çizer ve illüstratördür.'),
('Burhan', 'Doğançay', 1929, 2013, 'Türk', 'Dünya duvarlarını konu alan kolaj ve resim çalışmalarıyla ünlü modern sanatçıdır.'),
('Neş’e', 'Erdok', 1940, NULL, 'Türk', 'Melankolik ve güçlü figür portreleriyle tanınan çağdaş Türk ressamıdır.'),
('Alaettin', 'Aksoy', 1945, NULL, 'Türk', 'Fantastik ve masalsı bir dünyayı yansıtan eserleriyle bilinir.'),
('Mehmet', 'Güleryüz', 1938, 2024, 'Türk', 'Eleştirel-figüratif resmin Türkiye’deki en önemli temsilcilerinden biridir.');
SELECT * FROM Artists;

INSERT INTO Categories (kategori_adi, aciklama)
VALUES
('Resim', 'Tuval üzerine yapılan sanat eserleri'),
('Heykel', 'Üç boyutlu sanat eserleri'),
('Seramik', 'Seramik malzemeden üretilmiş eserler'),
('Dijital Sanat', 'Dijital ortamda üretilmiş sanat eserleri'),
('Fotoğraf', 'Sanatsal fotoğraf çalışmaları'),
('Gravür', 'Baskı ve çoğaltma tekniği ile üretilmiş eserler'),
('Hat Sanatı', 'Geleneksel İslam hat sanatı eserleri'),
('Minyatür', 'Geleneksel minyatür sanatına ait eserler'),
('Modern Sanat', '20. yüzyıl ve sonrası modern sanat eserleri'),
('Çağdaş Sanat', 'Günümüz sanatçılarına ait eserler'),
('Enstalasyon', 'Mekâna özgü yerleştirme sanat eserleri'),
('Karma Teknik', 'Birden fazla tekniğin birlikte kullanıldığı eserler'),
('Tezhip', 'Geleneksel altınlama ve süsleme sanatı eserleri'),
('Ebru', 'Su üzerine yapılan kağıt süsleme sanatı'),
('Video Sanatı', 'Hareketli görüntü ve ses temelli sanat çalışmaları'),
('Performans Sanatı', 'Sanatçının bedensel eylemine dayalı eserler'),
('Cam Sanatı', 'Cam malzeme kullanılarak şekillendirilen eserler'),
('Pop-Art', 'Popüler kültür imgelerini kullanan modern akım'),
('Sürrealizm', 'Bilinçaltı ve rüyaları temel alan sanat eserleri'),
('Kübizm', 'Nesnelerin geometrik formlarla ifade edildiği eserler'),
('Empresyonizm', 'Işık ve renk izlenimlerine dayalı sanat çalışmaları'),
('Ekspresyonizm', 'Duyguların dışa vurumuna odaklanan eserler'),
('Minimalizm', 'Sadeleştirilmiş form ve renklerden oluşan eserler'),
('Soyut Sanat', 'Doğada var olan nesneleri temsil etmeyen eserler'),
('Grafiti', 'Sokak sanatı ve duvar üzerine yapılan çalışmalar'),
('Ahşap Oymacılığı', 'Ahşap yüzeylerin yontulmasıyla yapılan eserler'),
('Mozaik', 'Küçük parçaların yan yana getirilmesiyle oluşan tasarımlar'),
('Tekstil Sanatı', 'Lif ve kumaş kullanılarak üretilen sanatsal çalışmalar'),
('Kolaj', 'Farklı malzemelerin bir yüzeyde birleştirildiği eserler'),
('Kaligrafi', 'Güzel yazı yazma sanatına ait modern çalışmalar');
SELECT * FROM Categories;

INSERT INTO Auctions (muzayede_adi, tarih, konum, tur)
VALUES
('Osmanlı’dan Günümüze Türk Resmi', '2025-03-18 18:30:00', 'İstanbul', 'Fiziksel'),
('Modern ve Soyut Sanat Seçkisi', '2025-04-22 19:00:00', 'Ankara', 'Fiziksel'),
('Kadın Sanatçılar Özel Koleksiyonu', '2025-05-15 19:30:00', 'İzmir', 'Fiziksel'),
('Genç ve Yükselen Sanatçılar', '2025-06-10 20:00:00', 'Online', 'Online'),
('Dijital ve Yeni Medya Sanatı', '2025-07-25 21:00:00', 'Online', 'Online'),
('Klasik ve Modern Ustalar', '2025-09-05 19:00:00', 'İstanbul', 'Fiziksel'),
('Özel Koleksiyon: Soyut Çalışmalar', '2025-11-20 19:30:00', 'Ankara', 'Fiziksel'),
('Yıl Sonu Karma Sanat Müzayedesi', '2025-12-28 20:00:00', 'Online', 'Online'),
('Anadolu Manzaraları Seçkisi', '2026-01-15 18:00:00', 'İstanbul', 'Fiziksel'),
('Nadir Baskılar ve Gravürler', '2026-02-10 19:00:00', 'Ankara', 'Fiziksel'),
('Heykel ve Üç Boyutlu Sanat', '2026-03-05 20:00:00', 'İzmir', 'Fiziksel'),
('Bahara Merhaba: Çiçekli Tablolar', '2026-04-12 21:00:00', 'Online', 'Online'),
('Fotoğraf Sanatının Ustaları', '2026-05-18 18:30:00', 'İstanbul', 'Fiziksel'),
('Portreler: İnsan ve Duygu', '2026-06-22 19:00:00', 'Ankara', 'Fiziksel'),
('Minyatür ve Hat Sanatı Gecesi', '2026-07-30 20:00:00', 'İstanbul', 'Fiziksel'),
('Karma Teknik: Modern Dokunuşlar', '2026-08-14 21:00:00', 'Online', 'Online'),
('Deniz ve Mavilik Temalı Eserler', '2026-09-10 19:00:00', 'İzmir', 'Fiziksel'),
('Sürrealist Düşler Koleksiyonu', '2026-10-05 19:30:00', 'Antalya', 'Fiziksel'),
('Pop-Art ve Sokak Sanatı', '2026-11-12 20:00:00', 'İstanbul', 'Fiziksel'),
('Kış Güneşi: Karma Seçki', '2026-12-15 21:00:00', 'Online', 'Online'),
('Geleneksel Sanatlar Buluşması', '2027-01-20 18:30:00', 'Ankara', 'Fiziksel'),
('Geometrik Formlar ve Kübizm', '2027-02-25 19:00:00', 'İstanbul', 'Fiziksel'),
('Uzak Doğu Esintileri Özel Satışı', '2027-03-15 20:00:00', 'Online', 'Online'),
('Altın Çağ: Rönesans Esintileri', '2027-04-10 18:00:00', 'İstanbul', 'Fiziksel'),
('Endüstriyel Estetik: Metal ve Beton', '2027-05-22 19:30:00', 'Bursa', 'Fiziksel'),
('Minimalist Çizgiler ve Formlar', '2027-06-30 21:00:00', 'Online', 'Online'),
('Koleksiyoner Seçkisi: Büyük Ustalar', '2027-08-15 19:00:00', 'İstanbul', 'Fiziksel'),
('Çağdaş Türk Seramik Sanatı', '2027-09-20 19:30:00', 'Ankara', 'Fiziksel'),
('Siyah Beyaz: Grafik ve Çizim', '2027-10-25 20:00:00', 'Online', 'Online'),
('Grand Final: Büyük Müzayede', '2027-12-10 18:00:00', 'İstanbul', 'Fiziksel');
SELECT * FROM Auctions;

INSERT INTO Artworks 
(eser_adi, yapim_yili, teknik, baslangic_fiyati, durum, sanatci_id, kategori_id, muzayede_id)
VALUES
('Kaplumbağa Terbiyecisi', 1906, 'Tuval üzerine yağlı boya', 500000.00, 'Muzayedede', 1, 1, 1),
('Manolyalar', 1935, 'Tuval üzerine yağlı boya', 250000.00, 'Depoda', 2, 1, NULL),
('Karadut', 1955, 'Tuval üzerine yağlı boya', 300000.00, 'Muzayedede', 3, 1, 2),
('Soyut Kompozisyon', 1960, 'Tuval üzerine yağlı boya', 400000.00, 'Depoda', 4, 24, NULL),
('İstanbul Silüeti', 2005, 'Akrilik boya', 350000.00, 'Müzayedede', 5, 9, 3),
('Arzuhalci', 1910, 'Tuval üzerine yağlı boya', 420000.00, 'Depoda', 1, 1, NULL),
('Peyzaj', 1928, 'Tuval üzerine yağlı boya', 180000.00, 'Müzayedede', 2, 21, 2),
('Anadolu Motifleri', 1968, 'Tuval üzerine karışık teknik', 260000.00, 'Depoda', 3, 12, NULL),
('Soyut Figürler', 1975, 'Tuval üzerine yağlı boya', 390000.00, 'Müzayedede', 4, 24, 4),
('Boğaziçi', 2010, 'Akrilik boya', 310000.00, 'Depoda', 5, 10, NULL),
('Mutluluğun Resmi', 1965, 'Kağıt üzerine guaj', 150000.00, 'Satıldı', 6, 1, 6),
('Köy Kadınları', 1972, 'Yağlı boya', 220000.00, 'Müzayedede', 7, 10, 8),
('Paris Sokakları', 1950, 'Guaj', 280000.00, 'Depoda', 8, 1, NULL),
('Natürmort', 1900, 'Tuval üzerine yağlı boya', 190000.00, 'Müzayedede', 9, 1, 10),
('Otoportre', 1930, 'Karışık teknik', 210000.00, 'Depoda', 10, 12, NULL),
('Guernica Esintisi', 1937, 'Yağlı boya', 900000.00, 'Satıldı', 11, 20, 19),
('Çiçekli Bahçe', 1945, 'Yağlı boya', 450000.00, 'Müzayedede', 12, 19, 18),
('Küçük Kız ve İnci', 1665, 'Yağlı boya', 850000.00, 'Depoda', 13, 1, NULL),
('Musa Heykeli Etüdü', 1515, 'Karakalem', 120000.00, 'Müzayedede', 14, 29, 24),
('Gece Nöbeti Analizi', 1642, 'Gravür', 330000.00, 'Depoda', 15, 6, NULL),
('Öpücük Yorumu', 1908, 'Altın varak ve yağlı boya', 600000.00, 'Satıldı', 16, 13, 27),
('Çorba Konservesi', 1962, 'İpek baskı', 270000.00, 'Müzayedede', 17, 18, 19),
('Kız ve Balon', 2002, 'Sprey boya', 550000.00, 'Depoda', 18, 25, NULL),
('Kız Kulesi', 1940, 'Yağlı boya', 240000.00, 'Müzayedede', 19, 1, 9),
('Atlılar', 1955, 'Bronz döküm', 320000.00, 'Depoda', 20, 2, NULL),
('Geometrik İstanbul', 1970, 'Yağlı boya', 290000.00, 'Müzayedede', 21, 22, 22),
('Gizemli Portre', 1985, 'Yağlı boya', 410000.00, 'Depoda', 22, 19, NULL),
('Siyah Boşluk', 2000, 'Akrilik', 360000.00, 'Müzayedede', 24, 23, 7),
('Kelebekler', 1995, 'Karışık teknik', 185000.00, 'Satıldı', 25, 12, 12),
('Modern Hat', 2015, 'Dijital baskı', 140000.00, 'Depoda', 30, 4, NULL);
DELETE FROM Artworks;
SELECT * FROM Artworks;

INSERT INTO Artworks 
(eser_adi, yapim_yili, teknik, baslangic_fiyati, durum, sanatci_id, kategori_id, muzayede_id)
VALUES
('Kaplumbağa Terbiyecisi', 1906, 'Tuval üzerine yağlı boya', 500000.00, 'Muzayedede', 1, 1, 1),
('Manolyalar', 1935, 'Tuval üzerine yağlı boya', 250000.00, 'Depoda', 2, 1, NULL),
('Karadut', 1955, 'Tuval üzerine yağlı boya', 300000.00, 'Muzayedede', 3, 1, 2),
('Soyut Kompozisyon', 1960, 'Tuval üzerine yağlı boya', 400000.00, 'Depoda', 4, 24, NULL),
('İstanbul Silüeti', 2005, 'Akrilik boya', 350000.00, 'Muzayedede', 5, 9, 3),
('Arzuhalci', 1910, 'Tuval üzerine yağlı boya', 420000.00, 'Depoda', 1, 1, NULL),
('Peyzaj', 1928, 'Tuval üzerine yağlı boya', 180000.00, 'Muzayedede', 2, 21, 2),
('Anadolu Motifleri', 1968, 'Tuval üzerine karışık teknik', 260000.00, 'Depoda', 3, 12, NULL),
('Soyut Figürler', 1975, 'Tuval üzerine yağlı boya', 390000.00, 'Muzayedede', 4, 24, 4),
('Boğaziçi', 2010, 'Akrilik boya', 310000.00, 'Depoda', 5, 10, NULL),
('Mutluluğun Resmi', 1965, 'Kağıt üzerine guaj', 150000.00, 'Satildi', 6, 1, 6),
('Köy Kadınları', 1972, 'Yağlı boya', 220000.00, 'Muzayedede', 7, 10, 8),
('Paris Sokakları', 1950, 'Guaj', 280000.00, 'Depoda', 8, 1, NULL),
('Natürmort', 1900, 'Tuval üzerine yağlı boya', 190000.00, 'Muzayedede', 9, 1, 10),
('Otoportre', 1930, 'Karışık teknik', 210000.00, 'Depoda', 10, 12, NULL),
('Guernica Esintisi', 1937, 'Yağlı boya', 900000.00, 'Satildi', 11, 20, 19),
('Çiçekli Bahçe', 1945, 'Yağlı boya', 450000.00, 'Muzayedede', 12, 19, 18),
('Küçük Kız ve İnci', 1665, 'Yağlı boya', 850000.00, 'Depoda', 13, 1, NULL),
('Musa Heykeli Etüdü', 1515, 'Karakalem', 120000.00, 'Muzayedede', 14, 29, 24),
('Gece Nöbeti Analizi', 1642, 'Gravür', 330000.00, 'Depoda', 15, 6, NULL),
('Öpücük Yorumu', 1908, 'Altın varak ve yağlı boya', 600000.00, 'Satildi', 16, 13, 27),
('Çorba Konservesi', 1962, 'İpek baskı', 270000.00, 'Muzayedede', 17, 18, 19),
('Kız ve Balon', 2002, 'Sprey boya', 550000.00, 'Depoda', 18, 25, NULL),
('Kız Kulesi', 1940, 'Yağlı boya', 240000.00, 'Muzayedede', 19, 1, 9),
('Atlılar', 1955, 'Bronz döküm', 320000.00, 'Depoda', 20, 2, NULL),
('Geometrik İstanbul', 1970, 'Yağlı boya', 290000.00, 'Muzayedede', 21, 22, 22),
('Gizemli Portre', 1985, 'Yağlı boya', 410000.00, 'Depoda', 22, 19, NULL),
('Siyah Boşluk', 2000, 'Akrilik', 360000.00, 'Muzayedede', 24, 23, 7),
('Kelebekler', 1995, 'Karışık teknik', 185000.00, 'Satildi', 25, 12, 12),
('Modern Hat', 2015, 'Dijital baskı', 140000.00, 'Depoda', 30, 4, NULL);
SELECT * FROM Artworks;


INSERT INTO Customers (ad, soyad, email, telefon, butce_limiti)
VALUES
('Ahmet', 'Yılmaz', 'ahmet.yilmaz@gmail.com', '05321234567', 250000),
('Elif', 'Demir', 'elif.demir@hotmail.com', '05439876543', 180000),
('Mehmet', 'Kaya', 'mehmet.kaya@gmail.com', '05556667788', 320000),
('Zeynep', 'Acar', 'zeynep.acar@yahoo.com', '05071234567', 150000),
('Cemre', 'Öztürk', 'cemre.ozturk@gmail.com', '05399887766', 400000),
('Selin', 'Koç', 'selin.koc@hotmail.com', '05441239876', 200000),
('Emre', 'Şahin', 'emre.sahin@gmail.com', '05553456789', 275000),
('Burak', 'Aydın', 'burak.aydin@gmail.com', '05331112233', 350000),
('Aslı', 'Güneş', 'asli.gunes@outlook.com', '05423334455', 220000),
('Murat', 'Erdoğan', 'murat.erdogan@gmail.com', '05355556677', 500000),
('Deniz', 'Yıldız', 'deniz.yildiz@hotmail.com', '05051112233', 175000),
('Seda', 'Kurt', 'seda.kurt@gmail.com', '05412223344', 300000),
('Hakan', 'Özkan', 'hakan.ozkan@yahoo.com', '05314445566', 280000),
('Merve', 'Yalçın', 'merve.yalcin@gmail.com', '05367778899', 420000),
('Kaan', 'Arslan', 'kaan.arslan@outlook.com', '05445556677', 600000),
('İrem', 'Bulut', 'irem.bulut@gmail.com', '05382223344', 190000),
('Oğuz', 'Çetin', 'oguz.cetin@hotmail.com', '05073334455', 310000),
('Gizem', 'Aksoy', 'gizem.aksoy@gmail.com', '05324445566', 240000),
('Batu', 'Demircan', 'batu.demircan@yahoo.com', '05557778899', 450000),
('Ece', 'Güler', 'ece.guler@gmail.com', '05431112233', 210000),
('Caner', 'Uysal', 'caner.uysal@outlook.com', '05352223344', 380000),
('Derya', 'Bozkurt', 'derya.bozkurt@gmail.com', '05374445566', 260000),
('Umut', 'Turan', 'umut.turan@hotmail.com', '05456667788', 550000),
('Pelin', 'Sarı', 'pelin.sari@gmail.com', '05338889900', 230000),
('Sinan', 'Keskin', 'sinan.keskin@yahoo.com', '05421110022', 410000),
('Buse', 'Tekin', 'buse.tekin@gmail.com', '05393334455', 185000),
('Mert', 'Gök', 'mert.gok@outlook.com', '05414445566', 340000),
('Ceren', 'Yavuz', 'ceren.yavuz@gmail.com', '05365556677', 290000),
('Koray', 'Şen', 'koray.sen@hotmail.com', '05326667788', 480000),
('Sibel', 'Can', 'sibel.can@gmail.com', '05558889900', 330000);
SELECT * FROM Customers;

INSERT INTO Bids (teklif_tutari, eser_id, musteri_id, muzayede_id)
VALUES
-- Eser 41 (Kaplumbağa Terbiyecisi) için rekabet
(620000.00, 41, 2, 1),
(640000.00, 41, 4, 1),
(665000.00, 41, 1, 1),
(700000.00, 41, 8, 1),

-- Eser 42 için teklifler
(180000.00, 42, 3, 4),
(195000.00, 42, 5, 4),
(210000.00, 42, 9, 4),

-- Eser 43 (Karadut) için rekabet
(380000.00, 43, 6, 2),
(410000.00, 43, 2, 2),
(435000.00, 43, 7, 2),

-- Eser 44 için teklifler
(155000.00, 44, 10, 5),
(170000.00, 44, 1, 5),

-- Eser 45 (İstanbul Silüeti) için rekabet
(420000.00, 45, 5, 3),
(445000.00, 45, 3, 3),
(470000.00, 45, 8, 3),
(500000.00, 45, 10, 3),

-- Eser 46 için teklifler
(520000.00, 46, 2, 6),
(540000.00, 46, 6, 6),
(575000.00, 46, 4, 6),

-- Eser 47 için teklifler
(90000.00, 47, 7, 9),
(105000.00, 47, 9, 9),
(120000.00, 47, 1, 9),

-- Eser 48 için teklifler
(280000.00, 48, 3, 10),
(305000.00, 48, 5, 10),

-- Eser 49 (Soyut Figürler) için rekabet
(480000.00, 49, 8, 7),
(510000.00, 49, 2, 7),
(540000.00, 49, 6, 7),

-- Eser 50 (Boğaziçi) için rekabet
(360000.00, 50, 4, 8),
(390000.00, 50, 10, 8),
(420000.00, 50, 1, 8);
SELECT * FROM Bids ORDER BY muzayede_id, eser_id, teklif_tutari;


INSERT INTO Certificates 
(sertifika_kodu, verilis_tarihi, uzman_adi, eser_id)
VALUES
('CERT-TR-001', '2025-01-10', 'Dr. Ayşe Yıldırım', 31),
('CERT-TR-002', '2025-01-15', 'Prof. Mehmet Arslan', 32),
('CERT-TR-003', '2025-01-20', 'Doç. Dr. Selin Aksoy', 33),
('CERT-TR-004', '2025-01-25', 'Dr. Burak Demir', 34),
('CERT-TR-005', '2025-02-01', 'Prof. Dr. Zeynep Kaya', 35),
('CERT-TR-006', '2025-02-05', 'Dr. Emre Şahin', 36),
('CERT-TR-007', '2025-02-10', 'Doç. Dr. Elif Koç', 37),
('CERT-TR-008', '2025-02-15', 'Prof. Dr. Mert Günel', 38),
('CERT-TR-009', '2025-02-20', 'Dr. Caner Özkan', 39),
('CERT-TR-010', '2025-02-25', 'Doç. Dr. Deniz Yılmaz', 40),
('CERT-TR-011', '2025-03-01', 'Dr. Hale Soylu', 41),
('CERT-TR-012', '2025-03-05', 'Dr. Selim Işık', 42),
('CERT-TR-013', '2025-03-10', 'Doç. Dr. Arzu Bulut', 43),
('CERT-TR-014', '2025-03-15', 'Dr. Ayşe Yıldırım', 44),
('CERT-TR-015', '2025-03-20', 'Prof. Mehmet Arslan', 45),
('CERT-TR-016', '2025-03-25', 'Doç. Dr. Selin Aksoy', 46),
('CERT-TR-017', '2025-04-01', 'Dr. Burak Demir', 47),
('CERT-TR-018', '2025-04-05', 'Prof. Dr. Zeynep Kaya', 48),
('CERT-TR-019', '2025-04-10', 'Dr. Emre Şahin', 49),
('CERT-TR-020', '2025-04-15', 'Doç. Dr. Elif Koç', 50),
('CERT-TR-021', '2025-04-20', 'Dr. Caner Özkan', 51),
('CERT-TR-022', '2025-04-25', 'Doç. Dr. Deniz Yılmaz', 52),
('CERT-TR-023', '2025-05-01', 'Dr. Hale Soylu', 53),
('CERT-TR-024', '2025-05-05', 'Prof. Dr. Mert Günel', 54),
('CERT-TR-025', '2025-05-10', 'Dr. Selim Işık', 55),
('CERT-TR-026', '2025-05-15', 'Doç. Dr. Arzu Bulut', 56),
('CERT-TR-027', '2025-05-20', 'Prof. Mehmet Arslan', 57),
('CERT-TR-028', '2025-05-25', 'Dr. Ayşe Yıldırım', 58),
('CERT-TR-029', '2025-06-01', 'Dr. Burak Demir', 59),
('CERT-TR-030', '2025-06-05', 'Prof. Dr. Zeynep Kaya', 60);

SELECT * FROM Certificates;

INSERT INTO Artists (ad, soyad, dogum_yili, olum_yili, uyruk, biyografi)
VALUES
('Cemre', 'Gürbüzer', '2004', '3000', 'Türk', 'Osmanlı arkeolog, müzeci ve ressamdır.');
SELECT * FROM Artists;

INSERT INTO Categories (kategori_adi, aciklama) 
VALUES ('Yayla Fotoğrafçılığı', 'Dünya harikası Sultanmurat yaylasında çekilmiş şaheser fotoğraflar.');
SELECT * FROM Categories;

INSERT INTO Customers (ad, soyad, email, telefon, butce_limiti) 
VALUES ('Orhan', 'Çağlar', 'orhan.caglar@galeri.com', '05321112233', 250000.50);
SELECT * FROM Customers;

INSERT INTO Artists (ad, soyad, dogum_yili, olum_yili, uyruk, biyografi)
VALUES 
('Mert', 'Yılmazer', 1985, NULL, 'Türk', 'Modern sanat ve dijital çizimler üzerine çalışan bir sanatçı.'),
('Elena', 'Petrova', 1972, 2018, 'Rus', 'Klasik dönem Rus ekolünden etkilenmiş heykel sanatçısı.'),
('John', 'Doe', 1960, NULL, 'ABD', 'Soyut ekspresyonizm akımının hayali temsilcilerinden biri.'),
('Selin', 'Aras', 1995, NULL, 'Türk', 'Genç yetenek, yağlı boya ve portre çalışmaları yapmaktadır.'),
('Hans', 'Müller', 1945, 2010, 'Alman', 'Minimalist mimari çizimler ve peyzaj resimleri ile tanınır.');
SELECT * FROM Artists;

UPDATE Artists 
SET 
    biyografi = '[Bilgisayar mühendisliği öğrencisidir.]'
WHERE sanatci_id = 31;
SELECT * FROM Artists;

SELECT * FROM Categories;
UPDATE Categories 
SET 
    aciklama = 'Çok fazla tekniğin özgürce kullanıldığı eserlerdir.' 
WHERE kategori_id = 12;
SELECT * FROM Categories;

SELECT * FROM Customers;
UPDATE Customers 
SET 
    telefon = 05511634036
WHERE musteri_id = 5;
SELECT * FROM Customers;

SELECT * FROM Bids;
DELETE FROM Bids 
WHERE teklif_id = 30;
SELECT * FROM Bids;

SELECT * FROM Certificates;
DELETE FROM Certificates 
WHERE sertifika_id = 90;
SELECT * FROM Certificates;

SELECT * FROM Artists;
DELETE FROM Artists 
WHERE sanatci_id = 36;
SELECT * FROM Artists;

SELECT * FROM Customers 
WHERE butce_limiti > 400000;

SELECT * FROM Artworks 
WHERE yapim_yili < 1900;

SELECT * FROM Artworks 
WHERE durum = "Satildi";

SELECT * FROM Artists 
WHERE (olum_yili - dogum_yili) > 90;

SELECT * FROM Artists 
WHERE (2026 - olum_yili) > 100;

SELECT * FROM Artworks 
WHERE (2026 - yapim_yili) <= 30;

SELECT * FROM Artworks 
WHERE NOT durum = 'Depoda';

SELECT * FROM Auctions 
WHERE tur = 'Online' OR konum = 'Ankara';

SELECT * FROM Artists 
WHERE NOT uyruk = 'Türk';

SELECT * FROM Artists 
WHERE olum_yili IS NULL;

SELECT * FROM Auctions 
WHERE konum IN ('İzmir');

SELECT * FROM Artworks 
WHERE baslangic_fiyati BETWEEN 100000 AND 200000;

SELECT * FROM Artworks 
ORDER BY baslangic_fiyati DESC;

SELECT * FROM Artists 
ORDER BY dogum_yili ASC;

SELECT * FROM Customers 
ORDER BY butce_limiti DESC;

SELECT DISTINCT teknik FROM Artworks;

SELECT DISTINCT uyruk FROM Artists;

SELECT DISTINCT konum FROM Auctions;

SELECT CONCAT(ad, ' ', soyad) AS tam_ad FROM Artists;

SELECT UPPER(eser_adi) AS vurgulu_eser_adi FROM Artworks;

SELECT UPPER(email) FROM Customers;

SELECT SUBSTRING(biyografi, 1, 15) AS ozet_biyografi FROM Artists;

SELECT CONCAT(UPPER(soyad), ' ', ad) AS formatli_isim 
FROM Customers;

SELECT CONCAT(ad, ' ', LEFT(soyad, 1), '.') AS gizli_isim 
FROM Customers;

SELECT CONCAT(UPPER(eser_adi), ' (', teknik, ')') AS katalog_adi 
FROM Artworks;

SELECT ad, (butce_limiti DIV 100000) AS kac_tane_alabilir 
FROM Customers;

SELECT 
    eser_adi, 
    baslangic_fiyati AS eski_fiyat, 
    (baslangic_fiyati * 0.90) AS indirimli_yeni_fiyat 
FROM Artworks;

SELECT 
    eser_adi, 
    baslangic_fiyati AS eski_fiyat, 
    (baslangic_fiyati * 0.10) AS sadece_zam_miktari,
    (baslangic_fiyati * 1.10) AS zamli_yeni_fiyat 
FROM Artworks;

SELECT 
    muzayede_adi, 
    DATE_FORMAT(tarih, '%d %M %Y %W') AS tam_tarih 
FROM Auctions;

SELECT 
    muzayede_adi, 
    DATE_FORMAT(tarih, '%d %M %Y') AS etkinlik_tarihi,
    CONCAT(DATEDIFF(tarih, CURDATE()), ' gün kaldı') AS kalan_sure
FROM Auctions;

SELECT 
    CONCAT(sertifika_kodu, ' kodlu sertifika, ', DATE_FORMAT(verilis_tarihi, '%d %M %Y'), ' tarihinde düzenlendi.') AS sertifika_notu
FROM Certificates;


SELECT 
    sertifika_kodu,
    verilis_tarihi AS baslangic,
    DATE_ADD(verilis_tarihi, INTERVAL 5 YEAR) AS son_gecerlilik_tarihi
FROM Certificates;

SELECT * FROM Certificates 
WHERE verilis_tarihi >= DATE_SUB(CURDATE(), INTERVAL 8 MONTH);

SELECT eser_adi, MONTHNAME(yapim_yili) AS yapildigi_ay 
FROM Artworks;

SELECT eser_adi, 
       DATEDIFF(year, yapim_yili, GETDATE()) AS eserin_yasi
FROM Artworks
ORDER BY eserin_yasi DESC;SELECT eser_adi, 
       DATEDIFF(year, yapim_yili, GETDATE()) AS eserin_yasi
FROM Artworks;

SELECT * FROM Certificates 
WHERE verilis_tarihi >= DATE_SUB(CURDATE(), INTERVAL 9 MONTH);

SELECT eser_adi, yapim_yili 
FROM Artworks
WHERE YEAR(yapim_yili) = YEAR(GETDATE());

SELECT eser_adi, yapim_yili AS sene
FROM Artworks;

SELECT ad, soyad, (YEAR(CURDATE()) - olum_yili) AS olumunun_ustunden_gecen_zaman
FROM Artists;

SELECT COUNT(*) AS toplam_eser_sayisi 
FROM Artworks;

SELECT MIN(yapim_yili) AS en_eski_eser_yili 
FROM Artworks;

SELECT MAX(teklif_tutari) AS en_yuksek_teklif 
FROM Bids;

SELECT SUM(baslangic_fiyati) AS toplam_galeri_degeri 
FROM Artworks;

SELECT AVG(butce_limiti) AS ortalama_musteri_butcesi 
FROM Customers;

SELECT muzayede_adi, tarih, konum 
FROM Auctions 
ORDER BY tarih DESC 
LIMIT 1;

SELECT teknik, SUM(baslangic_fiyati) AS toplam
FROM Artworks
GROUP BY teknik WITH ROLLUP;

SELECT teknik, COUNT(*) AS eser_sayisi
FROM Artworks
GROUP BY teknik;

SELECT yapim_yili, COUNT(*) AS eser_sayisi
FROM Artworks
GROUP BY yapim_yili
ORDER BY yapim_yili ASC;

SELECT muzayede_id, MAX(teklif_tutari) AS rekor_teklif
FROM Bids
GROUP BY muzayede_id;

SELECT sanatci_id, COUNT(*) AS eser_sayisi
FROM Artworks
GROUP BY sanatci_id
HAVING COUNT(*) = 2;

SELECT muzayede_id, COUNT(*) AS toplam_teklif_sayisi
FROM Bids
GROUP BY muzayede_id
HAVING COUNT(*) >= 3;

SELECT musteri_id, COUNT(*) AS toplam_teklif_sayisi
FROM Bids
GROUP BY musteri_id
HAVING COUNT(*) > 2;

SELECT 
    A.eser_adi, 
    A.teknik, 
    C.sertifika_kodu, 
    C.uzman_adi
FROM Artworks A
LEFT JOIN Certificates C ON A.eser_id = C.eser_id;

SELECT 
    S.ad, 
    S.soyad, 
    E.eser_adi
FROM Artists S
LEFT JOIN Artworks E ON S.sanatci_id = E.sanatci_id;

SELECT 
    E.eser_adi, 
    S.ad, 
    S.soyad
FROM Artworks E
RIGHT JOIN Artists S ON E.sanatci_id = S.sanatci_id
WHERE E.eser_id IS NULL;

SELECT 
    A.eser_adi, 
    A.yapim_yili, 
    S.ad AS sanatci_adi, 
    S.soyad AS sanatci_soyadi
FROM Artworks A
JOIN Artists S ON A.sanatci_id = S.sanatci_id;

SELECT 
    A.eser_adi, 
    A.teknik, 
    C.kategori_adi
FROM Artworks A
JOIN Categories C ON A.kategori_id = C.kategori_id;

SELECT 
    M.ad, 
    M.soyad, 
    T.teklif_tutari
FROM Customers M
JOIN Bids T ON M.musteri_id = T.musteri_id;

SELECT 
    A.eser_adi, 
    S.ad AS sanatci_adi, 
    S.soyad AS sanatci_soyadi, 
    K.kategori_adi
FROM Artworks A
JOIN Artists S ON A.sanatci_id = S.sanatci_id
JOIN Categories K ON A.kategori_id = K.kategori_id;

SELECT 
    M.ad AS musteri_adi, 
    M.soyad AS musteri_soyadi, 
    E.eser_adi, 
    T.teklif_tutari
FROM Bids T
JOIN Customers M ON T.musteri_id = M.musteri_id
JOIN Artworks E ON T.eser_id = E.eser_id;

SELECT 
    MZ.muzayede_adi, 
    E.eser_adi, 
    S.sertifika_kodu
FROM Artworks E
JOIN Auctions MZ ON E.muzayede_id = MZ.muzayede_id
JOIN Certificates S ON E.eser_id = S.eser_id;

SELECT eser_adi, baslangic_fiyati
FROM Artworks
WHERE baslangic_fiyati > (SELECT AVG(baslangic_fiyati) FROM Artworks);

SELECT A.eser_adi, A.baslangic_fiyati, A.kategori_id
FROM Artworks A
WHERE A.baslangic_fiyati > (
    SELECT AVG(B.baslangic_fiyati) 
    FROM Artworks B 
    WHERE B.kategori_id = A.kategori_id
);

SELECT eser_adi 
FROM Artworks 
WHERE eser_id NOT IN (SELECT DISTINCT eser_id FROM Bids);

SELECT ad, soyad 
FROM Artists S
WHERE EXISTS (
    SELECT 1 
    FROM Artworks A 
    WHERE A.sanatci_id = S.sanatci_id
);

SELECT 
    ad, 
    soyad, 
    (SELECT COUNT(*) 
     FROM Artworks 
     WHERE Artworks.sanatci_id = Artists.sanatci_id) AS toplam_eser_sayisi
FROM Artists;

SELECT 
    eser_adi, 
    baslangic_fiyati, 
    (SELECT MAX(teklif_tutari) 
     FROM Bids 
     WHERE Bids.eser_id = Artworks.eser_id) AS en_yuksek_teklif
FROM Artworks;

SELECT 
    kategori_adi, 
    (SELECT AVG(baslangic_fiyati) 
     FROM Artworks 
     WHERE Artworks.kategori_id = Categories.kategori_id) AS kategori_ortalamasi
FROM Categories;

CREATE TABLE Artists_Clone LIKE Artists;

INSERT INTO Artists_Clone SELECT * FROM Artists;

SELECT * FROM Artists_Clone;

SET @sira := 0;
SELECT 
    (@sira := @sira + 1) AS sira_no, 
    eser_adi, 
    baslangic_fiyati
FROM Artworks
ORDER BY baslangic_fiyati DESC;

SELECT @max_limit := MAX(butce_limiti) FROM Customers;

SELECT ad, soyad, butce_limiti, email
FROM Customers
WHERE butce_limiti = @max_limit;


CREATE VIEW v_MusteriIletisimListesi AS
SELECT 
    ad, 
    soyad, 
    -- E-postanın sadece ilk 3 harfini gösterip gerisini yıldızlıyoruz (Güvenlik örneği)
    CONCAT(LEFT(email, 3), '**@mail.com') AS gizli_email
FROM Customers;

SELECT * FROM v_MusteriIletisimListesi;

DELIMITER //

CREATE PROCEDURE sp_TeklifVer (
    IN p_musteri_id INT,
    IN p_eser_id INT,
    IN p_muzayede_id INT,
    IN p_teklif_tutari DECIMAL(10,2)
)
BEGIN
    INSERT INTO Bids (teklif_tutari, eser_id, musteri_id, muzayede_id)
    VALUES (p_teklif_tutari, p_eser_id, p_musteri_id, p_muzayede_id);

    SELECT 
        A.eser_adi,
        MAX(B.teklif_tutari) AS en_yuksek_teklif
    FROM Bids B
    JOIN Artworks A ON B.eser_id = A.eser_id
    WHERE B.eser_id = p_eser_id
    GROUP BY A.eser_adi;
END //

DELIMITER ;

CALL sp_TeklifVer(5, 41, 1, 725000);


CREATE TABLE Bid_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    musteri_id INT,
    eser_id INT,
    teklif_tutari DECIMAL(10,2),
    islem_tarihi DATETIME DEFAULT CURRENT_TIMESTAMP,
    aciklama VARCHAR(255)
);

DELIMITER //

CREATE TRIGGER trg_ButceKontrol
BEFORE INSERT ON Bids
FOR EACH ROW
BEGIN
    DECLARE musteri_butce DECIMAL(10,2);

    SELECT butce_limiti
    INTO musteri_butce
    FROM Customers
    WHERE musteri_id = NEW.musteri_id;

    IF NEW.teklif_tutari > musteri_butce THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Teklif tutari, musteri butcesini asamaz!';
    END IF;
END //

DELIMITER ;

INSERT INTO Bids (teklif_tutari, eser_id, musteri_id, muzayede_id)
VALUES (1000000, 41, 2, 1);

DELIMITER //

CREATE TRIGGER trg_EserDurumGuncelle
AFTER INSERT ON Bids
FOR EACH ROW
BEGIN
    UPDATE Artworks
    SET durum = 'Muzayedede'
    WHERE eser_id = NEW.eser_id;
END //

DELIMITER ;

SELECT eser_id, eser_adi, durum
FROM Artworks
WHERE eser_id = 41;

INSERT INTO Bids (teklif_tutari, eser_id, musteri_id, muzayede_id)
VALUES (500000, 41, 3, 1);

SELECT eser_id, eser_adi, durum
FROM Artworks
WHERE eser_id = 41;

SELECT eser_id, eser_adi, durum
FROM Artworks;

SELECT eser_id, eser_adi, durum
FROM Artworks
WHERE eser_id = 45;

SHOW TRIGGERS;

INSERT INTO Bids (teklif_tutari, eser_id, musteri_id, muzayede_id)
VALUES (250000, 45, 1, 1);

SELECT eser_id, eser_adi, durum
FROM Artworks
WHERE eser_id = 45;

SHOW TABLES;

DELIMITER //

CREATE TRIGGER trg_TeklifLog
AFTER INSERT ON Bids
FOR EACH ROW
BEGIN
    INSERT INTO Bid_Log (musteri_id, eser_id, teklif_tutari, aciklama)
    VALUES (
        NEW.musteri_id,
        NEW.eser_id,
        NEW.teklif_tutari,
        'Yeni teklif eklendi'
    );
END //

DELIMITER ;

INSERT INTO Bids (teklif_tutari, eser_id, musteri_id, muzayede_id)
VALUES (300000, 45, 1, 1);

SELECT * FROM Bid_Log ORDER BY log_id DESC;

SELECT * FROM Bids ORDER BY teklif_id DESC;

DESC Bids;

DELIMITER $$

CREATE TRIGGER trg_BudgetCheckBeforeBid
BEFORE INSERT ON Bids
FOR EACH ROW
BEGIN
    DECLARE musteri_butcesi DECIMAL(10,2);

    -- Müşterinin bütçesini al
    SELECT butce_limiti
    INTO musteri_butcesi
    FROM Customers
    WHERE musteri_id = NEW.musteri_id;

    -- Eğer teklif bütçeyi aşıyorsa işlemi engelle
    IF NEW.teklif_tutari > musteri_butcesi THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'HATA: Musteri butcesini asan teklif veremez!';
    END IF;
END$$

DELIMITER ;

SELECT musteri_id, ad, soyad, butce_limiti
FROM Customers
WHERE musteri_id = 5;

INSERT INTO Bids (teklif_tutari, eser_id, musteri_id, muzayede_id)
VALUES (600000, 45, 5, 3);

INSERT INTO Bids (teklif_tutari, eser_id, musteri_id, muzayede_id)
VALUES (350000, 45, 5, 3);

SELECT * FROM Bids
ORDER BY teklif_id DESC;

INSERT INTO Bids (teklif_tutari, eser_id, musteri_id, muzayede_id)
VALUES (350000, 45, 5, 3);

SELECT * FROM Bids ORDER BY teklif_id DESC;


CREATE TABLE Bid_Delete_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    teklif_id INT,
    silinen_tutar DECIMAL(10,2),
    silme_zamani DATETIME DEFAULT CURRENT_TIMESTAMP
);

DELIMITER //

CREATE TRIGGER trg_BidSilmeLog
AFTER DELETE ON Bids
FOR EACH ROW
BEGIN
    INSERT INTO Bid_Delete_Log (teklif_id, silinen_tutar)
    VALUES (OLD.teklif_id, OLD.teklif_tutari);
END //

DELIMITER ;

DELETE FROM Bids
WHERE teklif_id = 10;

SELECT * FROM Bid_Delete_Log;


SELECT * FROM Artists; 

USE sanat_galerisi_muzayede_projesi;
SELECT * FROM Artists; 

INSERT INTO Artists (ad, soyad, dogum_yili, olum_yili, uyruk, biyografi)
VALUES 
('CEMRE', 'GÜRBÜZER', '1900', '2000', 'türk', 'abcdefghjklmnoprstuvyz');
SELECT * FROM Artists;

UPDATE Artists
SET
biyografi = 'kdsfckjdfcjksdhfkjsdfk'
WHERE sanatci_id = 37;

DELETE FROM Artists 
WHERE sanatci_id = 37;
SELECT * FROM Artists;

SELECT * FROM Artworks
WHERE yapim_yili > 1900;


SELECT * FROM Artworks
WHERE NOT durum = 'Depoda';

SELECT * FROM Artists
ORDER BY dogum_yili ASC;

SELECT DISTINCT konum FROM Auctions;

SELECT COUNT(*) AS toplam_eser
FROM Artworks;

SELECT SUM(baslangic_fiyati) AS toplam_galeri_degeri
FROM Artworks;

SELECT 
S.ad,
S.soyad,
E.eser_Adi
FROM Artists S
LEFT JOIN Artworks E ON S.sanatci_id = E.eser_adi;


SELECT * FROM Artists;

SELECT * FROM Artworks;

SELECT * FROM Artists;

SELECT 
S.ad,
E.eser_id,
E.eser_adi
FROM Artists S
LEFT JOIN Artworks E ON S.sanatci_id = E.sanatci_id
WHERE S.sanatci_id = 2; 












