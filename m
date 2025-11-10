From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] treewide: remove iedame
Date: Mon, 10 Nov 2025 13:43:38 +0000
Message-ID: <460343.patch.fba21b3d2240@nixpkgs.nixlore.dev>
In-Reply-To: <460343@nixpkgs.nixlore.dev>
References: <460343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460343/commits/fba21b3d2240767ef469dfec51d3284a31fcb137
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                        |  6 ------
 pkgs/applications/graphics/xournalpp/default.nix       |  5 +----
 pkgs/applications/misc/lutris/default.nix              |  5 +----
 .../science/electronics/librepcb/default.nix           |  1 -
 pkgs/applications/science/misc/vite/default.nix        |  2 +-
 pkgs/by-name/_1/_1password-cli/package.nix             |  1 -
 pkgs/by-name/_1/_1password-gui/package.nix             |  1 -
 pkgs/by-name/ad/adwsteamgtk/package.nix                |  5 +----
 pkgs/by-name/al/alure/package.nix                      |  2 +-
 pkgs/by-name/ap/appcleaner/package.nix                 |  5 +----
 pkgs/by-name/ar/aranym/package.nix                     |  2 +-
 pkgs/by-name/ar/arduino-ide/package.nix                |  5 +----
 pkgs/by-name/ba/backrest/package.nix                   |  2 +-
 pkgs/by-name/bb/bbedit/package.nix                     |  2 +-
 pkgs/by-name/bl/bloodspilot-client/package.nix         |  5 +----
 pkgs/by-name/bl/bloodspilot-server/package.nix         |  5 +----
 pkgs/by-name/bo/bolt-launcher/package.nix              |  1 -
 pkgs/by-name/bo/borgbackup/package.nix                 |  1 -
 pkgs/by-name/cu/cutechess/package.nix                  |  2 +-
 pkgs/by-name/cu/cutemaze/package.nix                   |  5 +----
 pkgs/by-name/cy/cyberduck/package.nix                  |  1 -
 pkgs/by-name/en/ente-auth/package.nix                  |  1 -
 pkgs/by-name/en/ente-cli/package.nix                   |  5 +----
 pkgs/by-name/en/ente-desktop/package.nix               |  1 -
 pkgs/by-name/en/ente-web/package.nix                   |  1 -
 pkgs/by-name/fa/fallout-ce/package.nix                 |  5 +----
 pkgs/by-name/fa/fallout2-ce/package.nix                |  5 +----
 pkgs/by-name/ff/fflogs/package.nix                     |  5 +----
 pkgs/by-name/fi/filezilla/package.nix                  |  5 +----
 pkgs/by-name/fl/flightgear/package.nix                 |  5 +----
 pkgs/by-name/fr/freedink/package.nix                   |  2 +-
 pkgs/by-name/fr/freeorion/package.nix                  |  2 +-
 pkgs/by-name/fr/fritzing/package.nix                   |  1 -
 pkgs/by-name/ga/garden-of-coloured-lights/package.nix  |  2 +-
 pkgs/by-name/ge/geogebra/package.nix                   |  1 -
 pkgs/by-name/ge/geogebra6/package.nix                  |  1 -
 pkgs/by-name/ge/getdp/package.nix                      |  2 +-
 pkgs/by-name/gh/ghostscript/package.nix                |  5 +----
 pkgs/by-name/gm/gmsh/package.nix                       |  2 +-
 pkgs/by-name/go/gogdl/package.nix                      |  2 +-
 pkgs/by-name/he/heroic-unwrapped/epic-integration.nix  |  2 +-
 pkgs/by-name/he/heroic-unwrapped/legendary.nix         |  2 +-
 pkgs/by-name/he/heroic-unwrapped/package.nix           |  2 +-
 pkgs/by-name/is/istat-menus/package.nix                |  5 +----
 pkgs/by-name/it/itsycal/package.nix                    |  5 +----
 pkgs/by-name/ke/keka/package.nix                       |  5 +----
 pkgs/by-name/li/libfilezilla/package.nix               |  5 +----
 pkgs/by-name/li/lincity-ng/package.nix                 |  5 +----
 pkgs/by-name/li/lincity/package.nix                    |  2 +-
 pkgs/by-name/lu/ludusavi/package.nix                   |  1 -
 pkgs/by-name/lu/lugaru/package.nix                     |  2 +-
 pkgs/by-name/me/megasync/package.nix                   |  2 +-
 pkgs/by-name/mi/microsoft-edge/package.nix             |  1 -
 pkgs/by-name/mo/mountain-duck/package.nix              |  5 +----
 pkgs/by-name/mt/mtpaint/package.nix                    |  2 +-
 pkgs/by-name/mu/museum/package.nix                     |  1 -
 pkgs/by-name/ne/nethack/package.nix                    |  2 +-
 pkgs/by-name/nv/nvd/package.nix                        |  5 +----
 pkgs/by-name/op/openlierox/package.nix                 |  5 +----
 pkgs/by-name/op/opensurge/package.nix                  |  2 +-
 pkgs/by-name/pg/pgbackrest/package.nix                 |  5 +----
 pkgs/by-name/po/podman-tui/package.nix                 |  2 +-
 pkgs/by-name/po/pomodoro-gtk/package.nix               |  5 +----
 pkgs/by-name/pr/pro-office-calculator/package.nix      |  5 +----
 pkgs/by-name/ra/rare/package.nix                       |  2 +-
 pkgs/by-name/ri/ringracers/package.nix                 |  5 +----
 pkgs/by-name/ro/robodoc/package.nix                    |  2 +-
 pkgs/by-name/ru/runescape/package.nix                  | 10 ++--------
 pkgs/by-name/sc/scanmem/package.nix                    |  2 +-
 pkgs/by-name/sg/sgt-puzzles/package.nix                |  1 -
 pkgs/by-name/si/simulide/package.nix                   |  1 -
 pkgs/by-name/sl/sloth-app/package.nix                  |  5 +----
 pkgs/by-name/sp/spotify/darwin.nix                     |  1 -
 pkgs/by-name/st/stats/package.nix                      |  1 -
 pkgs/by-name/ty/typioca/package.nix                    |  2 +-
 pkgs/by-name/un/unciv/package.nix                      |  2 +-
 pkgs/by-name/vo/vorta/package.nix                      |  5 +----
 pkgs/by-name/we/wesnoth/package.nix                    |  5 +----
 pkgs/by-name/xp/xpilot-ng/package.nix                  |  5 +----
 pkgs/development/python-modules/img2pdf/default.nix    |  1 -
 80 files changed, 60 insertions(+), 185 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4ef067bbd57e..02937fdc2279 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -10840,12 +10840,6 @@
     githubId = 1550265;
     name = "Dominic Steinitz";
   };
