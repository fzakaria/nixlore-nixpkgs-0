From: "Andrew Marshall" <andrew@johnandrewmarshall.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] openimageio: alphabetize
Date: Sat, 08 Nov 2025 15:33:21 +0000
Message-ID: <459786.patch.3467ce6effbe@nixpkgs.nixlore.dev>
In-Reply-To: <459786@nixpkgs.nixlore.dev>
References: <459786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459786/commits/3467ce6effbef9e38d23a511ce90c58a29472659
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openimageio/package.nix | 20 ++++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/op/openimageio/package.nix b/pkgs/by-name/op/openimageio/package.nix
index 96eae1217788..534c75aad4e1 100644
--- a/pkgs/by-name/op/openimageio/package.nix
+++ b/pkgs/by-name/op/openimageio/package.nix
@@ -1,25 +1,25 @@
 {
   lib,
-  stdenv,
-  fetchFromGitHub,
   boost,
+  bzip2,
   cmake,
+  fetchFromGitHub,
+  fmt,
   giflib,
+  libheif,
   libjpeg,
+  libjxl,
   libpng,
   libtiff,
-  libwebp,
-  libjxl,
-  libheif,
   libultrahdr,
+  libwebp,
   opencolorio,
   openexr,
   openjph,
+  ptex,
   robin-map,
+  stdenv,
   unzip,
-  fmt,
-  bzip2,
-  ptex,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -47,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
+    bzip2
     giflib
     libheif
     libjpeg
@@ -58,9 +59,8 @@ stdenv.mkDerivation (finalAttrs: {
     opencolorio
     openexr
     openjph
-    robin-map
-    bzip2
     ptex
+    robin-map
   ];
 
   propagatedBuildInputs = [
