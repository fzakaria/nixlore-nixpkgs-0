From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openimageio: add missing dependencies
Date: Sat, 11 Oct 2025 19:38:15 +0000
Message-ID: <451100.patch.e17f97b86d15@nixpkgs.nixlore.dev>
In-Reply-To: <451100@nixpkgs.nixlore.dev>
References: <451100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451100/commits/e17f97b86d153c58863eea2ab6d7ea6b5e7fb1a2
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openimageio/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/op/openimageio/package.nix b/pkgs/by-name/op/openimageio/package.nix
index 0d5261d7fd25..ce8842e2bcb1 100644
--- a/pkgs/by-name/op/openimageio/package.nix
+++ b/pkgs/by-name/op/openimageio/package.nix
@@ -8,12 +8,17 @@
   libjpeg,
   libpng,
   libtiff,
+  libwebp,
+  libjxl,
+  libheif,
   opencolorio,
   openexr,
   openjph,
   robin-map,
   unzip,
   fmt,
+  bzip2,
+  ptex,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -42,13 +47,18 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     boost
     giflib
+    libheif
     libjpeg
+    libjxl
     libpng
     libtiff
+    libwebp
     opencolorio
     openexr
     openjph
     robin-map
+    bzip2
+    ptex
   ];
 
   propagatedBuildInputs = [