-  iedame = {
-    email = "git@ieda.me";
-    github = "iedame";
-    githubId = 60272;
-    name = "Rafael Ieda";
-  };
   if-loop69420 = {
     github = "if-loop69420";
     githubId = 81078181;
diff --git a/pkgs/applications/graphics/xournalpp/default.nix b/pkgs/applications/graphics/xournalpp/default.nix
index 0d1eb3e9bab3..a64f5fee2efa 100644
--- a/pkgs/applications/graphics/xournalpp/default.nix
+++ b/pkgs/applications/graphics/xournalpp/default.nix
@@ -84,10 +84,7 @@ stdenv.mkDerivation rec {
     homepage = "https://xournalpp.github.io/";
     changelog = "https://github.com/xournalpp/xournalpp/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      sikmir
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ sikmir ];
     platforms = lib.platforms.unix;
     mainProgram = "xournalpp";
   };
diff --git a/pkgs/applications/misc/lutris/default.nix b/pkgs/applications/misc/lutris/default.nix
index 0db487ac04c3..695e27216873 100644
--- a/pkgs/applications/misc/lutris/default.nix
+++ b/pkgs/applications/misc/lutris/default.nix
@@ -155,10 +155,7 @@ buildPythonApplication rec {
     homepage = "https://lutris.net";
     description = "Open Source gaming platform for GNU/Linux";
     license = licenses.gpl3Plus;
-    maintainers = with maintainers; [
-      rapiteanu
-      iedame
-    ];
+    maintainers = with maintainers; [ rapiteanu ];
     platforms = platforms.linux;
     mainProgram = "lutris";
   };
diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
index aade996079f6..4beee81b114d 100644
--- a/pkgs/applications/science/electronics/librepcb/default.nix
+++ b/pkgs/applications/science/electronics/librepcb/default.nix
@@ -63,7 +63,6 @@ stdenv.mkDerivation rec {
     maintainers = with maintainers; [
       luz
       thoughtpolice
-      iedame
     ];
     license = licenses.gpl3Plus;
     platforms = platforms.linux;
diff --git a/pkgs/applications/science/misc/vite/default.nix b/pkgs/applications/science/misc/vite/default.nix
index 956cf1f81569..1bdabe3875d6 100644
--- a/pkgs/applications/science/misc/vite/default.nix
+++ b/pkgs/applications/science/misc/vite/default.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     homepage = "http://vite.gforge.inria.fr/";
     license = lib.licenses.cecill20;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/_1/_1password-cli/package.nix b/pkgs/by-name/_1/_1password-cli/package.nix
index 67ea511875f7..203aac1dbe54 100644
--- a/pkgs/by-name/_1/_1password-cli/package.nix
+++ b/pkgs/by-name/_1/_1password-cli/package.nix
@@ -93,7 +93,6 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       joelburget
       khaneliman
-      iedame
     ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     license = lib.licenses.unfree;
diff --git a/pkgs/by-name/_1/_1password-gui/package.nix b/pkgs/by-name/_1/_1password-gui/package.nix
index 5d16e783a215..f942a934d246 100644
--- a/pkgs/by-name/_1/_1password-gui/package.nix
+++ b/pkgs/by-name/_1/_1password-gui/package.nix
@@ -35,7 +35,6 @@ let
       timstott
       sebtm
       bdd
-      iedame
     ];
     platforms = [
       "x86_64-linux"
diff --git a/pkgs/by-name/ad/adwsteamgtk/package.nix b/pkgs/by-name/ad/adwsteamgtk/package.nix
index ea511de07ff4..870949986859 100644
--- a/pkgs/by-name/ad/adwsteamgtk/package.nix
+++ b/pkgs/by-name/ad/adwsteamgtk/package.nix
@@ -46,10 +46,7 @@ python3Packages.buildPythonApplication rec {
     description = "Simple Gtk wrapper for Adwaita-for-Steam";
     homepage = "https://github.com/Foldex/AdwSteamGtk";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      reedrw
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ reedrw ];
     mainProgram = "adwaita-steam-gtk";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/al/alure/package.nix b/pkgs/by-name/al/alure/package.nix
index 8dc838ea4ced..902de43b04d9 100644
--- a/pkgs/by-name/al/alure/package.nix
+++ b/pkgs/by-name/al/alure/package.nix
@@ -28,6 +28,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/kcat/alure";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/ap/appcleaner/package.nix b/pkgs/by-name/ap/appcleaner/package.nix
index c353691274a7..d84f642a9bc3 100644
--- a/pkgs/by-name/ap/appcleaner/package.nix
+++ b/pkgs/by-name/ap/appcleaner/package.nix
@@ -30,10 +30,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://freemacsoft.net/appcleaner";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [
-      emilytrau
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ emilytrau ];
     platforms = lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/ar/aranym/package.nix b/pkgs/by-name/ar/aranym/package.nix
index 23a8155b79bb..627790626b4d 100644
--- a/pkgs/by-name/ar/aranym/package.nix
+++ b/pkgs/by-name/ar/aranym/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     license = with lib.licenses; [ gpl2Plus ];
     mainProgram = "aranym";
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     # never successfully built on Hydra for darwin or aarch64 linux
     broken = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isAarch64;
