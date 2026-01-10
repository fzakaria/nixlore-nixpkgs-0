From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] treewide: rename all references to xorg.fonttosfnt to fonttosfnt
Date: Sat, 10 Jan 2026 21:51:07 +0000
Message-ID: <478832.patch.e9c00365d016@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/e9c00365d01649f77e87dcb722950bd8e08ef996
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ch/cherry/package.nix        | 3 ++-
 pkgs/by-name/cl/clearlyU/package.nix      | 3 ++-
 pkgs/by-name/cr/creep/package.nix         | 3 ++-
 pkgs/by-name/di/dina-font/package.nix     | 3 ++-
 pkgs/by-name/ef/efont-unicode/package.nix | 3 ++-
 pkgs/by-name/en/envypn-font/package.nix   | 3 ++-
 pkgs/by-name/go/gohufont/package.nix      | 3 ++-
 pkgs/by-name/si/siji/package.nix          | 3 ++-
 pkgs/by-name/uc/ucs-fonts/package.nix     | 3 ++-
 pkgs/by-name/un/uni-vga/package.nix       | 3 ++-
 pkgs/by-name/un/unifont/package.nix       | 3 ++-
 pkgs/by-name/uw/uw-ttyp0/package.nix      | 3 ++-
 12 files changed, 24 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/ch/cherry/package.nix b/pkgs/by-name/ch/cherry/package.nix
index 7b7e3406b76b..4b233b4ee62a 100644
--- a/pkgs/by-name/ch/cherry/package.nix
+++ b/pkgs/by-name/ch/cherry/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,7 +18,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
   ];
 
diff --git a/pkgs/by-name/cl/clearlyU/package.nix b/pkgs/by-name/cl/clearlyU/package.nix
index bba31404b07b..5d7e33445a99 100644
--- a/pkgs/by-name/cl/clearlyU/package.nix
+++ b/pkgs/by-name/cl/clearlyU/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   xorg,
+  fonttosfnt,
   libfaketime,
 }:
 
@@ -16,7 +17,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
     libfaketime
   ];
diff --git a/pkgs/by-name/cr/creep/package.nix b/pkgs/by-name/cr/creep/package.nix
index f79b3e228f82..c413d25c5896 100644
--- a/pkgs/by-name/cr/creep/package.nix
+++ b/pkgs/by-name/cr/creep/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   libfaketime,
   xorg,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,7 +20,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     libfaketime
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
   ];
 
diff --git a/pkgs/by-name/di/dina-font/package.nix b/pkgs/by-name/di/dina-font/package.nix
index 4b6c1c613144..312c887f8d0d 100644
--- a/pkgs/by-name/di/dina-font/package.nix
+++ b/pkgs/by-name/di/dina-font/package.nix
@@ -5,6 +5,7 @@
   fontforge,
   bdftopcf,
   xorg,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation {
@@ -27,7 +28,7 @@ stdenv.mkDerivation {
     fontforge
     bdftopcf
     xorg.mkfontscale
-    xorg.fonttosfnt
+    fonttosfnt
   ];
 
   buildPhase = ''
diff --git a/pkgs/by-name/ef/efont-unicode/package.nix b/pkgs/by-name/ef/efont-unicode/package.nix
index 7a867b1cad29..d8aed199c6e8 100644
--- a/pkgs/by-name/ef/efont-unicode/package.nix
+++ b/pkgs/by-name/ef/efont-unicode/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   libfaketime,
   xorg,
+  fonttosfnt,
   bdftopcf,
 }:
 
@@ -19,7 +20,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     libfaketime
     bdftopcf
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
   ];
 
diff --git a/pkgs/by-name/en/envypn-font/package.nix b/pkgs/by-name/en/envypn-font/package.nix
index 9c5bda82eeb1..7109a25a4339 100644
--- a/pkgs/by-name/en/envypn-font/package.nix
+++ b/pkgs/by-name/en/envypn-font/package.nix
@@ -4,6 +4,7 @@
   fetchurl,
   libfaketime,
   xorg,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation rec {
@@ -17,7 +18,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [
     libfaketime
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
   ];
 
diff --git a/pkgs/by-name/go/gohufont/package.nix b/pkgs/by-name/go/gohufont/package.nix
index 8f16374282d8..fc614920df94 100644
--- a/pkgs/by-name/go/gohufont/package.nix
+++ b/pkgs/by-name/go/gohufont/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  fonttosfnt,
   bdf2psf,
   bdftopcf,
   libfaketime,
@@ -23,7 +24,7 @@ stdenv.mkDerivation {
     xorg.mkfontscale
     bdf2psf
     bdftopcf
-    xorg.fonttosfnt
+    fonttosfnt
     libfaketime
   ];
 
diff --git a/pkgs/by-name/si/siji/package.nix b/pkgs/by-name/si/siji/package.nix
index ce144d22d0e8..d901a67070d2 100644
--- a/pkgs/by-name/si/siji/package.nix
+++ b/pkgs/by-name/si/siji/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   libfaketime,
   xorg,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation {
@@ -19,7 +20,7 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     libfaketime
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
   ];
 
diff --git a/pkgs/by-name/uc/ucs-fonts/package.nix b/pkgs/by-name/uc/ucs-fonts/package.nix
index f1908ed4c39c..4f28b74d12f6 100644
--- a/pkgs/by-name/uc/ucs-fonts/package.nix
+++ b/pkgs/by-name/uc/ucs-fonts/package.nix
@@ -5,6 +5,7 @@
   bdftopcf,
   libfaketime,
   xorg,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation {
@@ -31,7 +32,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     bdftopcf
     libfaketime
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
   ];
 
diff --git a/pkgs/by-name/un/uni-vga/package.nix b/pkgs/by-name/un/uni-vga/package.nix
index 021ed73ccc3a..51c1299f6c87 100644
--- a/pkgs/by-name/un/uni-vga/package.nix
+++ b/pkgs/by-name/un/uni-vga/package.nix
@@ -7,6 +7,7 @@
   bdftopcf,
   libfaketime,
   xorg,
+  fonttosfnt,
 }:
 
 stdenv.mkDerivation {
@@ -20,7 +21,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     bdftopcf
     libfaketime
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
diff --git a/pkgs/by-name/un/unifont/package.nix b/pkgs/by-name/un/unifont/package.nix
index c8d96f349836..635df43d4a8c 100644
--- a/pkgs/by-name/un/unifont/package.nix
+++ b/pkgs/by-name/un/unifont/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   xorg,
+  fonttosfnt,
   libfaketime,
 }:
 
@@ -27,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     libfaketime
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
   ];
 
diff --git a/pkgs/by-name/uw/uw-ttyp0/package.nix b/pkgs/by-name/uw/uw-ttyp0/package.nix
index eee4734715fd..c8ff443d3f71 100644
--- a/pkgs/by-name/uw/uw-ttyp0/package.nix
+++ b/pkgs/by-name/uw/uw-ttyp0/package.nix
@@ -6,6 +6,7 @@
   bdftopcf,
   bdf2psf,
   xorg,
+  fonttosfnt,
   targetsDat ? null,
   variantsDat ? null,
 }:
@@ -23,7 +24,7 @@ stdenv.mkDerivation rec {
     perl
     bdftopcf
     bdf2psf
-    xorg.fonttosfnt
+    fonttosfnt
     xorg.mkfontscale
   ];
 
