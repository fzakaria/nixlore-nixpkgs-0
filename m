From: "toonn" <toonn@toonn.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] joypixels: 9.0.0 -> 11.0.0
Date: Fri, 02 Oct 2026 12:39:43 +0000
Message-ID: <569431.patch.29a9f533d084@nixpkgs.nixlore.dev>
In-Reply-To: <569431@nixpkgs.nixlore.dev>
References: <569431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569431/commits/29a9f533d0844c829bebc9c63442e8dc9a3bac51
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jo/joypixels/package.nix | 13 +++++--------
 1 file changed, 5 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/jo/joypixels/package.nix b/pkgs/by-name/jo/joypixels/package.nix
index caf74efdda80..4630cbb39ff7 100644
--- a/pkgs/by-name/jo/joypixels/package.nix
+++ b/pkgs/by-name/jo/joypixels/package.nix
@@ -14,7 +14,7 @@ let
       darwin = rec {
         systemTag = "nix-darwin";
         capitalized = systemTag;
-        fontFile = "JoyPixels-SBIX.ttf";
+        fontFile = "joypixels-sbix.ttf";
       };
     }
     .${kernel.name} or {
@@ -78,7 +78,7 @@ in
 
 stdenv.mkDerivation rec {
   pname = "joypixels";
-  version = "9.0.0";
+  version = "11.0.0";
 
   src =
     assert !acceptLicense -> throwLicense;
@@ -88,9 +88,9 @@ stdenv.mkDerivation rec {
       url = "https://cdn.joypixels.com/distributions/${systemTag}/font/${version}/${fontFile}";
       sha256 =
         {
-          darwin = "sha256-muUxXzz8BePyPsiZocYvM0ebM1H+u84ysN5YUvsMLiU=";
+          darwin = "sha256-NDxhHgnHDenHict39V4W8mLJIqpmBfmDYfsRx7Es06s=";
         }
-        .${kernel.name} or "sha256-pmGsVgYSK/c5OlhOXhNlRBs/XppMXmsHcZeSmIkuED4=";
+        .${kernel.name} or "sha256-taHKy2rin1SE24BKnB8LZ662U8MO9HL5if3+mHQ38Io=";
     };
 
   dontUnpack = true;
@@ -106,10 +106,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Finest emoji you can use legally (formerly EmojiOne)";
     longDescription = ''
-      Updated for 2024! JoyPixels 9.0 includes 3,820 originally crafted icon
-      designs and is 100% Unicode 15.1 compatible. We offer the largest
-      selection of files ranging from png, svg, iconjar, and fonts (sprites
-      available upon request).
+      Updated for 2026! 3,991 originally-crafted emoji, Unicode 17 compatible.
     '';
     homepage = "https://www.joypixels.com/fonts";
     hydraPlatforms = [ ]; # Just a binary file download, nothing to cache.