diff --git a/pkgs/by-name/ar/arduino-ide/package.nix b/pkgs/by-name/ar/arduino-ide/package.nix
index 76b6d956d922..10ef56583a6d 100644
--- a/pkgs/by-name/ar/arduino-ide/package.nix
+++ b/pkgs/by-name/ar/arduino-ide/package.nix
@@ -32,10 +32,7 @@ appimageTools.wrapType2 {
     changelog = "https://github.com/arduino/arduino-ide/releases/tag/${version}";
     license = lib.licenses.agpl3Only;
     mainProgram = "arduino-ide";
-    maintainers = with lib.maintainers; [
-      clerie
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ clerie ];
     platforms = [ "x86_64-linux" ];
   };
 }
diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
index 2a4f0b1a5f8b..6f3d0906dc40 100644
--- a/pkgs/by-name/ba/backrest/package.nix
+++ b/pkgs/by-name/ba/backrest/package.nix
@@ -119,7 +119,7 @@ buildGoModule {
     homepage = "https://github.com/garethgeorge/backrest";
     changelog = "https://github.com/garethgeorge/backrest/releases/tag/v${version}";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     mainProgram = "backrest";
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/bb/bbedit/package.nix b/pkgs/by-name/bb/bbedit/package.nix
index 2c39f1e6ca57..948111ed505b 100644
--- a/pkgs/by-name/bb/bbedit/package.nix
+++ b/pkgs/by-name/bb/bbedit/package.nix
@@ -34,7 +34,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Powerful and full-featured professional HTML and text editor for macOS";
     homepage = "https://www.barebones.com/products/bbedit/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
diff --git a/pkgs/by-name/bl/bloodspilot-client/package.nix b/pkgs/by-name/bl/bloodspilot-client/package.nix
index a6396e8aaad3..7436908119bb 100644
--- a/pkgs/by-name/bl/bloodspilot-client/package.nix
+++ b/pkgs/by-name/bl/bloodspilot-client/package.nix
@@ -41,10 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "bloodspilot-client-sdl";
     homepage = "http://bloodspilot.sf.net/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      raskin
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ raskin ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/bl/bloodspilot-server/package.nix b/pkgs/by-name/bl/bloodspilot-server/package.nix
index d7991a6a5e58..bae259847895 100644
--- a/pkgs/by-name/bl/bloodspilot-server/package.nix
+++ b/pkgs/by-name/bl/bloodspilot-server/package.nix
@@ -28,10 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "xpilots";
     homepage = "http://bloodspilot.sf.net/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      raskin
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ raskin ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index e9a0f451b99d..81f60521132d 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -155,7 +155,6 @@ buildFHSEnv {
     maintainers = with lib.maintainers; [
       nezia
       jaspersurmont
-      iedame
     ];
     platforms = lib.platforms.linux;
     mainProgram = "${bolt.name}";
diff --git a/pkgs/by-name/bo/borgbackup/package.nix b/pkgs/by-name/bo/borgbackup/package.nix
index be12bcedeedd..d37d9e471bba 100644
--- a/pkgs/by-name/bo/borgbackup/package.nix
+++ b/pkgs/by-name/bo/borgbackup/package.nix
@@ -153,7 +153,6 @@ python.pkgs.buildPythonApplication rec {
     maintainers = with maintainers; [
       dotlambda
       globin
-      iedame
     ];
   };
 }
diff --git a/pkgs/by-name/cu/cutechess/package.nix b/pkgs/by-name/cu/cutechess/package.nix
index cac459a1656d..01156db18db4 100644
--- a/pkgs/by-name/cu/cutechess/package.nix
+++ b/pkgs/by-name/cu/cutechess/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "GUI, CLI, and library for playing chess";
     homepage = "https://cutechess.com/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     platforms = with lib.platforms; (linux ++ windows);
     mainProgram = "cutechess";
   };
diff --git a/pkgs/by-name/cu/cutemaze/package.nix b/pkgs/by-name/cu/cutemaze/package.nix
index 7569510e6dfd..6af04d14ba57 100644
--- a/pkgs/by-name/cu/cutemaze/package.nix
+++ b/pkgs/by-name/cu/cutemaze/package.nix
@@ -49,10 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "cutemaze";
     homepage = "https://gottcode.org/cutemaze/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [
-      dotlambda
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ dotlambda ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/cy/cyberduck/package.nix b/pkgs/by-name/cy/cyberduck/package.nix
index cc77e28457b8..8ec704005524 100644
--- a/pkgs/by-name/cy/cyberduck/package.nix
+++ b/pkgs/by-name/cy/cyberduck/package.nix
@@ -53,7 +53,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       emilytrau
       DimitarNestorov
-      iedame
     ];
     platforms = lib.platforms.darwin;
     mainProgram = "cyberduck";
diff --git a/pkgs/by-name/en/ente-auth/package.nix b/pkgs/by-name/en/ente-auth/package.nix
index 952e0458bb9e..447e285135ab 100644
--- a/pkgs/by-name/en/ente-auth/package.nix
+++ b/pkgs/by-name/en/ente-auth/package.nix
@@ -114,7 +114,6 @@ flutter332.buildFlutterApplication rec {
       schnow265
       zi3m5f
       gepbird
-      iedame
     ];
     mainProgram = "enteauth";
     platforms = [
diff --git a/pkgs/by-name/en/ente-cli/package.nix b/pkgs/by-name/en/ente-cli/package.nix
index 72bcdd88444b..a4e5a7994861 100644
--- a/pkgs/by-name/en/ente-cli/package.nix
+++ b/pkgs/by-name/en/ente-cli/package.nix
@@ -86,10 +86,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/ente-io/ente/tree/main/cli#readme";
     changelog = "https://github.com/ente-io/ente/releases/tag/cli-v${finalAttrs.version}";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [
-      zi3m5f
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ zi3m5f ];
     mainProgram = "ente";
   };
 })
