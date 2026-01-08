From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libbluray: move comment to meta.longDescription
Date: Thu, 08 Jan 2026 02:46:21 +0000
Message-ID: <477950.patch.10a9d1b8ed40@nixpkgs.nixlore.dev>
In-Reply-To: <477950@nixpkgs.nixlore.dev>
References: <477950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477950/commits/10a9d1b8ed40c5b5afd1366043d067c4bb38a9f8
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libbluray/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libbluray/package.nix b/pkgs/by-name/li/libbluray/package.nix
index c81c0f3eb739..fac5602aa0e6 100644
--- a/pkgs/by-name/li/libbluray/package.nix
+++ b/pkgs/by-name/li/libbluray/package.nix
@@ -22,9 +22,6 @@
   libbluray-full, # Used for tests
 }:
 
-# Info on how to use:
-# https://wiki.archlinux.org/index.php/BluRay
-
 let
   jre = jre21_minimal.override {
     modules = [
@@ -93,6 +90,7 @@ stdenv.mkDerivation rec {
   meta = {
     homepage = "http://www.videolan.org/developers/libbluray.html";
     description = "Library to access Blu-Ray disks for video playback";
+    longDescription = "See <https://wiki.archlinux.org/title/Blu-ray> how to use";
     license = lib.licenses.lgpl21;
     maintainers = [ lib.maintainers.amarshall ];
     platforms = lib.platforms.unix;
