From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/3]_sealcurses:_0-unstable-2026-03-22_=E2=86=92_0-unsta?= =?utf-8?q?ble-2026-11-07?=
Date: Sun, 08 Nov 2026 12:16:32 +0000
Message-ID: <584925.patch.4820daa58548@nixpkgs.nixlore.dev>
In-Reply-To: <584925@nixpkgs.nixlore.dev>
References: <584925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584925/commits/4820daa58548787438bdeea4b5dca77dd3c55e88
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/sealcurses/package.nix | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/se/sealcurses/package.nix b/pkgs/by-name/se/sealcurses/package.nix
index b27da69d7ff5..d6498f2bac4b 100644
--- a/pkgs/by-name/se/sealcurses/package.nix
+++ b/pkgs/by-name/se/sealcurses/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  fetchFromGitea,
+  fetchFromCodeberg,
   cmake,
   pkg-config,
   ncurses,
@@ -10,14 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "sealcurses";
-  version = "0-unstable-2026-03-22"; # No release yet
+  version = "0-unstable-2026-11-07"; # No release yet
 
-  src = fetchFromGitea {
-    domain = "git.skyjake.fi";
+  src = fetchFromCodeberg {
     owner = "skyjake";
     repo = "sealcurses";
-    rev = "35c2e0332301f7aa14d3a849b30a844d65fa81bd";
-    hash = "sha256-ILskZo5BNw4JK6n0ig2ULkUI7k9mdPjuk4VVEB7jx8c=";
+    rev = "bdfc65f5270a734a238f93736eb3d9c82ad4848e";
+    hash = "sha256-K1CIRldPr1+E/Pd2OE1ixILaWbm+C2cG74DgopHGAsU=";
   };
 
   nativeBuildInputs = [
@@ -34,7 +33,7 @@ stdenv.mkDerivation {
 
   meta = {
     description = "SDL Emulation and Adaptation Layer for Curses (ncursesw)";
-    homepage = "https://git.skyjake.fi/skyjake/sealcurses";
+    homepage = "https://codeberg.org/skyjake/sealcurses";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [ sikmir ];
     platforms = lib.platforms.unix;
