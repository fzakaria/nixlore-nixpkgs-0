From: "SkeletonXD" <69084362+SkeletonXD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update GeoGebra version and hashes in package.nix
Date: Wed, 04 Feb 2026 16:25:15 +0000
Message-ID: <486962.patch.3ec84d49a814@nixpkgs.nixlore.dev>
In-Reply-To: <486962@nixpkgs.nixlore.dev>
References: <486962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486962/commits/3ec84d49a81404645d4a4dd7fddd48681739f5c8
X-GitHub-Login: SkeletonXD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/geogebra6/package.nix | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/ge/geogebra6/package.nix b/pkgs/by-name/ge/geogebra6/package.nix
index be112c9dc76d..4d20e1792499 100644
--- a/pkgs/by-name/ge/geogebra6/package.nix
+++ b/pkgs/by-name/ge/geogebra6/package.nix
@@ -9,7 +9,7 @@
 }:
 let
   pname = "geogebra";
-  version = "6-0-794-0";
+  version = "6-0-804-0";
 
   srcIcon = geogebra.srcIcon;
   desktopItem = geogebra.desktopItem;
@@ -41,9 +41,8 @@ let
     src = fetchurl {
       urls = [
         "https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"
-        "https://web.archive.org/web/20230824011801/https://download.geogebra.org/installers/6.0/GeoGebra-Linux64-Portable-${version}.zip"
       ];
-      hash = "sha256-sNCq1Xcx/Y5r+SIRiqQYcG9dVsfIC2Ef5KJf+tgfxC8=";
+      hash = "sha256-EU5Tf62TIuGujr34qnNORzs8Zqnx2YxaHsX6Vdbqm9c=";
     };
 
     dontConfigure = true;
@@ -73,14 +72,13 @@ let
   };
 
   darwinPkg = stdenv.mkDerivation {
-    inherit pname version;
+    inherit pname;
 
     src = fetchurl {
       urls = [
-        "https://download.geogebra.org/installers/6.0/GeoGebra-Classic-6-MacOS-Portable-${version}.zip"
-        "https://web.archive.org/web/20230824012900/https://download.geogebra.org/installers/6.0/GeoGebra-Classic-6-MacOS-Portable-${version}.zip"
+        "https://download.geogebra.org/installers/6.0/GeoGebra-Classic-6-MacOS-Portable-6-0-915-1.zip" # No old version. Should be separated from here. (Added and calculated hash for compatibility)
       ];
-      hash = "sha256-CrSoKAjXiejfJHyv8wIpcRr2d8u/50HnatiDm1CdnGQ=";
+      hash = "sha256-wp+MSUsleizqMnXuv7l0i420JYcGoKR5GwOVG7MDiOw=";
     };
 
     dontUnpack = true;