diff --git a/pkgs/by-name/en/ente-desktop/package.nix b/pkgs/by-name/en/ente-desktop/package.nix
index 679e230e52cf..b1c4c9af23e9 100644
--- a/pkgs/by-name/en/ente-desktop/package.nix
+++ b/pkgs/by-name/en/ente-desktop/package.nix
@@ -142,7 +142,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       pinpox
       yuka
-      iedame
     ];
     platforms = lib.platforms.all;
     broken = stdenv.hostPlatform.isDarwin;
diff --git a/pkgs/by-name/en/ente-web/package.nix b/pkgs/by-name/en/ente-web/package.nix
index 64b3d99025fe..0f8dc49f68b2 100644
--- a/pkgs/by-name/en/ente-web/package.nix
+++ b/pkgs/by-name/en/ente-web/package.nix
@@ -85,7 +85,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       pinpox
       oddlama
-      iedame
     ];
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/fa/fallout-ce/package.nix b/pkgs/by-name/fa/fallout-ce/package.nix
index ea5bdbe4dc82..f78478764167 100644
--- a/pkgs/by-name/fa/fallout-ce/package.nix
+++ b/pkgs/by-name/fa/fallout-ce/package.nix
@@ -94,10 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/alexbatalov/fallout1-ce";
     license = lib.licenses.sustainableUse;
-    maintainers = with lib.maintainers; [
-      hughobrien
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ hughobrien ];
     platforms = lib.platforms.linux;
     mainProgram = "fallout-ce";
   };
diff --git a/pkgs/by-name/fa/fallout2-ce/package.nix b/pkgs/by-name/fa/fallout2-ce/package.nix
index 202060bdd73d..befcd331fa73 100644
--- a/pkgs/by-name/fa/fallout2-ce/package.nix
+++ b/pkgs/by-name/fa/fallout2-ce/package.nix
@@ -98,10 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/alexbatalov/fallout2-ce";
     license = lib.licenses.sustainableUse;
-    maintainers = with lib.maintainers; [
-      hughobrien
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ hughobrien ];
     platforms = lib.platforms.linux;
     mainProgram = "fallout2-ce";
   };
diff --git a/pkgs/by-name/ff/fflogs/package.nix b/pkgs/by-name/ff/fflogs/package.nix
index 8217a17819ff..8cb23a6b8a53 100644
--- a/pkgs/by-name/ff/fflogs/package.nix
+++ b/pkgs/by-name/ff/fflogs/package.nix
@@ -32,10 +32,7 @@ appimageTools.wrapType2 {
     license = licenses.unfree; # no license listed
     mainProgram = "fflogs";
     platforms = platforms.linux;
-    maintainers = with maintainers; [
-      keysmashes
-      iedame
-    ];
+    maintainers = with maintainers; [ keysmashes ];
     sourceProvenance = with sourceTypes; [ binaryNativeCode ];
   };
 }
diff --git a/pkgs/by-name/fi/filezilla/package.nix b/pkgs/by-name/fi/filezilla/package.nix
index 6f481421e95d..951112e82be5 100644
--- a/pkgs/by-name/fi/filezilla/package.nix
+++ b/pkgs/by-name/fi/filezilla/package.nix
@@ -70,9 +70,6 @@ stdenv.mkDerivation {
     '';
     license = licenses.gpl2;
     platforms = platforms.linux;
-    maintainers = with maintainers; [
-      pSub
-      iedame
-    ];
+    maintainers = with maintainers; [ pSub ];
   };
 }
diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index 056b3269774a..e7dff70ac77d 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -106,10 +106,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Flight simulator";
-    maintainers = with lib.maintainers; [
-      raskin
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ raskin ];
     platforms = lib.platforms.linux;
     hydraPlatforms = [ ]; # disabled from hydra because it's so big
     license = lib.licenses.gpl2Plus;
diff --git a/pkgs/by-name/fr/freedink/package.nix b/pkgs/by-name/fr/freedink/package.nix
index 403987aa189c..3917d5cc78ac 100644
--- a/pkgs/by-name/fr/freedink/package.nix
+++ b/pkgs/by-name/fr/freedink/package.nix
@@ -119,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://gnu.org/software/freedink/"; # Formerly http://www.freedink.org
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "freedink";
   };
diff --git a/pkgs/by-name/fr/freeorion/package.nix b/pkgs/by-name/fr/freeorion/package.nix
index b825fa1cde31..8e33e5d72d69 100644
--- a/pkgs/by-name/fr/freeorion/package.nix
+++ b/pkgs/by-name/fr/freeorion/package.nix
@@ -89,6 +89,6 @@ stdenv.mkDerivation (finalAttrs: {
       cc-by-sa-30
     ];
     platforms = platforms.linux;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/fr/fritzing/package.nix b/pkgs/by-name/fr/fritzing/package.nix
index 17bdcf72565f..92ed4b12e155 100644
--- a/pkgs/by-name/fr/fritzing/package.nix
+++ b/pkgs/by-name/fr/fritzing/package.nix
@@ -132,7 +132,6 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       robberer
       muscaln
-      iedame
     ];
     platforms = lib.platforms.unix;
     mainProgram = "Fritzing";
diff --git a/pkgs/by-name/ga/garden-of-coloured-lights/package.nix b/pkgs/by-name/ga/garden-of-coloured-lights/package.nix
index a851110e7e12..4ad230655160 100644
--- a/pkgs/by-name/ga/garden-of-coloured-lights/package.nix
+++ b/pkgs/by-name/ga/garden-of-coloured-lights/package.nix
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Old-school vertical shoot-em-up / bullet hell";
     mainProgram = "garden";
     homepage = "https://sourceforge.net/projects/garden/";
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     license = lib.licenses.gpl3;
   };
 })
