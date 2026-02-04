From: "arthsmn" <github.around930@passmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove maintainership of arthsmn
Date: Wed, 04 Feb 2026 02:24:03 +0000
Message-ID: <486800.patch.61a099247ea1@nixpkgs.nixlore.dev>
In-Reply-To: <486800@nixpkgs.nixlore.dev>
References: <486800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486800/commits/61a099247ea1198f96821b6b3b2a2bc74a2d657d
X-GitHub-Login: arthsmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix                      | 5 -----
 pkgs/by-name/ap/apt-mirror/package.nix               | 2 +-
 pkgs/by-name/az/azahar/package.nix                   | 5 +----
 pkgs/by-name/c3/c3-lsp/package.nix                   | 2 +-
 pkgs/by-name/cl/cliflux/package.nix                  | 2 +-
 pkgs/by-name/da/daikhan/package.nix                  | 2 +-
 pkgs/by-name/df/dfl-applications/package.nix         | 2 +-
 pkgs/by-name/df/dfl-ipc/package.nix                  | 2 +-
 pkgs/by-name/df/dfl-login1/package.nix               | 2 +-
 pkgs/by-name/df/dfl-utils/package.nix                | 2 +-
 pkgs/by-name/hy/hyprls/package.nix                   | 2 +-
 pkgs/by-name/io/ion/package.nix                      | 5 +----
 pkgs/by-name/kr/kryptor/package.nix                  | 5 +----
 pkgs/by-name/li/libfreehand/package.nix              | 2 +-
 pkgs/by-name/li/libmspub/package.nix                 | 2 +-
 pkgs/by-name/li/libpagemaker/package.nix             | 2 +-
 pkgs/by-name/li/libqxp/package.nix                   | 2 +-
 pkgs/by-name/me/meowpdf/package.nix                  | 5 +----
 pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix | 2 +-
 pkgs/by-name/ne/newsraft/package.nix                 | 5 +----
 pkgs/by-name/pi/picocrypt-cli/package.nix            | 5 +----
 pkgs/by-name/pi/picocrypt-ng/package.nix             | 2 +-
 pkgs/by-name/qt/qtgreet/package.nix                  | 2 +-
 pkgs/by-name/sc/scribus/package.nix                  | 2 +-
 pkgs/by-name/va/valuta/package.nix                   | 2 +-
 pkgs/by-name/xw/xwayland-run/package.nix             | 2 +-
 pkgs/development/python-modules/fortune/default.nix  | 2 +-
 pkgs/development/tools/flatpak-builder/default.nix   | 2 +-
 28 files changed, 27 insertions(+), 50 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 385f9323c3a0..f05ed074762f 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2267,11 +2267,6 @@
     name = "Artemis Tosini";
     keys = [ { fingerprint = "3D2B B230 F9FA F0C5 1832  46DD 4FDC 96F1 61E7 BA8A"; } ];
   };
-  arthsmn = {
-    name = "Arthur Cerqueira";
-    github = "arthsmn";
-    githubId = 150680976;
-  };
   arthur = {
     email = "me@arthur.li";
     github = "arthurl";
diff --git a/pkgs/by-name/ap/apt-mirror/package.nix b/pkgs/by-name/ap/apt-mirror/package.nix
index e3fa1124b098..3c4c6fc54c68 100644
--- a/pkgs/by-name/ap/apt-mirror/package.nix
+++ b/pkgs/by-name/ap/apt-mirror/package.nix
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/apt-mirror/apt-mirror";
     changelog = "https://github.com/apt-mirror/apt-mirror/blob/${finalAttrs.src.rev}/CHANGELOG";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     mainProgram = "apt-mirror";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 7dd39acc78fe..574a497612c1 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -158,10 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open-source 3DS emulator project based on Citra";
     homepage = "https://github.com/azahar-emu/azahar";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [
-      arthsmn
-      marcin-serwin
-    ];
+    maintainers = with lib.maintainers; [ marcin-serwin ];
     mainProgram = "azahar";
     platforms = with lib.platforms; linux ++ darwin;
   };
