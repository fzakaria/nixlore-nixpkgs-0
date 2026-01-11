From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop elitak
Date: Sun, 11 Jan 2026 21:59:32 +0000
Message-ID: <479164.patch.2a212c7c4e12@nixpkgs.nixlore.dev>
In-Reply-To: <479164@nixpkgs.nixlore.dev>
References: <479164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479164/commits/2a212c7c4e1274b7fcef96b3c40454b4a42d8446
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                     | 6 ------
 pkgs/applications/misc/opentx/default.nix           | 1 -
 pkgs/by-name/di/dislocker/package.nix               | 1 -
 pkgs/by-name/ed/edgetx/package.nix                  | 1 -
 pkgs/by-name/fa/factorio/package.nix                | 1 -
 pkgs/by-name/ku/kubo-migrator-unwrapped/package.nix | 1 -
 pkgs/by-name/li/livepeer/package.nix                | 1 -
 pkgs/by-name/st/stm32flash/package.nix              | 2 +-
 pkgs/by-name/su/sunxi-tools/package.nix             | 2 +-
 pkgs/by-name/vc/vcs/package.nix                     | 2 +-
 pkgs/by-name/wr/wraith/package.nix                  | 2 +-
 pkgs/development/python-modules/vncdo/default.nix   | 2 +-
 12 files changed, 5 insertions(+), 17 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index a658758084db..1e1389f21a0e 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7674,12 +7674,6 @@
     githubId = 161958668;
     name = "Élise Souche";
   };
-  elitak = {
-    email = "elitak@gmail.com";
-    github = "elitak";
-    githubId = 769073;
-    name = "Eric Litak";
-  };
   elizagamedev = {
     email = "eliza@eliza.sh";
     github = "elizagamedev";
diff --git a/pkgs/applications/misc/opentx/default.nix b/pkgs/applications/misc/opentx/default.nix
index 3e9d0e569275..0abe97282fad 100644
--- a/pkgs/applications/misc/opentx/default.nix
+++ b/pkgs/applications/misc/opentx/default.nix
@@ -84,7 +84,6 @@ mkDerivation rec {
       "aarch64-linux"
     ];
     maintainers = with lib.maintainers; [
-      elitak
       lopsided98
     ];
   };
diff --git a/pkgs/by-name/di/dislocker/package.nix b/pkgs/by-name/di/dislocker/package.nix
index a0f844006471..5b69c53d45ae 100644
--- a/pkgs/by-name/di/dislocker/package.nix
+++ b/pkgs/by-name/di/dislocker/package.nix
@@ -35,7 +35,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/Aorimn/dislocker/raw/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      elitak
       yuannan
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/ed/edgetx/package.nix b/pkgs/by-name/ed/edgetx/package.nix
index 02d6fd045f38..9be1dbd82716 100644
--- a/pkgs/by-name/ed/edgetx/package.nix
+++ b/pkgs/by-name/ed/edgetx/package.nix
@@ -183,7 +183,6 @@ stdenv.mkDerivation (finalAttrs: {
       "aarch64-linux"
     ];
     maintainers = with lib.maintainers; [
-      elitak
       lopsided98
       wucke13
       xokdvium
diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index b0d5072db3a8..3de81b7191f8 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -224,7 +224,6 @@ let
       license = lib.licenses.unfree;
       maintainers = with lib.maintainers; [
         Baughn
-        elitak
         priegger
         lukegb
       ];
diff --git a/pkgs/by-name/ku/kubo-migrator-unwrapped/package.nix b/pkgs/by-name/ku/kubo-migrator-unwrapped/package.nix
index 4734a263459e..209306c68d05 100644
--- a/pkgs/by-name/ku/kubo-migrator-unwrapped/package.nix
+++ b/pkgs/by-name/ku/kubo-migrator-unwrapped/package.nix
@@ -29,7 +29,6 @@ buildGoModule rec {
     platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       Luflosi
-      elitak
     ];
     mainProgram = "fs-repo-migrations";
   };
diff --git a/pkgs/by-name/li/livepeer/package.nix b/pkgs/by-name/li/livepeer/package.nix
index f64ce89481af..3b3e14643886 100644
--- a/pkgs/by-name/li/livepeer/package.nix
+++ b/pkgs/by-name/li/livepeer/package.nix
@@ -44,7 +44,6 @@ buildGoModule rec {
     homepage = "https://livepeer.org";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      elitak
       bot-wxt1221
     ];
     mainProgram = "livepeer";
diff --git a/pkgs/by-name/st/stm32flash/package.nix b/pkgs/by-name/st/stm32flash/package.nix
index 04bd951034aa..40824675e4c9 100644
--- a/pkgs/by-name/st/stm32flash/package.nix
+++ b/pkgs/by-name/st/stm32flash/package.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation rec {
     homepage = "https://sourceforge.net/projects/stm32flash/";
     license = lib.licenses.gpl2;
     platforms = lib.platforms.all; # Should work on all platforms
-    maintainers = with lib.maintainers; [ elitak ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/su/sunxi-tools/package.nix b/pkgs/by-name/su/sunxi-tools/package.nix
index b20be9e00960..8d1f3a567580 100644
--- a/pkgs/by-name/su/sunxi-tools/package.nix
+++ b/pkgs/by-name/su/sunxi-tools/package.nix
@@ -46,6 +46,6 @@ stdenv.mkDerivation {
     homepage = "http://linux-sunxi.org/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.elitak ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/vc/vcs/package.nix b/pkgs/by-name/vc/vcs/package.nix
index 28a27164dbe2..f9819bbf4f9f 100644
--- a/pkgs/by-name/vc/vcs/package.nix
+++ b/pkgs/by-name/vc/vcs/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation {
     description = "Generates contact sheets from video files";
     homepage = "http://p.outlyer.net/vcs";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ elitak ];
+    maintainers = [ ];
     platforms = with lib.platforms; unix;
     mainProgram = "vcs";
   };
diff --git a/pkgs/by-name/wr/wraith/package.nix b/pkgs/by-name/wr/wraith/package.nix
index 4a352652a438..30f5d63e7a58 100644
--- a/pkgs/by-name/wr/wraith/package.nix
+++ b/pkgs/by-name/wr/wraith/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://wraith.botpack.net/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ elitak ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/development/python-modules/vncdo/default.nix b/pkgs/development/python-modules/vncdo/default.nix
index 575c428595b0..697c7618f0c7 100644
--- a/pkgs/development/python-modules/vncdo/default.nix
+++ b/pkgs/development/python-modules/vncdo/default.nix
@@ -47,7 +47,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/sibson/vncdotool";
     changelog = "https://github.com/sibson/vncdotool/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ elitak ];
+    maintainers = [ ];
     mainProgram = "vncdo";
     platforms = with lib.platforms; linux ++ darwin;
   };