diff --git a/pkgs/by-name/ge/geogebra/package.nix b/pkgs/by-name/ge/geogebra/package.nix
index 00e8f159e7f5..af4dec8c0c3d 100644
--- a/pkgs/by-name/ge/geogebra/package.nix
+++ b/pkgs/by-name/ge/geogebra/package.nix
@@ -48,7 +48,6 @@ let
     maintainers = with maintainers; [
       sikmir
       soupglasses
-      iedame
     ];
     license = with licenses; [
       gpl3
diff --git a/pkgs/by-name/ge/geogebra6/package.nix b/pkgs/by-name/ge/geogebra6/package.nix
index ce76216cf6bc..3f9b349401b1 100644
--- a/pkgs/by-name/ge/geogebra6/package.nix
+++ b/pkgs/by-name/ge/geogebra6/package.nix
@@ -25,7 +25,6 @@ let
     maintainers = with maintainers; [
       voidless
       sikmir
-      iedame
     ];
     license = licenses.geogebra;
     sourceProvenance = with sourceTypes; [
diff --git a/pkgs/by-name/ge/getdp/package.nix b/pkgs/by-name/ge/getdp/package.nix
index 2fc9925b416a..38b4807c8fa8 100644
--- a/pkgs/by-name/ge/getdp/package.nix
+++ b/pkgs/by-name/ge/getdp/package.nix
@@ -51,7 +51,7 @@ stdenv.mkDerivation {
     '';
     homepage = "http://getdp.info/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/gh/ghostscript/package.nix b/pkgs/by-name/gh/ghostscript/package.nix
index 38b90bc90cd6..72b8d217748e 100644
--- a/pkgs/by-name/gh/ghostscript/package.nix
+++ b/pkgs/by-name/gh/ghostscript/package.nix
@@ -247,10 +247,7 @@ stdenv.mkDerivation rec {
     '';
     license = lib.licenses.agpl3Plus;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [
-      tobim
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ tobim ];
     mainProgram = "gs";
   };
 }
diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
index c27b128b153d..1b7b9655a6b7 100644
--- a/pkgs/by-name/gm/gmsh/package.nix
+++ b/pkgs/by-name/gm/gmsh/package.nix
@@ -113,6 +113,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gmsh.info/";
     changelog = "https://gitlab.onelab.info/gmsh/gmsh/-/releases/gmsh_${lib.concatStringsSep "_" (lib.versions.splitVersion finalAttrs.version)}#changelog";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/go/gogdl/package.nix b/pkgs/by-name/go/gogdl/package.nix
index 89485c76662a..d553563a35c4 100644
--- a/pkgs/by-name/go/gogdl/package.nix
+++ b/pkgs/by-name/go/gogdl/package.nix
@@ -32,7 +32,7 @@ python3Packages.buildPythonApplication rec {
     mainProgram = "gogdl";
     homepage = "https://github.com/Heroic-Games-Launcher/heroic-gogdl";
     license = with licenses; [ gpl3 ];
-    maintainers = with maintainers; [ iedame ];
+    maintainers = [ ];
   };
 
   # Upstream no longer create git tags when bumping the version, so we have to
diff --git a/pkgs/by-name/he/heroic-unwrapped/epic-integration.nix b/pkgs/by-name/he/heroic-unwrapped/epic-integration.nix
index bcd6f7f1dd28..a5c9d6cf59ce 100644
--- a/pkgs/by-name/he/heroic-unwrapped/epic-integration.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/epic-integration.nix
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Etaash-mathamsetty/heroic-epic-integration";
     changelog = "https://github.com/Etaash-mathamsetty/heroic-epic-integration/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
   };
 
   passthru.updateScript = gitUpdater { };
diff --git a/pkgs/by-name/he/heroic-unwrapped/legendary.nix b/pkgs/by-name/he/heroic-unwrapped/legendary.nix
index 7e9aca05af29..8d272d5d306c 100644
--- a/pkgs/by-name/he/heroic-unwrapped/legendary.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/legendary.nix
@@ -37,7 +37,7 @@ python3Packages.buildPythonApplication {
     '';
     homepage = "https://github.com/Heroic-Games-Launcher/legendary";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ iedame ];
+    maintainers = [ ];
     mainProgram = "legendary";
   };
 
diff --git a/pkgs/by-name/he/heroic-unwrapped/package.nix b/pkgs/by-name/he/heroic-unwrapped/package.nix
index 40ddf2d279fa..67449b132c17 100644
--- a/pkgs/by-name/he/heroic-unwrapped/package.nix
+++ b/pkgs/by-name/he/heroic-unwrapped/package.nix
@@ -124,7 +124,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher";
     changelog = "https://github.com/Heroic-Games-Launcher/HeroicGamesLauncher/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     # Heroic may work on nix-darwin, but it needs a dedicated maintainer for the platform.
     # It may also work on other Linux targets, but all the game stores only
     # support x86 Linux, so it would require extra hacking to run games via QEMU
diff --git a/pkgs/by-name/is/istat-menus/package.nix b/pkgs/by-name/is/istat-menus/package.nix
index 735c129521f1..b01cbd3a3755 100644
--- a/pkgs/by-name/is/istat-menus/package.nix
+++ b/pkgs/by-name/is/istat-menus/package.nix
@@ -48,10 +48,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Set of nine separate and highly configurable menu items that let you know exactly what's going on inside your Mac";
     homepage = "https://bjango.com/mac/istatmenus/";
     license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      FlameFlag
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ FlameFlag ];
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
diff --git a/pkgs/by-name/it/itsycal/package.nix b/pkgs/by-name/it/itsycal/package.nix
index 2f6c0ad48f17..a2473445bedf 100644
--- a/pkgs/by-name/it/itsycal/package.nix
+++ b/pkgs/by-name/it/itsycal/package.nix
@@ -31,10 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     description = "Tiny menu bar calendar";
     homepage = "https://www.mowglii.com/itsycal/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      FlameFlag
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ FlameFlag ];
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
diff --git a/pkgs/by-name/ke/keka/package.nix b/pkgs/by-name/ke/keka/package.nix
index 82c36600c333..fcea35e15e49 100644
--- a/pkgs/by-name/ke/keka/package.nix
+++ b/pkgs/by-name/ke/keka/package.nix
@@ -31,10 +31,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://www.keka.io";
     license = lib.licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [
-      emilytrau
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ emilytrau ];
     platforms = lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/li/libfilezilla/package.nix b/pkgs/by-name/li/libfilezilla/package.nix
