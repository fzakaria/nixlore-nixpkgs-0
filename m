From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop kiloreux
Date: Tue, 03 Feb 2026 17:33:51 +0000
Message-ID: <486621.patch.cacc96fdeb1a@nixpkgs.nixlore.dev>
In-Reply-To: <486621@nixpkgs.nixlore.dev>
References: <486621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486621/commits/cacc96fdeb1a35a94c41930659e48b3b731447f6
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                         | 6 ------
 pkgs/by-name/li/libaom/package.nix                      | 1 -
 pkgs/by-name/op/opencore-amr/package.nix                | 2 +-
 pkgs/development/perl-modules/ImageExifTool/default.nix | 1 -
 4 files changed, 1 insertion(+), 9 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index c1f632d50fc3..f5980f819e69 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -13806,12 +13806,6 @@
     githubId = 20063;
     name = "Pascal Hertleif";
   };
-  kiloreux = {
-    email = "kiloreux@gmail.com";
-    github = "kiloreux";
-    githubId = 6282557;
-    name = "Kiloreux Emperex";
-  };
   kim0 = {
     email = "email.ahmedkamal@googlemail.com";
     github = "kim0";
diff --git a/pkgs/by-name/li/libaom/package.nix b/pkgs/by-name/li/libaom/package.nix
index 07524dcdbece..f76d6fc46438 100644
--- a/pkgs/by-name/li/libaom/package.nix
+++ b/pkgs/by-name/li/libaom/package.nix
@@ -125,7 +125,6 @@ stdenv.mkDerivation rec {
     homepage = "https://aomedia.org/av1-features/get-started/";
     changelog = "https://aomedia.googlesource.com/aom/+/refs/tags/v${version}/CHANGELOG";
     maintainers = with lib.maintainers; [
-      kiloreux
       dandellion
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/op/opencore-amr/package.nix b/pkgs/by-name/op/opencore-amr/package.nix
index 2063c06d1d48..3b13e6796971 100644
--- a/pkgs/by-name/op/opencore-amr/package.nix
+++ b/pkgs/by-name/op/opencore-amr/package.nix
@@ -17,6 +17,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library of OpenCORE Framework implementation of Adaptive Multi Rate Narrowband and Wideband (AMR-NB and AMR-WB) speech codec.
     Library of VisualOn implementation of Adaptive Multi Rate Wideband (AMR-WB)";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.kiloreux ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/development/perl-modules/ImageExifTool/default.nix b/pkgs/development/perl-modules/ImageExifTool/default.nix
index f9f7adbfff81..b2c9435cf7d2 100644
--- a/pkgs/development/perl-modules/ImageExifTool/default.nix
+++ b/pkgs/development/perl-modules/ImageExifTool/default.nix
@@ -60,7 +60,6 @@ buildPerlPackage rec {
       artistic2
     ];
     maintainers = with lib.maintainers; [
-      kiloreux
       anthonyroussel
     ];
     mainProgram = "exiftool";
