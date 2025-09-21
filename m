From: "Caleb" <git@cb-tech.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cups-kyodialog: 9.3 -> 9.4
Date: Sun, 21 Sep 2025 21:35:17 +0000
Message-ID: <445074.patch.a28c3b633799@nixpkgs.nixlore.dev>
In-Reply-To: <445074@nixpkgs.nixlore.dev>
References: <445074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445074/commits/a28c3b63379949eb1c6d1332d653c73b80628176
X-GitHub-Login: techyporcupine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cups-kyodialog/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cu/cups-kyodialog/package.nix b/pkgs/by-name/cu/cups-kyodialog/package.nix
index ca655ee05eb6..402f9e9042c2 100644
--- a/pkgs/by-name/cu/cups-kyodialog/package.nix
+++ b/pkgs/by-name/cu/cups-kyodialog/package.nix
@@ -24,8 +24,8 @@
 assert region == "Global" || region == "EU";
 
 let
-  kyodialog_version = "9.3";
-  date = "20230720";
+  kyodialog_version = "9.4";
+  date = "20240521";
 in
 stdenv.mkDerivation rec {
   pname = "cups-kyodialog";
@@ -40,9 +40,9 @@ stdenv.mkDerivation rec {
     # 3. Locate e.g. "Linux Print Driver (9.3)" in the list
     urls = [
       "https://www.kyoceradocumentsolutions.us/content/download-center-americas/us/drivers/drivers/KyoceraLinuxPackages_${date}_tar_gz.download.gz"
-      "https://web.archive.org/web/20231021143259/https://www.kyoceradocumentsolutions.us/content/download-center-americas/us/drivers/drivers/KyoceraLinuxPackages_${date}_tar_gz.download.gz"
+      "https://web.archive.org/web/20260107200228/https://www.kyoceradocumentsolutions.us/content/download-center-americas/us/drivers/drivers/KyoceraLinuxPackages_${date}_tar_gz.download.gz"
     ];
-    hash = "sha256-3h2acOmaQIiqe2Fd9QiqEfre5TrxzRrll6UlUruwj1o=";
+    hash = "sha256-H9n4KpaLGNk5du4+BAmMjRyLmXaHap8HdNZlX/Kia4E=";
     extension = "tar.gz";
     stripRoot = false;
     postFetch = ''