index f9bb201a5a44..2e13cea6a997 100644
--- a/pkgs/by-name/li/libfilezilla/package.nix
+++ b/pkgs/by-name/li/libfilezilla/package.nix
@@ -42,10 +42,7 @@ stdenv.mkDerivation {
     homepage = "https://lib.filezilla-project.org/";
     description = "Modern C++ library, offering some basic functionality to build high-performing, platform-independent programs";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [
-      pSub
-      iedame
-    ];
+    maintainers = with maintainers; [ pSub ];
     platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
   };
diff --git a/pkgs/by-name/li/lincity-ng/package.nix b/pkgs/by-name/li/lincity-ng/package.nix
index 734b8868105c..bf18626698d7 100644
--- a/pkgs/by-name/li/lincity-ng/package.nix
+++ b/pkgs/by-name/li/lincity-ng/package.nix
@@ -77,10 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "City building game";
     mainProgram = "lincity-ng";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      raskin
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ raskin ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/li/lincity/package.nix b/pkgs/by-name/li/lincity/package.nix
index 571a59053726..5b49bb1feb20 100644
--- a/pkgs/by-name/li/lincity/package.nix
+++ b/pkgs/by-name/li/lincity/package.nix
@@ -80,6 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "xlincity";
     license = lib.licenses.gpl2Plus;
     homepage = "https://sourceforge.net/projects/lincity";
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index b1d4711ff5f0..acc6dc154f3e 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -125,7 +125,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       pasqui23
       megheaiulian
-      iedame
     ];
     mainProgram = "ludusavi";
   };
diff --git a/pkgs/by-name/lu/lugaru/package.nix b/pkgs/by-name/lu/lugaru/package.nix
index 3481c6380883..e32937a32d13 100644
--- a/pkgs/by-name/lu/lugaru/package.nix
+++ b/pkgs/by-name/lu/lugaru/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     description = "Third person ninja rabbit fighting game";
     mainProgram = "lugaru";
     homepage = "https://osslugaru.gitlab.io";
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     platforms = platforms.linux;
     license = licenses.gpl2Plus;
   };
diff --git a/pkgs/by-name/me/megasync/package.nix b/pkgs/by-name/me/megasync/package.nix
index 6142a59e7c35..e3d6054f6554 100644
--- a/pkgs/by-name/me/megasync/package.nix
+++ b/pkgs/by-name/me/megasync/package.nix
@@ -152,7 +152,7 @@ stdenv.mkDerivation (finalAttrs: {
       "i686-linux"
       "x86_64-linux"
     ];
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     mainProgram = "megasync";
   };
 })
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 35b07f7afe98..0c07af51a6d3 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -274,7 +274,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       leleuvilela
       bricklou
       jonhermansen
-      iedame
     ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
diff --git a/pkgs/by-name/mo/mountain-duck/package.nix b/pkgs/by-name/mo/mountain-duck/package.nix
index b2c928db3105..e1a73025e404 100644
--- a/pkgs/by-name/mo/mountain-duck/package.nix
+++ b/pkgs/by-name/mo/mountain-duck/package.nix
@@ -30,10 +30,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     homepage = "https://mountainduck.io";
     license = licenses.unfree;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with maintainers; [
-      emilytrau
-      iedame
-    ];
+    maintainers = with maintainers; [ emilytrau ];
     platforms = platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/mt/mtpaint/package.nix b/pkgs/by-name/mt/mtpaint/package.nix
index 8bddf23e71db..8d42cd38b305 100644
--- a/pkgs/by-name/mt/mtpaint/package.nix
+++ b/pkgs/by-name/mt/mtpaint/package.nix
@@ -66,7 +66,7 @@ stdenv.mkDerivation {
     homepage = "https://mtpaint.sourceforge.net/";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     mainProgram = "mtpaint";
   };
 }
diff --git a/pkgs/by-name/mu/museum/package.nix b/pkgs/by-name/mu/museum/package.nix
index 2a6d2cb31a2b..360818d02c08 100644
--- a/pkgs/by-name/mu/museum/package.nix
+++ b/pkgs/by-name/mu/museum/package.nix
@@ -61,7 +61,6 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       pinpox
       oddlama
-      iedame
     ];
     mainProgram = "museum";
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/ne/nethack/package.nix b/pkgs/by-name/ne/nethack/package.nix
index db5b8c7b01c5..40e0e2e301d0 100644
--- a/pkgs/by-name/ne/nethack/package.nix
+++ b/pkgs/by-name/ne/nethack/package.nix
@@ -236,7 +236,7 @@ stdenvUsed.mkDerivation (finalAttrs: {
     homepage = "http://nethack.org/";
     license = lib.licenses.ngpl;
     platforms = if x11Mode then lib.platforms.linux else lib.platforms.unix;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     mainProgram = "nethack";
     broken = if qtMode then stdenv.hostPlatform.isDarwin else false;
   };
diff --git a/pkgs/by-name/nv/nvd/package.nix b/pkgs/by-name/nv/nvd/package.nix
index d42e74f36d33..2cc7afa9f97e 100644
--- a/pkgs/by-name/nv/nvd/package.nix
+++ b/pkgs/by-name/nv/nvd/package.nix
@@ -37,10 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://khumba.net/projects/nvd";
     license = lib.licenses.asl20;
     mainProgram = "nvd";
-    maintainers = with lib.maintainers; [
-      khumba
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ khumba ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/op/openlierox/package.nix b/pkgs/by-name/op/openlierox/package.nix
index c1436871f4b4..471d8986e18a 100644
--- a/pkgs/by-name/op/openlierox/package.nix
+++ b/pkgs/by-name/op/openlierox/package.nix
@@ -82,10 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "http://openlierox.net";
     license = lib.licenses.lgpl2Plus;
     mainProgram = "openlierox";
-    maintainers = with lib.maintainers; [
-      tomasajt
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ tomasajt ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/op/opensurge/package.nix b/pkgs/by-name/op/opensurge/package.nix
index 0088113e1d0c..9b3294882af6 100644
--- a/pkgs/by-name/op/opensurge/package.nix
+++ b/pkgs/by-name/op/opensurge/package.nix
@@ -64,6 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/alemart/opensurge/blob/v${finalAttrs.version}/CHANGES.md";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/pg/pgbackrest/package.nix b/pkgs/by-name/pg/pgbackrest/package.nix
index 4b5ebce7beb8..8fb4765760dc 100644
--- a/pkgs/by-name/pg/pgbackrest/package.nix
+++ b/pkgs/by-name/pg/pgbackrest/package.nix
@@ -58,9 +58,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/pgbackrest/pgbackrest/releases/tag/release%2F${finalAttrs.version}";
     license = lib.licenses.mit;
     mainProgram = "pgbackrest";
-    maintainers = with lib.maintainers; [
-      zaninime
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ zaninime ];
   };
 })
