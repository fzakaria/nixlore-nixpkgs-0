From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop nixinator
Date: Mon, 23 Feb 2026 22:45:26 +0000
Message-ID: <493473.patch.caa9cbd93da3@nixpkgs.nixlore.dev>
In-Reply-To: <493473@nixpkgs.nixlore.dev>
References: <493473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493473/commits/caa9cbd93da32d35ffbd55946dd16d3f8c2b91df
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix       | 7 -------
 nixos/tests/mtp.nix                   | 1 -
 pkgs/by-name/cd/cdogs-sdl/package.nix | 2 +-
 pkgs/by-name/cl/clanlib/package.nix   | 2 +-
 pkgs/by-name/fi/fioctl/package.nix    | 1 -
 pkgs/by-name/me/methane/package.nix   | 2 +-
 pkgs/by-name/se/seren/package.nix     | 1 -
 pkgs/by-name/xs/xsos/package.nix      | 2 +-
 8 files changed, 4 insertions(+), 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0406bcd1ee92..42ae78f8d7f2 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -19207,13 +19207,6 @@
     name = "nixbitcoindev";
     keys = [ { fingerprint = "577A 3452 7F3E 2A85 E80F  E164 DD11 F9AD 5308 B3BA"; } ];
   };
-  nixinator = {
-    email = "33lockdown33@protonmail.com";
-    matrix = "@nixinator:nixos.dev";
-    github = "nixinator";
-    githubId = 66913205;
-    name = "Rick Sanchez";
-  };
   nixy = {
     email = "nixy@nixy.moe";
     github = "nixy";
diff --git a/nixos/tests/mtp.nix b/nixos/tests/mtp.nix
index 6eab7ad995a6..be2ed5b1f018 100644
--- a/nixos/tests/mtp.nix
+++ b/nixos/tests/mtp.nix
@@ -4,7 +4,6 @@
   meta = with pkgs.lib.maintainers; {
     maintainers = [
       matthewcroughan
-      nixinator
     ];
   };
 
diff --git a/pkgs/by-name/cd/cdogs-sdl/package.nix b/pkgs/by-name/cd/cdogs-sdl/package.nix
index 458746e7f744..81ec9e605d3a 100644
--- a/pkgs/by-name/cd/cdogs-sdl/package.nix
+++ b/pkgs/by-name/cd/cdogs-sdl/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://cxong.github.io/cdogs-sdl";
     description = "Open source classic overhead run-and-gun game";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ nixinator ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/cdogs-sdl.x86_64-darwin
   };
diff --git a/pkgs/by-name/cl/clanlib/package.nix b/pkgs/by-name/cl/clanlib/package.nix
index b9a6450a7c5c..6cd6b143c93e 100644
--- a/pkgs/by-name/cl/clanlib/package.nix
+++ b/pkgs/by-name/cl/clanlib/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/sphair/ClanLib";
     description = "Cross platform toolkit library with a primary focus on game creation";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ nixinator ];
+    maintainers = [ ];
     platforms = with lib.platforms; lib.intersectLists linux (x86 ++ arm ++ aarch64 ++ riscv);
   };
 })
diff --git a/pkgs/by-name/fi/fioctl/package.nix b/pkgs/by-name/fi/fioctl/package.nix
index 13e6449acb78..abccce66a7c4 100644
--- a/pkgs/by-name/fi/fioctl/package.nix
+++ b/pkgs/by-name/fi/fioctl/package.nix
@@ -47,7 +47,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/foundriesio/fioctl";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      nixinator
       matthewcroughan
     ];
     mainProgram = "fioctl";
diff --git a/pkgs/by-name/me/methane/package.nix b/pkgs/by-name/me/methane/package.nix
index 052d245f6216..810c583f7950 100644
--- a/pkgs/by-name/me/methane/package.nix
+++ b/pkgs/by-name/me/methane/package.nix
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Clone of Taito's Bubble Bobble arcade game released for Amiga in 1993 by Apache Software";
     mainProgram = "methane";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ nixinator ];
+    maintainers = [ ];
     platforms = [ "x86_64-linux" ];
   };
 })
diff --git a/pkgs/by-name/se/seren/package.nix b/pkgs/by-name/se/seren/package.nix
index e78c1a2a382d..9510f04bec95 100644
--- a/pkgs/by-name/se/seren/package.nix
+++ b/pkgs/by-name/se/seren/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       matthewcroughan
-      nixinator
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/xs/xsos/package.nix b/pkgs/by-name/xs/xsos/package.nix
index 7433646599c4..223deff10e4b 100644
--- a/pkgs/by-name/xs/xsos/package.nix
+++ b/pkgs/by-name/xs/xsos/package.nix
@@ -55,6 +55,6 @@ stdenv.mkDerivation (finalAttrs: {
       "i686-linux"
       "x86_64-linux"
     ];
-    maintainers = [ lib.maintainers.nixinator ];
+    maintainers = [ ];
   };
 })
