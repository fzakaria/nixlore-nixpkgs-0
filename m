From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] photoqt: 5.4.1 -> 5.5
Date: Sun, 06 Dec 2026 21:37:21 +0000
Message-ID: <598473.patch.dc301c74d2ff@nixpkgs.nixlore.dev>
In-Reply-To: <598473@nixpkgs.nixlore.dev>
References: <598473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598473/commits/dc301c74d2ff703dcbf22a22c2d637bc7e70f56c
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ph/photoqt/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ph/photoqt/package.nix b/pkgs/by-name/ph/photoqt/package.nix
index e9ab6fae7f63..0cacaa798302 100644
--- a/pkgs/by-name/ph/photoqt/package.nix
+++ b/pkgs/by-name/ph/photoqt/package.nix
@@ -9,6 +9,7 @@
   libarchive,
   libraw,
   mpv,
+  openslide,
   pugixml,
   qt6,
   qt6Packages,
@@ -17,11 +18,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "photoqt";
-  version = "5.4.1";
+  version = "5.5";
 
   src = fetchurl {
     url = "https://photoqt.org/downloads/source/photoqt-${finalAttrs.version}.tar.gz";
-    hash = "sha256-vCihM84yDfDbz77qigIFQH/LIarH6IHKS3QdFPLZ8Lc=";
+    hash = "sha256-rbwu7T8GjfsiWSndCrV335XtNKz9ZbkQ+VHREf1HG98=";
   };
 
   nativeBuildInputs = [
@@ -36,6 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     graphicsmagick
     libarchive
     libraw
+    openslide
     pugixml
     qt6.qtbase
     qt6.qtcharts