diff --git a/pkgs/by-name/po/podman-tui/package.nix b/pkgs/by-name/po/podman-tui/package.nix
index f793403ea8ba..42b5c2cb6d13 100644
--- a/pkgs/by-name/po/podman-tui/package.nix
+++ b/pkgs/by-name/po/podman-tui/package.nix
@@ -55,7 +55,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/containers/podman-tui";
     description = "Podman Terminal UI";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     mainProgram = "podman-tui";
   };
 })
diff --git a/pkgs/by-name/po/pomodoro-gtk/package.nix b/pkgs/by-name/po/pomodoro-gtk/package.nix
index 9f0686ff4e6b..e31da5221375 100644
--- a/pkgs/by-name/po/pomodoro-gtk/package.nix
+++ b/pkgs/by-name/po/pomodoro-gtk/package.nix
@@ -58,10 +58,7 @@ stdenv.mkDerivation {
     homepage = "https://gitlab.com/idevecore/pomodoro";
     license = lib.licenses.gpl3Plus;
     mainProgram = "pomodoro";
-    maintainers = with lib.maintainers; [
-      aleksana
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ aleksana ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/by-name/pr/pro-office-calculator/package.nix b/pkgs/by-name/pr/pro-office-calculator/package.nix
index d423abb0238b..05e5f044009a 100644
--- a/pkgs/by-name/pr/pro-office-calculator/package.nix
+++ b/pkgs/by-name/pr/pro-office-calculator/package.nix
@@ -32,10 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Completely normal office calculator";
     mainProgram = "procalc";
     homepage = "https://proofficecalculator.com/";
-    maintainers = with lib.maintainers; [
-      pmiddend
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ pmiddend ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl3Only;
   };
diff --git a/pkgs/by-name/ra/rare/package.nix b/pkgs/by-name/ra/rare/package.nix
index c4579d0b4047..17946ca8e507 100644
--- a/pkgs/by-name/ra/rare/package.nix
+++ b/pkgs/by-name/ra/rare/package.nix
@@ -56,7 +56,7 @@ python3Packages.buildPythonApplication rec {
   meta = {
     description = "GUI for Legendary, an Epic Games Launcher open source alternative";
     homepage = "https://github.com/RareDevs/Rare";
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.linux;
     mainProgram = "rare";
diff --git a/pkgs/by-name/ri/ringracers/package.nix b/pkgs/by-name/ri/ringracers/package.nix
index a5d6ea698c7e..9b42418ae36a 100644
--- a/pkgs/by-name/ri/ringracers/package.nix
+++ b/pkgs/by-name/ri/ringracers/package.nix
@@ -114,10 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://kartkrew.org";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      donovanglover
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ donovanglover ];
     mainProgram = "ringracers";
   };
 })
diff --git a/pkgs/by-name/ro/robodoc/package.nix b/pkgs/by-name/ro/robodoc/package.nix
index 69e6ddcc7deb..42d2b2d5aaa3 100644
--- a/pkgs/by-name/ro/robodoc/package.nix
+++ b/pkgs/by-name/ro/robodoc/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
       Java -- basically any program in which you can use remarks/comments.
     '';
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "robodoc";
   };
diff --git a/pkgs/by-name/ru/runescape/package.nix b/pkgs/by-name/ru/runescape/package.nix
index f097ee43ca31..f7231fd44cf4 100644
--- a/pkgs/by-name/ru/runescape/package.nix
+++ b/pkgs/by-name/ru/runescape/package.nix
@@ -99,10 +99,7 @@ let
       homepage = "https://www.runescape.com/";
       sourceProvenance = with sourceTypes; [ binaryNativeCode ];
       license = licenses.unfree;
-      maintainers = with maintainers; [
-        grburst
-        iedame
-      ];
+      maintainers = with maintainers; [ grburst ];
       platforms = [ "x86_64-linux" ];
     };
   };
@@ -152,10 +149,7 @@ buildFHSEnv {
     description = "RuneScape Game Client (NXT) - Launcher for RuneScape 3";
     homepage = "https://www.runescape.com/";
     license = licenses.unfree;
-    maintainers = with maintainers; [
-      grburst
-      iedame
-    ];
+    maintainers = with maintainers; [ grburst ];
     platforms = [ "x86_64-linux" ];
   };
 }
diff --git a/pkgs/by-name/sc/scanmem/package.nix b/pkgs/by-name/sc/scanmem/package.nix
index 361bf233dd5d..cdfa36491f18 100644
--- a/pkgs/by-name/sc/scanmem/package.nix
+++ b/pkgs/by-name/sc/scanmem/package.nix
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://github.com/scanmem/scanmem";
     description = "Memory scanner for finding and poking addresses in executing processes";
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
     license = lib.licenses.gpl3Plus;
   };