diff --git a/pkgs/by-name/c3/c3-lsp/package.nix b/pkgs/by-name/c3/c3-lsp/package.nix
index 9bd26fde545e..7b24f367d8be 100644
--- a/pkgs/by-name/c3/c3-lsp/package.nix
+++ b/pkgs/by-name/c3/c3-lsp/package.nix
@@ -28,7 +28,7 @@ buildGoModule rec {
     homepage = "https://github.com/pherrymason/c3-lsp";
     changelog = "https://github.com/pherrymason/c3-lsp/blob/${src.rev}/changelog.md";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     mainProgram = "c3-lsp";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/cl/cliflux/package.nix b/pkgs/by-name/cl/cliflux/package.nix
index 3b980124f75e..57fda0089240 100644
--- a/pkgs/by-name/cl/cliflux/package.nix
+++ b/pkgs/by-name/cl/cliflux/package.nix
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/spencerwi/cliflux";
     changelog = "https://github.com/spencerwi/cliflux/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     mainProgram = "cliflux";
   };
 })
diff --git a/pkgs/by-name/da/daikhan/package.nix b/pkgs/by-name/da/daikhan/package.nix
index ec7c62f5e3f8..9ce93bb6bac2 100644
--- a/pkgs/by-name/da/daikhan/package.nix
+++ b/pkgs/by-name/da/daikhan/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/daikhan/daikhan";
     changelog = "https://gitlab.com/daikhan/daikhan/-/blob/${finalAttrs.version}/NEWS";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     mainProgram = "daikhan";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/df/dfl-applications/package.nix b/pkgs/by-name/df/dfl-applications/package.nix
index b1926a99ab20..c2d27985c0f9 100644
--- a/pkgs/by-name/df/dfl-applications/package.nix
+++ b/pkgs/by-name/df/dfl-applications/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/desktop-frameworks/applications";
     changelog = "https://gitlab.com/desktop-frameworks/applications/-/blob/${finalAttrs.src.rev}/ChangeLog";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/df/dfl-ipc/package.nix b/pkgs/by-name/df/dfl-ipc/package.nix
index f11a0c72d508..81a6bf1c74d0 100644
--- a/pkgs/by-name/df/dfl-ipc/package.nix
+++ b/pkgs/by-name/df/dfl-ipc/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/desktop-frameworks/ipc";
     changelog = "https://gitlab.com/desktop-frameworks/ipc/-/blob/${finalAttrs.src.rev}/ChangeLog";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/df/dfl-login1/package.nix b/pkgs/by-name/df/dfl-login1/package.nix
index 59984c4d167b..528b6687d933 100644
--- a/pkgs/by-name/df/dfl-login1/package.nix
+++ b/pkgs/by-name/df/dfl-login1/package.nix
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/desktop-frameworks/login1";
     changelog = "https://gitlab.com/desktop-frameworks/login1/-/blob/${finalAttrs.src.rev}/ChangeLog";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/df/dfl-utils/package.nix b/pkgs/by-name/df/dfl-utils/package.nix
index f229cf90f84d..21e30a33e0ac 100644
--- a/pkgs/by-name/df/dfl-utils/package.nix
+++ b/pkgs/by-name/df/dfl-utils/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/desktop-frameworks/utils";
     changelog = "https://gitlab.com/desktop-frameworks/utils/-/blob/${finalAttrs.src.rev}/ChangeLog";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/hy/hyprls/package.nix b/pkgs/by-name/hy/hyprls/package.nix
index 7a63110eba19..857f227b2e69 100644
--- a/pkgs/by-name/hy/hyprls/package.nix
+++ b/pkgs/by-name/hy/hyprls/package.nix
@@ -29,7 +29,7 @@ buildGoModule rec {
     homepage = "https://gwen.works/hyprls";
     changelog = "https://github.com/hyprland-community/hyprls/releases/tag/v${version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     mainProgram = "hyprls";
   };
 }
