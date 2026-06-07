From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop rardiol
Date: Sun, 07 Jun 2026 10:10:21 +0000
Message-ID: <529093.patch.11e2354defed@nixpkgs.nixlore.dev>
In-Reply-To: <529093@nixpkgs.nixlore.dev>
References: <529093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529093/commits/11e2354defed12f07f7d08a76e6ae28b3412ebad
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                 | 6 ------
 pkgs/by-name/hy/hyperrogue/package.nix          | 2 +-
 pkgs/by-name/li/liberal-crime-squad/package.nix | 2 +-
 pkgs/by-name/li/libtree/package.nix             | 1 -
 pkgs/by-name/sd/SDL2_Pango/package.nix          | 2 +-
 pkgs/games/cataclysm-dda/git.nix                | 2 +-
 6 files changed, 4 insertions(+), 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f86bb07d690f..0834e5b2fc0e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22976,12 +22976,6 @@
     githubId = 1246959;
     name = "Raquel García";
   };
-  rardiol = {
-    email = "ricardo.ardissone@gmail.com";
-    github = "rardiol";
-    githubId = 11351304;
-    name = "Ricardo Ardissone";
-  };
   raskin = {
     email = "7c6f434c@mail.ru";
     github = "7c6f434c";
diff --git a/pkgs/by-name/hy/hyperrogue/package.nix b/pkgs/by-name/hy/hyperrogue/package.nix
index cd0492506027..22358bf1783c 100644
--- a/pkgs/by-name/hy/hyperrogue/package.nix
+++ b/pkgs/by-name/hy/hyperrogue/package.nix
@@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.roguetemple.com/z/hyper/";
     changelog = "https://github.com/zenorogue/hyperrogue/releases/tag/v${finalAttrs.version}";
     mainProgram = "hyperrogue";
-    maintainers = with lib.maintainers; [ rardiol ];
+    maintainers = [ ];
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/li/liberal-crime-squad/package.nix b/pkgs/by-name/li/liberal-crime-squad/package.nix
index a3812708c1b3..f8a2ca4420a2 100644
--- a/pkgs/by-name/li/liberal-crime-squad/package.nix
+++ b/pkgs/by-name/li/liberal-crime-squad/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
       Welcome to Liberal Crime Squad! The Conservatives have taken the Executive, Legislative, and Judicial branches of government. Over time, the Liberal laws of this nation will erode and turn the country into a BACKWOODS YET CORPORATE NIGHTMARE. To prevent this from happening, the Liberal Crime Squad was established. The mood of the country is shifting, and we need to turn things around. Go out on the streets and indoctrinate Conservative automatons. That is, let them see their True Liberal Nature. Then arm them and send them forth to Stop Evil.
     '';
     homepage = "https://github.com/Kamal-Sadek/Liberal-Crime-Squad";
-    maintainers = [ lib.maintainers.rardiol ];
+    maintainers = [ ];
     mainProgram = "crimesquad";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/li/libtree/package.nix b/pkgs/by-name/li/libtree/package.nix
index 6ad5681d5ddf..2ad002f43cd2 100644
--- a/pkgs/by-name/li/libtree/package.nix
+++ b/pkgs/by-name/li/libtree/package.nix
@@ -53,7 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       prusnak
-      rardiol
     ];
   };
 })
diff --git a/pkgs/by-name/sd/SDL2_Pango/package.nix b/pkgs/by-name/sd/SDL2_Pango/package.nix
index f04bf88ecb9b..f3ab9dca5fc9 100644
--- a/pkgs/by-name/sd/SDL2_Pango/package.nix
+++ b/pkgs/by-name/sd/SDL2_Pango/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/markuskimius/SDL2_Pango";
     description = "Library for graphically rendering internationalized and tagged text in SDL2 using TrueType fonts";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ rardiol ];
+    maintainers = [ ];
     teams = [ lib.teams.sdl ];
     inherit (SDL2.meta) platforms;
   };
diff --git a/pkgs/games/cataclysm-dda/git.nix b/pkgs/games/cataclysm-dda/git.nix
index 0bab2db0ba3b..a8b3e562573a 100644
--- a/pkgs/games/cataclysm-dda/git.nix
+++ b/pkgs/games/cataclysm-dda/git.nix
@@ -37,7 +37,7 @@ let
     ];
 
     meta = common.meta // {
-      maintainers = with lib.maintainers; common.meta.maintainers ++ [ rardiol ];
+      maintainers = common.meta.maintainers ++ [ ];
     };
   });
 in