diff --git a/pkgs/by-name/sg/sgt-puzzles/package.nix b/pkgs/by-name/sg/sgt-puzzles/package.nix
index ea96bc0f7ec1..e4f2f026b5eb 100644
--- a/pkgs/by-name/sg/sgt-puzzles/package.nix
+++ b/pkgs/by-name/sg/sgt-puzzles/package.nix
@@ -94,7 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       raskin
       tomfitzhenry
-      iedame
     ];
     platforms = lib.platforms.linux;
     homepage = "https://www.chiark.greenend.org.uk/~sgtatham/puzzles/";
diff --git a/pkgs/by-name/si/simulide/package.nix b/pkgs/by-name/si/simulide/package.nix
index b7b1d4c4a059..3dfb24aafb63 100644
--- a/pkgs/by-name/si/simulide/package.nix
+++ b/pkgs/by-name/si/simulide/package.nix
@@ -172,7 +172,6 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       carloscraveiro
       tomasajt
-      iedame
     ];
     platforms = [
       "x86_64-linux"
diff --git a/pkgs/by-name/sl/sloth-app/package.nix b/pkgs/by-name/sl/sloth-app/package.nix
index b494bf0c8443..0d069c4d7fda 100644
--- a/pkgs/by-name/sl/sloth-app/package.nix
+++ b/pkgs/by-name/sl/sloth-app/package.nix
@@ -37,10 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://sveinbjorn.org/sloth";
     license = lib.licenses.bsd3;
     mainProgram = "Sloth";
-    maintainers = with lib.maintainers; [
-      emilytrau
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ emilytrau ];
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
diff --git a/pkgs/by-name/sp/spotify/darwin.nix b/pkgs/by-name/sp/spotify/darwin.nix
index eb755a90b8bc..4307b745a54f 100644
--- a/pkgs/by-name/sp/spotify/darwin.nix
+++ b/pkgs/by-name/sp/spotify/darwin.nix
@@ -48,7 +48,6 @@ stdenv.mkDerivation {
     maintainers = with lib.maintainers; [
       matteopacini
       Enzime
-      iedame
     ];
   };
 }
diff --git a/pkgs/by-name/st/stats/package.nix b/pkgs/by-name/st/stats/package.nix
index ebaa395e8381..1a9fb908e342 100644
--- a/pkgs/by-name/st/stats/package.nix
+++ b/pkgs/by-name/st/stats/package.nix
@@ -37,7 +37,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       FlameFlag
       emilytrau
-      iedame
     ];
     platforms = lib.platforms.darwin;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
diff --git a/pkgs/by-name/ty/typioca/package.nix b/pkgs/by-name/ty/typioca/package.nix
index 192109c75a9f..538929d68616 100644
--- a/pkgs/by-name/ty/typioca/package.nix
+++ b/pkgs/by-name/ty/typioca/package.nix
@@ -36,7 +36,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/bloznelis/typioca";
     changelog = "https://github.com/bloznelis/typioca/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     mainProgram = "typioca";
   };
 })
diff --git a/pkgs/by-name/un/unciv/package.nix b/pkgs/by-name/un/unciv/package.nix
index dee5c524f0fc..e29a96c41624 100644
--- a/pkgs/by-name/un/unciv/package.nix
+++ b/pkgs/by-name/un/unciv/package.nix
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
     description = "Open-source Android/Desktop remake of Civ V";
     mainProgram = "unciv";
     homepage = "https://github.com/yairm210/Unciv";
-    maintainers = with lib.maintainers; [ iedame ];
+    maintainers = [ ];
     sourceProvenance = with sourceTypes; [ binaryBytecode ];
     license = licenses.mpl20;
     platforms = platforms.all;
diff --git a/pkgs/by-name/vo/vorta/package.nix b/pkgs/by-name/vo/vorta/package.nix
index 1f21868cc963..ac1911cbe607 100644
--- a/pkgs/by-name/vo/vorta/package.nix
+++ b/pkgs/by-name/vo/vorta/package.nix
@@ -100,10 +100,7 @@ python3Packages.buildPythonApplication rec {
     description = "Desktop Backup Client for Borg";
     homepage = "https://vorta.borgbase.com/";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      ma27
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ ma27 ];
     platforms = lib.platforms.linux;
     mainProgram = "vorta";
   };
diff --git a/pkgs/by-name/we/wesnoth/package.nix b/pkgs/by-name/we/wesnoth/package.nix
index be34a6058bc8..b7a1b7be0254 100644
--- a/pkgs/by-name/we/wesnoth/package.nix
+++ b/pkgs/by-name/we/wesnoth/package.nix
@@ -158,10 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.wesnoth.org/";
     changelog = "https://github.com/wesnoth/wesnoth/blob/${finalAttrs.version}/changelog.md";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      niklaskorz
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ niklaskorz ];
     platforms = lib.platforms.unix;
     mainProgram = "wesnoth${suffix}";
   };
diff --git a/pkgs/by-name/xp/xpilot-ng/package.nix b/pkgs/by-name/xp/xpilot-ng/package.nix
index 4b7b17d5ed80..b5e54059c896 100644
--- a/pkgs/by-name/xp/xpilot-ng/package.nix
+++ b/pkgs/by-name/xp/xpilot-ng/package.nix
@@ -44,10 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Multiplayer X11 space combat game";
     homepage = "http://xpilot.sf.net/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      raskin
-      iedame
-    ];
+    maintainers = with lib.maintainers; [ raskin ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/development/python-modules/img2pdf/default.nix b/pkgs/development/python-modules/img2pdf/default.nix
index 09450c1e77db..29b055ba916a 100644
--- a/pkgs/development/python-modules/img2pdf/default.nix
+++ b/pkgs/development/python-modules/img2pdf/default.nix
@@ -103,7 +103,6 @@ buildPythonPackage rec {
     maintainers = with lib.maintainers; [
       veprbl
       dotlambda
-      iedame
     ];
   };
 }