diff --git a/pkgs/by-name/io/ion/package.nix b/pkgs/by-name/io/ion/package.nix
index 6d441aa3fe99..4c8cf1564374 100644
--- a/pkgs/by-name/io/ion/package.nix
+++ b/pkgs/by-name/io/ion/package.nix
@@ -31,10 +31,7 @@ rustPlatform.buildRustPackage {
     description = "Modern system shell with simple (and powerful) syntax";
     homepage = "https://gitlab.redox-os.org/redox-os/ion";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      dywedir
-      arthsmn
-    ];
+    maintainers = with lib.maintainers; [ dywedir ];
     mainProgram = "ion";
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/kr/kryptor/package.nix b/pkgs/by-name/kr/kryptor/package.nix
index bab6ed45f9ae..92bca9bed5ff 100644
--- a/pkgs/by-name/kr/kryptor/package.nix
+++ b/pkgs/by-name/kr/kryptor/package.nix
@@ -38,10 +38,7 @@ buildDotnetModule rec {
     homepage = "https://github.com/samuel-lucas6/Kryptor";
     license = lib.licenses.gpl3Only;
     mainProgram = "kryptor";
-    maintainers = with lib.maintainers; [
-      arthsmn
-      gepbird
-    ];
+    maintainers = with lib.maintainers; [ gepbird ];
     platforms = lib.platforms.all;
     # https://hydra.nixos.org/build/286325419
     # a libsodium.dylib file should be kept as per https://github.com/samuel-lucas6/Kryptor/releases/tag/v4.1.1
diff --git a/pkgs/by-name/li/libfreehand/package.nix b/pkgs/by-name/li/libfreehand/package.nix
index 3a7ae6f8565e..b926e22d18c4 100644
--- a/pkgs/by-name/li/libfreehand/package.nix
+++ b/pkgs/by-name/li/libfreehand/package.nix
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Adobe Freehand import library";
     homepage = "https://wiki.documentfoundation.org/DLP/Libraries/libfreehand";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/li/libmspub/package.nix b/pkgs/by-name/li/libmspub/package.nix
index 5b7f35bb7755..22f02740cd15 100644
--- a/pkgs/by-name/li/libmspub/package.nix
+++ b/pkgs/by-name/li/libmspub/package.nix
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Microsoft Publisher import library";
     homepage = "https://wiki.documentfoundation.org/DLP/Libraries/libmspub";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64;
   };
diff --git a/pkgs/by-name/li/libpagemaker/package.nix b/pkgs/by-name/li/libpagemaker/package.nix
index 4edb59e9d992..e3956f37868d 100644
--- a/pkgs/by-name/li/libpagemaker/package.nix
+++ b/pkgs/by-name/li/libpagemaker/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Adobe PageMaker import library";
     homepage = "https://wiki.documentfoundation.org/DLP/Libraries/libpagemaker";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/li/libqxp/package.nix b/pkgs/by-name/li/libqxp/package.nix
index 46a70cf55007..284ff72b3930 100644
--- a/pkgs/by-name/li/libqxp/package.nix
+++ b/pkgs/by-name/li/libqxp/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "QuarkXPress import library";
     homepage = "https://wiki.documentfoundation.org/DLP/Libraries/libqxp";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/me/meowpdf/package.nix b/pkgs/by-name/me/meowpdf/package.nix
index d77a06289c7b..67a53bdefb66 100644
--- a/pkgs/by-name/me/meowpdf/package.nix
+++ b/pkgs/by-name/me/meowpdf/package.nix
@@ -27,10 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "PDF viewer for the Kitty terminal with GUI-like usage and Vim-like keybindings written in Rust";
     homepage = "https://github.com/monoamine11231/meowpdf";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      arthsmn
-      cafkafk
-    ];
+    maintainers = with lib.maintainers; [ cafkafk ];
     mainProgram = "meowpdf";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix b/pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix
index 81357dcd98a6..0a4004ea4b1b 100644
--- a/pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix
+++ b/pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix
@@ -31,6 +31,6 @@ buildLua {
     homepage = "https://codeberg.org/jouni/mpv_sponsorblock_minimal";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/ne/newsraft/package.nix b/pkgs/by-name/ne/newsraft/package.nix
index 5107418dbdc2..4752f01b76e1 100644
--- a/pkgs/by-name/ne/newsraft/package.nix
+++ b/pkgs/by-name/ne/newsraft/package.nix
@@ -39,10 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://codeberg.org/newsraft/newsraft";
     changelog = "https://codeberg.org/newsraft/newsraft/releases/tag/newsraft-${finalAttrs.version}";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [
-      arthsmn
-      luftmensch-luftmensch
-    ];
+    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
     mainProgram = "newsraft";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/pi/picocrypt-cli/package.nix b/pkgs/by-name/pi/picocrypt-cli/package.nix
index 5c0a61a5e3f0..dbb879d9673d 100644
--- a/pkgs/by-name/pi/picocrypt-cli/package.nix
+++ b/pkgs/by-name/pi/picocrypt-cli/package.nix
@@ -29,10 +29,7 @@ buildGoModule (finalAttrs: {
     description = "Command-line interface for Picocrypt";
     homepage = "https://github.com/Picocrypt/CLI";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [
-      arthsmn
-      ryand56
-    ];
+    maintainers = with lib.maintainers; [ ryand56 ];
     mainProgram = "picocrypt";
   };
 })
