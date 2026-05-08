From: "kuflierl" <41301536+kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] various: update podofo dependency name scribus: switch to podofo 1
Date: Fri, 08 May 2026 14:42:44 +0000
Message-ID: <518091.patch.d9fca43e68b5@nixpkgs.nixlore.dev>
In-Reply-To: <518091@nixpkgs.nixlore.dev>
References: <518091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518091/commits/d9fca43e68b5e6cc547d55be3f16c193ffba0939
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/calibre/package.nix              | 8 ++++----
 pkgs/by-name/ci/cie-middleware-linux/package.nix | 4 ++--
 pkgs/by-name/gi/gimagereader/package.nix         | 4 ++--
 pkgs/by-name/ho/horizon-eda/base.nix             | 4 ++--
 pkgs/by-name/kr/krename/package.nix              | 4 ++--
 pkgs/by-name/sc/scribus/package.nix              | 4 ++--
 6 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/ca/calibre/package.nix b/pkgs/by-name/ca/calibre/package.nix
index e998ad1c814b..ec47875efd39 100644
--- a/pkgs/by-name/ca/calibre/package.nix
+++ b/pkgs/by-name/ca/calibre/package.nix
@@ -23,7 +23,7 @@
   optipng,
   piper-tts,
   pkg-config,
-  podofo_0_10,
+  podofo0,
   poppler-utils,
   python314Packages,
   qt6,
@@ -103,7 +103,7 @@ stdenv.mkDerivation (finalAttrs: {
     libuchardet
     libusb1
     onnxruntime
-    podofo_0_10
+    podofo0
     poppler-utils
     qt6.qtbase
     qt6.qtwayland
@@ -170,8 +170,8 @@ stdenv.mkDerivation (finalAttrs: {
     MAGICK_LIB = "${lib.getLib imagemagick}/lib";
     FC_INC_DIR = "${lib.getDev fontconfig}/include/fontconfig";
     FC_LIB_DIR = "${lib.getLib fontconfig}/lib";
-    PODOFO_INC_DIR = "${lib.getDev podofo_0_10}/include/podofo";
-    PODOFO_LIB_DIR = "${lib.getLib podofo_0_10}/lib";
+    PODOFO_INC_DIR = "${lib.getDev podofo0}/include/podofo";
+    PODOFO_LIB_DIR = "${lib.getLib podofo0}/lib";
     XDG_DATA_HOME = "${placeholder "out"}/share";
     XDG_UTILS_INSTALL_MODE = "user";
   }
diff --git a/pkgs/by-name/ci/cie-middleware-linux/package.nix b/pkgs/by-name/ci/cie-middleware-linux/package.nix
index 517cda05f5b7..c6ca421d5c5d 100644
--- a/pkgs/by-name/ci/cie-middleware-linux/package.nix
+++ b/pkgs/by-name/ci/cie-middleware-linux/package.nix
@@ -15,7 +15,7 @@
   libxml2,
   openssl,
   pcsclite,
-  podofo_0_10,
+  podofo0,
   ghostscript,
 }:
 
@@ -54,7 +54,7 @@ stdenv.mkDerivation {
   buildInputs = [
     cryptopp
     fontconfig
-    podofo_0_10
+    podofo0
     openssl
     pcsclite
     curl
diff --git a/pkgs/by-name/gi/gimagereader/package.nix b/pkgs/by-name/gi/gimagereader/package.nix
index e93e55f97806..b6c8f4741587 100644
--- a/pkgs/by-name/gi/gimagereader/package.nix
+++ b/pkgs/by-name/gi/gimagereader/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   libuuid,
   sane-backends,
-  podofo_0_10,
+  podofo0,
   libjpeg,
   djvulibre,
   libxmlxx3,
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     libzip
     libuuid
     sane-backends
-    podofo_0_10
+    podofo0
     libjpeg
     djvulibre
     tesseract
diff --git a/pkgs/by-name/ho/horizon-eda/base.nix b/pkgs/by-name/ho/horizon-eda/base.nix
index a29b038884a0..45d1122adaca 100644
--- a/pkgs/by-name/ho/horizon-eda/base.nix
+++ b/pkgs/by-name/ho/horizon-eda/base.nix
@@ -15,7 +15,7 @@
   ninja,
   opencascade-occt_7_6,
   pkg-config,
-  podofo_0_10,
+  podofo0,
   sqlite,
 }:
 let
@@ -51,7 +51,7 @@ rec {
     librsvg
     libuuid
     opencascade-occt
-    podofo_0_10
+    podofo0
     sqlite
   ];
 
diff --git a/pkgs/by-name/kr/krename/package.nix b/pkgs/by-name/kr/krename/package.nix
index 92cc85ddf0f1..7201878a8af8 100644
--- a/pkgs/by-name/kr/krename/package.nix
+++ b/pkgs/by-name/kr/krename/package.nix
@@ -6,7 +6,7 @@
   kdePackages,
   taglib,
   exiv2,
-  podofo_0_10,
+  podofo0,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = with kdePackages; [
     exiv2
-    podofo_0_10
+    podofo0
     kio
     kxmlgui
     qtbase
diff --git a/pkgs/by-name/sc/scribus/package.nix b/pkgs/by-name/sc/scribus/package.nix
index ea6dbf56309e..faba5541389b 100644
--- a/pkgs/by-name/sc/scribus/package.nix
+++ b/pkgs/by-name/sc/scribus/package.nix
@@ -29,7 +29,7 @@
   libzmf,
   pixman,
   pkg-config,
-  podofo_0_10,
+  podofo,
   poppler,
   poppler_data,
   python3,
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     libzmf
     pixman
-    podofo_0_10
+    podofo
     poppler
     poppler_data
     (python3.withPackages (