diff --git a/pkgs/by-name/pi/picocrypt-ng/package.nix b/pkgs/by-name/pi/picocrypt-ng/package.nix
index b3515af297db..9b13c030daac 100644
--- a/pkgs/by-name/pi/picocrypt-ng/package.nix
+++ b/pkgs/by-name/pi/picocrypt-ng/package.nix
@@ -71,7 +71,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/Picocrypt-NG/Picocrypt-NG";
     changelog = "https://github.com/Picocrypt-NG/Picocrypt-NG/blob/${finalAttrs.version}/Changelog.md";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     mainProgram = "picocrypt-ng-gui";
   };
 })
diff --git a/pkgs/by-name/qt/qtgreet/package.nix b/pkgs/by-name/qt/qtgreet/package.nix
index 497777b37023..fd3200fa49f2 100644
--- a/pkgs/by-name/qt/qtgreet/package.nix
+++ b/pkgs/by-name/qt/qtgreet/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/marcusbritanicus/QtGreet";
     changelog = "https://gitlab.com/marcusbritanicus/QtGreet/-/blob/${finalAttrs.src.rev}/Changelog";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     mainProgram = "qtgreet";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/sc/scribus/package.nix b/pkgs/by-name/sc/scribus/package.nix
index b0c392d46904..ea6dbf56309e 100644
--- a/pkgs/by-name/sc/scribus/package.nix
+++ b/pkgs/by-name/sc/scribus/package.nix
@@ -104,7 +104,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     description = "Desktop Publishing (DTP) and Layout program";
     mainProgram = "scribus";
     homepage = "https://www.scribus.net";
diff --git a/pkgs/by-name/va/valuta/package.nix b/pkgs/by-name/va/valuta/package.nix
index cc84e79d163a..cedb1197beb2 100644
--- a/pkgs/by-name/va/valuta/package.nix
+++ b/pkgs/by-name/va/valuta/package.nix
@@ -65,7 +65,7 @@ python3Packages.buildPythonApplication rec {
     description = "Simple application for converting currencies, with support for various APIs";
     homepage = "https://github.com/ideveCore/Valuta";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     teams = [ lib.teams.gnome-circle ];
     mainProgram = "currencyconverter";
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/xw/xwayland-run/package.nix b/pkgs/by-name/xw/xwayland-run/package.nix
index 8bd914fe0ced..3c9a8acab484 100644
--- a/pkgs/by-name/xw/xwayland-run/package.nix
+++ b/pkgs/by-name/xw/xwayland-run/package.nix
@@ -76,7 +76,7 @@ python3.pkgs.buildPythonApplication rec {
     description = "Set of small utilities revolving around running Xwayland and various Wayland compositor headless";
     homepage = "https://gitlab.freedesktop.org/ofourdan/xwayland-run";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/development/python-modules/fortune/default.nix b/pkgs/development/python-modules/fortune/default.nix
index f0976920e138..b3cad80e85ac 100644
--- a/pkgs/development/python-modules/fortune/default.nix
+++ b/pkgs/development/python-modules/fortune/default.nix
@@ -26,6 +26,6 @@ buildPythonPackage {
     mainProgram = "fortune";
     homepage = "https://codeberg.org/jamesansley/fortune";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/tools/flatpak-builder/default.nix b/pkgs/development/tools/flatpak-builder/default.nix
index a8c179d5142c..6699ce4d33d6 100644
--- a/pkgs/development/tools/flatpak-builder/default.nix
+++ b/pkgs/development/tools/flatpak-builder/default.nix
@@ -154,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "flatpak-builder";
     homepage = "https://github.com/flatpak/flatpak-builder";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ arthsmn ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
