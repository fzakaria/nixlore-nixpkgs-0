From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] treewide: rename all references to xorg.libxcb to libxcb
Date: Sat, 10 Jan 2026 21:51:13 +0000
Message-ID: <478832.patch.02cb9a188428@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/02cb9a1884289bef5fbba6d2243c31b5d65d534d
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix     | 3 ++-
 pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix     | 3 ++-
 pkgs/applications/editors/vscode/generic.nix                 | 3 ++-
 pkgs/applications/emulators/libretro/cores/dolphin.nix       | 3 ++-
 pkgs/applications/networking/dropbox/default.nix             | 2 +-
 .../networking/remote/citrix-workspace/generic.nix           | 3 ++-
 pkgs/applications/science/math/wolfram-engine/default.nix    | 3 ++-
 pkgs/applications/video/streamlink-twitch-gui/bin.nix        | 3 ++-
 pkgs/applications/video/vdr/softhddevice/default.nix         | 3 ++-
 pkgs/applications/window-managers/awesome/default.nix        | 3 ++-
 pkgs/build-support/appimage/default.nix                      | 2 +-
 pkgs/by-name/aj/aja-desktop-software/package.nix             | 2 +-
 pkgs/by-name/al/alacritty/package.nix                        | 3 ++-
 pkgs/by-name/an/angle/package.nix                            | 3 ++-
 pkgs/by-name/an/anvil-editor/package.nix                     | 3 ++-
 pkgs/by-name/an/anydesk/package.nix                          | 3 ++-
 pkgs/by-name/av/avocode/package.nix                          | 3 ++-
 pkgs/by-name/az/azahar/package.nix                           | 3 ++-
 pkgs/by-name/az/azuredatastudio/package.nix                  | 3 ++-
 pkgs/by-name/be/beekeeper-studio/package.nix                 | 3 ++-
 pkgs/by-name/be/bemenu/package.nix                           | 3 ++-
 pkgs/by-name/bi/bitwig-studio3/package.nix                   | 3 ++-
 pkgs/by-name/bo/boilr/package.nix                            | 3 ++-
 pkgs/by-name/bo/bolt-launcher/package.nix                    | 3 ++-
 pkgs/by-name/bo/bottles/package.nix                          | 2 +-
 pkgs/by-name/br/brave/make-brave.nix                         | 4 ++--
 pkgs/by-name/bu/burpsuite/package.nix                        | 2 +-
 pkgs/by-name/ca/cargo-ui/package.nix                         | 3 ++-
 pkgs/by-name/ce/cef-binary/package.nix                       | 3 ++-
 pkgs/by-name/ce/celestegame/package.nix                      | 2 +-
 pkgs/by-name/ci/ciscoPacketTracer8/package.nix               | 3 ++-
 pkgs/by-name/da/davinci-resolve/package.nix                  | 3 ++-
 pkgs/by-name/de/deezer-enhanced/package.nix                  | 5 +++--
 pkgs/by-name/dr/dreamchess/package.nix                       | 3 ++-
 pkgs/by-name/e-/e-search/package.nix                         | 3 ++-
 pkgs/by-name/el/electron-fiddle/package.nix                  | 2 +-
 pkgs/by-name/en/enpass/package.nix                           | 3 ++-
 pkgs/by-name/en/envision/package.nix                         | 2 +-
 pkgs/by-name/ev/everspace/package.nix                        | 3 ++-
 pkgs/by-name/ex/exodus/package.nix                           | 3 ++-
 pkgs/by-name/fe/fex/package.nix                              | 3 ++-
 pkgs/by-name/ga/gamescope/package.nix                        | 3 ++-
 pkgs/by-name/gd/gdlauncher-carbon/package.nix                | 3 ++-
 pkgs/by-name/go/gobble/package.nix                           | 4 ++--
 pkgs/by-name/go/goose-cli/package.nix                        | 4 ++--
 pkgs/by-name/gr/graphite/package.nix                         | 3 ++-
 pkgs/by-name/gr/grayjay/package.nix                          | 3 ++-
 pkgs/by-name/ha/halloy/package.nix                           | 3 ++-
 pkgs/by-name/he/hey-mail/package.nix                         | 3 ++-
 pkgs/by-name/ho/houdini/package.nix                          | 4 ++--
 pkgs/by-name/hy/hyprland/package.nix                         | 3 ++-
 pkgs/by-name/id/ida-free/package.nix                         | 3 ++-
 pkgs/by-name/im/imv/package.nix                              | 3 ++-
 pkgs/by-name/in/inlyne/package.nix                           | 3 ++-
 pkgs/by-name/ki/kime/package.nix                             | 4 ++--
 pkgs/by-name/ki/kingstvis/package.nix                        | 3 ++-
 pkgs/by-name/la/lapce/package.nix                            | 3 ++-
 pkgs/by-name/le/legends-of-equestria/package.nix             | 3 ++-
 pkgs/by-name/li/libcosmicAppHook/package.nix                 | 3 ++-
 pkgs/by-name/li/lightburn/package.nix                        | 3 ++-
 pkgs/by-name/lu/lutris/package.nix                           | 2 +-
 pkgs/by-name/ma/mathematica/generic.nix                      | 3 ++-
 pkgs/by-name/mo/moonlight-embedded/package.nix               | 3 ++-
 pkgs/by-name/mu/mullvad-vpn/package.nix                      | 3 ++-
 pkgs/by-name/mu/multiviewer-for-f1/package.nix               | 3 ++-
 pkgs/by-name/no/nordpass/package.nix                         | 3 ++-
 pkgs/by-name/nz/nzportable/fteqw.nix                         | 3 ++-
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix        | 3 ++-
 pkgs/by-name/pe/pencil/package.nix                           | 3 ++-
 pkgs/by-name/pl/plasticity/package.nix                       | 3 ++-
 pkgs/by-name/po/postman/linux.nix                            | 3 ++-
 pkgs/by-name/pu/publii/package.nix                           | 3 ++-
 pkgs/by-name/pu/pulsar/package.nix                           | 3 ++-
 pkgs/by-name/qq/qqmusic/package.nix                          | 3 ++-
 pkgs/by-name/qu/quickshell/package.nix                       | 4 ++--
 pkgs/by-name/ra/rapidraw/package.nix                         | 3 ++-
 pkgs/by-name/re/react-native-debugger/package.nix            | 3 ++-
 pkgs/by-name/ri/ripasso-cursive/package.nix                  | 4 ++--
 pkgs/by-name/ro/robo3t/package.nix                           | 3 ++-
 pkgs/by-name/ru/rusty-psn/package.nix                        | 5 +++--
 pkgs/by-name/sa/safecloset/package.nix                       | 4 ++--
 pkgs/by-name/sa/saleae-logic-2/package.nix                   | 2 +-
 pkgs/by-name/sc/screen-pipe/package.nix                      | 4 ++--
 pkgs/by-name/se/seamly2d/package.nix                         | 3 ++-
 pkgs/by-name/se/servo/package.nix                            | 3 ++-
 pkgs/by-name/sf/sfizz-ui/package.nix                         | 3 ++-
 pkgs/by-name/sf/sfizz/package.nix                            | 3 ++-
 pkgs/by-name/si/sidequest/package.nix                        | 3 ++-
 pkgs/by-name/si/signal-desktop-bin/generic.nix               | 3 ++-
 pkgs/by-name/sl/slint-lsp/package.nix                        | 5 +++--
 pkgs/by-name/so/sommelier/package.nix                        | 4 ++--
 pkgs/by-name/sp/spotify/linux.nix                            | 3 ++-
 pkgs/by-name/st/staruml/package.nix                          | 3 ++-
 pkgs/by-name/st/stm32cubemx/package.nix                      | 2 +-
 pkgs/by-name/sy/systeroid/package.nix                        | 4 ++--
 pkgs/by-name/ta/tableplus/linux.nix                          | 3 ++-
 pkgs/by-name/ta/tacentview/package.nix                       | 3 ++-
 pkgs/by-name/to/touchegg/package.nix                         | 3 ++-
 pkgs/by-name/tr/tradingview/package.nix                      | 3 ++-
 pkgs/by-name/tr/transito/package.nix                         | 3 ++-
 pkgs/by-name/ty/typora/package.nix                           | 2 +-
 pkgs/by-name/un/unityhub/package.nix                         | 2 +-
 pkgs/by-name/vi/viber/package.nix                            | 3 ++-
 pkgs/by-name/wa/warp-terminal/package.nix                    | 3 ++-
 pkgs/by-name/wa/waywall/package.nix                          | 4 ++--
 pkgs/by-name/we/wechat-uos/package.nix                       | 3 ++-
 pkgs/by-name/wi/winbox4/build-from-zip.nix                   | 3 ++-
 pkgs/by-name/wi/windterm/package.nix                         | 3 ++-
 pkgs/by-name/x1/x11spice/package.nix                         | 3 ++-
 pkgs/by-name/xi/xidlehook/package.nix                        | 3 ++-
 pkgs/by-name/xm/xmind/package.nix                            | 3 ++-
 pkgs/by-name/yo/youtube-tui/package.nix                      | 4 ++--
 pkgs/by-name/ze/zed-editor/package.nix                       | 4 ++--
 pkgs/by-name/zo/zoom-us/package.nix                          | 2 +-
 pkgs/by-name/zo/zotero-beta/package.nix                      | 3 ++-
 pkgs/by-name/zo/zotero/linux.nix                             | 3 ++-
 pkgs/data/themes/adwaita-qt/default.nix                      | 4 ++--
 pkgs/desktops/enlightenment/efl/default.nix                  | 3 ++-
 pkgs/desktops/lumina/lumina/default.nix                      | 3 ++-
 pkgs/development/compilers/flutter/engine/package.nix        | 3 ++-
 pkgs/development/libraries/gstreamer/vaapi/default.nix       | 3 ++-
 pkgs/development/libraries/intel-oneapi/base.nix             | 5 +++--
 pkgs/development/libraries/mesa/darwin.nix                   | 3 ++-
 pkgs/development/libraries/mesa/default.nix                  | 3 ++-
 pkgs/development/libraries/pipewire/default.nix              | 3 ++-
 pkgs/development/mobile/androidenv/emulator.nix              | 2 +-
 pkgs/development/python-modules/xcffib/default.nix           | 3 ++-
 pkgs/development/tools/electron/binary/generic.nix           | 3 ++-
 pkgs/development/tools/electron/chromedriver/generic.nix     | 4 ++--
 pkgs/development/web/playwright/chromium.nix                 | 3 ++-
 pkgs/os-specific/linux/lenovo-legion/app.nix                 | 4 ++--
 pkgs/os-specific/linux/nvidia-x11/generic.nix                | 2 +-
 pkgs/tools/audio/yabridge/default.nix                        | 2 +-
 pkgs/tools/security/keybase/gui.nix                          | 3 ++-
 pkgs/top-level/perl-packages.nix                             | 2 +-
 135 files changed, 256 insertions(+), 156 deletions(-)

diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
index c52ce1413e54..621f9c423008 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio4.nix
@@ -20,6 +20,7 @@
   wrapGAppsHook3,
   xdg-utils,
   xorg,
+  libxcb,
   zlib,
 }:
 
@@ -52,7 +53,7 @@ stdenv.mkDerivation rec {
     libjack2
     # libjpeg8 is required for converting jpeg's to colour palettes
     libjpeg
-    xorg.libxcb
+    libxcb
     xorg.libXcursor
     xorg.libX11
     xorg.libXtst
diff --git a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
index 1e510beaa20a..8989cd466643 100644
--- a/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
+++ b/pkgs/applications/audio/bitwig-studio/bitwig-studio5.nix
@@ -27,6 +27,7 @@
   xcb-imdkit,
   xdg-utils,
   xorg,
+  libxcb,
   zlib,
 }:
 
@@ -64,7 +65,7 @@ stdenv.mkDerivation rec {
     # libjpeg8 is required for converting jpeg's to colour palettes
     libjpeg
     libnghttp2
-    xorg.libxcb
+    libxcb
     xorg.libXcursor
     xorg.libX11
     xorg.libXtst
diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 1c22a86b7dac..2c74e7ef3b09 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -17,6 +17,7 @@
   nss,
   nspr,
   xorg,
+  libxcb,
   systemdLibs,
   fontconfig,
   libdbusmenu,
@@ -115,7 +116,7 @@ stdenv.mkDerivation (
             xorg.libX11
             xorg.libXcomposite
             xorg.libXdamage
-            xorg.libxcb
+            libxcb
             xorg.libXext
             xorg.libXfixes
             xorg.libXrandr
diff --git a/pkgs/applications/emulators/libretro/cores/dolphin.nix b/pkgs/applications/emulators/libretro/cores/dolphin.nix
index ac529309bad7..0d860ba5b1ae 100644
--- a/pkgs/applications/emulators/libretro/cores/dolphin.nix
+++ b/pkgs/applications/emulators/libretro/cores/dolphin.nix
@@ -14,6 +14,7 @@
   sfml,
   udev,
   xorg,
+  libxcb,
 }:
 mkLibretroCore {
   core = "dolphin";
@@ -48,7 +49,7 @@ mkLibretroCore {
     xorg.libXrandr
     xorg.libXxf86vm
     xorg.libpthreadstubs
-    xorg.libxcb
+    libxcb
     xorg.xcbutil
   ];
 
diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 56988179d066..63ba5c2d66a9 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -67,7 +67,7 @@ buildFHSEnv {
       xorg.libXmu
       xorg.libXxf86vm
       libGL
-      xorg.libxcb
+      libxcb
       xorg.xkeyboardconfig
       curl
       dbus
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 2dc0171aa9c5..7c87d037f735 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -66,6 +66,7 @@
   which,
   woff2,
   xorg,
+  libxcb,
   zlib,
 
   homepage,
@@ -221,7 +222,7 @@ stdenv.mkDerivation rec {
     xorg.libXmu
     xorg.libXrender
     xorg.libXtst
-    xorg.libxcb
+    libxcb
     xorg.xdpyinfo
     xorg.xprop
   ];
diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
index 1272c1af05e1..7eeb6a6e8871 100644
--- a/pkgs/applications/science/math/wolfram-engine/default.nix
+++ b/pkgs/applications/science/math/wolfram-engine/default.nix
@@ -17,6 +17,7 @@
   unixODBC,
   xkeyboard_config,
   xorg,
+  libxcb,
   zlib,
   libxml2,
   libuuid,
@@ -69,7 +70,7 @@ stdenv.mkDerivation rec {
     xorg.libXi
     xorg.libXmu
     xorg.libXrender
-    xorg.libxcb
+    libxcb
     xorg.libXcursor
     xorg.libXfixes
     xorg.libXrandr
diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
index 74c7f2fcf5f8..922485c5c05f 100644
--- a/pkgs/applications/video/streamlink-twitch-gui/bin.nix
+++ b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
@@ -25,6 +25,7 @@
   nss,
   nspr,
   xorg,
+  libxcb,
   streamlink,
 }:
 let
@@ -73,7 +74,7 @@ stdenv.mkDerivation rec {
     nspr
     libuuid
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXcomposite
     xorg.libXcursor
     xorg.libXdamage
diff --git a/pkgs/applications/video/vdr/softhddevice/default.nix b/pkgs/applications/video/vdr/softhddevice/default.nix
index 61453be5e0be..5fc63879a51f 100644
--- a/pkgs/applications/video/vdr/softhddevice/default.nix
+++ b/pkgs/applications/video/vdr/softhddevice/default.nix
@@ -10,6 +10,7 @@
   libva,
   libvdpau,
   xorg,
+  libxcb,
   libGL,
   libGLU,
 }:
@@ -31,7 +32,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     libva
     libvdpau
-    xorg.libxcb
+    libxcb
     xorg.libX11
     libGL
     libGLU
diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index d050baa5cbd8..2a6f39b63b03 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -11,6 +11,7 @@
   pkg-config,
   gdk-pixbuf,
   xorg,
+  libxcb,
   libstartup_notification,
   libxdg_basedir,
   libpthreadstubs,
@@ -124,7 +125,7 @@ stdenv.mkDerivation rec {
     xcb-util-cursor
     xorg.libXau
     xorg.libXdmcp
-    xorg.libxcb
+    libxcb
     xorg.libxshmfence
     xorg.xcbutil
     xorg.xcbutilimage
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 73fb7d788f53..5e97b06038e5 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -189,7 +189,7 @@ rec {
 
         xorg.libXt
         xorg.libXmu
-        xorg.libxcb
+        libxcb
         xorg.xcbutil
         xorg.xcbutilwm
         xorg.xcbutilimage
diff --git a/pkgs/by-name/aj/aja-desktop-software/package.nix b/pkgs/by-name/aj/aja-desktop-software/package.nix
index f69404bfe5c3..ed2874efd7fa 100644
--- a/pkgs/by-name/aj/aja-desktop-software/package.nix
+++ b/pkgs/by-name/aj/aja-desktop-software/package.nix
@@ -79,7 +79,7 @@ buildFHSEnv {
       glib
       fontconfig
       freetype
-      xorg.libxcb
+      libxcb
       xorg.libX11
       xorg.xcbutilwm
       xorg.xcbutilimage
diff --git a/pkgs/by-name/al/alacritty/package.nix b/pkgs/by-name/al/alacritty/package.nix
index c2fc017a3740..57281c28087e 100644
--- a/pkgs/by-name/al/alacritty/package.nix
+++ b/pkgs/by-name/al/alacritty/package.nix
@@ -18,6 +18,7 @@
   freetype,
   libGL,
   xorg,
+  libxcb,
   libxkbcommon,
   wayland,
   xdg-utils,
@@ -38,7 +39,7 @@ let
     xorg.libXcursor
     xorg.libXi
     xorg.libXxf86vm
-    xorg.libxcb
+    libxcb
     libxkbcommon
     wayland
   ];
diff --git a/pkgs/by-name/an/angle/package.nix b/pkgs/by-name/an/angle/package.nix
index 93a02c006fd7..d707f1ee4618 100644
--- a/pkgs/by-name/an/angle/package.nix
+++ b/pkgs/by-name/an/angle/package.nix
@@ -10,6 +10,7 @@
   symlinkJoin,
   lib,
   xorg,
+  libxcb,
   wayland,
   pciutils,
   libGL,
@@ -71,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs =
     lib.optionals stdenv.isLinux [
       glib
-      xorg.libxcb.dev
+      libxcb.dev
       xorg.libX11.dev
       xorg.libXext.dev
       xorg.libXi
diff --git a/pkgs/by-name/an/anvil-editor/package.nix b/pkgs/by-name/an/anvil-editor/package.nix
index 1e63152d690f..a4a3dacadac4 100644
--- a/pkgs/by-name/an/anvil-editor/package.nix
+++ b/pkgs/by-name/an/anvil-editor/package.nix
@@ -12,6 +12,7 @@
   vulkan-headers,
   libGL,
   xorg,
+  libxcb,
 }:
 
 buildGoModule (finalAttrs: {
@@ -58,7 +59,7 @@ buildGoModule (finalAttrs: {
     vulkan-headers
     libGL
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXcursor
     xorg.libXfixes
   ];
diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index f768306a6d94..c7d88f405e2c 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -18,6 +18,7 @@
   libGL,
   pango,
   xorg,
+  libxcb,
   minizip,
   lsb-release,
   freetype,
@@ -63,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     polkit
     polkit_gnome
     pulseaudio
-    xorg.libxcb
+    libxcb
     xorg.libxkbfile
     xorg.libX11
     xorg.libXdamage
diff --git a/pkgs/by-name/av/avocode/package.nix b/pkgs/by-name/av/avocode/package.nix
index 446e679ddf47..bca2adfcc5a4 100644
--- a/pkgs/by-name/av/avocode/package.nix
+++ b/pkgs/by-name/av/avocode/package.nix
@@ -22,6 +22,7 @@
   udev,
   adwaita-icon-theme,
   xorg,
+  libxcb,
   mozjpeg,
   makeWrapper,
   wrapGAppsHook3,
@@ -61,7 +62,7 @@ stdenv.mkDerivation rec {
     expat
     udev
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libxshmfence
     libxkbcommon
     xorg.libXi
diff --git a/pkgs/by-name/az/azahar/package.nix b/pkgs/by-name/az/azahar/package.nix
index 3d3931516ea1..bab578292e7b 100644
--- a/pkgs/by-name/az/azahar/package.nix
+++ b/pkgs/by-name/az/azahar/package.nix
@@ -32,6 +32,7 @@
   vulkan-headers,
   xbyak,
   xorg,
+  libxcb,
   enableQtTranslations ? true,
   qt6,
   enableCubeb ? true,
@@ -122,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
     pipewire
     qt6.qtwayland
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXext
   ]
   ++ optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/by-name/az/azuredatastudio/package.nix b/pkgs/by-name/az/azuredatastudio/package.nix
index 6b117f205b5c..49fcb5a64b03 100644
--- a/pkgs/by-name/az/azuredatastudio/package.nix
+++ b/pkgs/by-name/az/azuredatastudio/package.nix
@@ -30,6 +30,7 @@
   systemd,
   wrapGAppsHook3,
   xorg,
+  libxcb,
   zlib,
 }:
 
@@ -165,7 +166,7 @@ stdenv.mkDerivation rec {
       nspr
       libdrm
       xorg.libX11
-      xorg.libxcb
+      libxcb
       xorg.libXcomposite
       xorg.libXdamage
       xorg.libXext
diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index 89e129e59f3b..80a4c6c0a124 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -21,6 +21,7 @@
   nss,
   nspr,
   xorg,
+  libxcb,
   alsa-lib,
   expat,
   libxkbcommon,
@@ -71,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXext
     xorg.libXfixes
     xorg.libXrandr
-    xorg.libxcb
+    libxcb
     libxkbcommon
     glibc
     gcc
diff --git a/pkgs/by-name/be/bemenu/package.nix b/pkgs/by-name/be/bemenu/package.nix
index da29bc3e1ae8..cf1b40a4ac8e 100644
--- a/pkgs/by-name/be/bemenu/package.nix
+++ b/pkgs/by-name/be/bemenu/package.nix
@@ -18,6 +18,7 @@
   wayland-scanner,
   x11Support ? stdenv.hostPlatform.isLinux,
   xorg,
+  libxcb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -61,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXft
     xorg.libXdmcp
     xorg.libpthreadstubs
-    xorg.libxcb
+    libxcb
   ];
 
   makeFlags = [ "PREFIX=$(out)" ];
diff --git a/pkgs/by-name/bi/bitwig-studio3/package.nix b/pkgs/by-name/bi/bitwig-studio3/package.nix
index c503ea929044..172c4fdf0210 100644
--- a/pkgs/by-name/bi/bitwig-studio3/package.nix
+++ b/pkgs/by-name/bi/bitwig-studio3/package.nix
@@ -10,6 +10,7 @@
   gtk3,
   lib,
   xorg,
+  libxcb,
   libglvnd,
   libjack2,
   ffmpeg,
@@ -46,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     gdk-pixbuf
     glib
     gtk3
-    xorg.libxcb
+    libxcb
     xorg.xcbutil
     xorg.xcbutilwm
     zlib
diff --git a/pkgs/by-name/bo/boilr/package.nix b/pkgs/by-name/bo/boilr/package.nix
index e7f7b13656dc..39c0a5803acd 100644
--- a/pkgs/by-name/bo/boilr/package.nix
+++ b/pkgs/by-name/bo/boilr/package.nix
@@ -6,6 +6,7 @@
   clangStdenv,
   gtk3,
   xorg,
+  libxcb,
   perl,
   pkg-config,
   openssl,
@@ -30,7 +31,7 @@ let
     xorg.libXrandr
     xorg.libXi
     xorg.libX11
-    xorg.libxcb
+    libxcb
   ];
 in
 rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
diff --git a/pkgs/by-name/bo/bolt-launcher/package.nix b/pkgs/by-name/bo/bolt-launcher/package.nix
index 04678bd953db..a8adc6654169 100644
--- a/pkgs/by-name/bo/bolt-launcher/package.nix
+++ b/pkgs/by-name/bo/bolt-launcher/package.nix
@@ -10,6 +10,7 @@
   cef-binary,
   luajit,
   xorg,
+  libxcb,
   libgbm,
   glib,
   jdk17,
@@ -59,7 +60,7 @@ let
     buildInputs = [
       libgbm
       xorg.libX11
-      xorg.libxcb
+      libxcb
       libarchive
       libz
       cef
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index ccfdeda70080..b993994a157f 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -32,7 +32,7 @@ let
             xorg.libSM
             xorg.libX11
             xorg.libXaw
-            xorg.libxcb
+            libxcb
             xorg.libXcomposite
             xorg.libXcursor
             xorg.libXdmcp
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 85ff58f20b58..3d61baca34d6 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -47,7 +47,7 @@
   wayland,
   xdg-utils,
   coreutils,
-  xorg,
+  libxcb,
   zlib,
 
   # Darwin dependencies
@@ -132,7 +132,7 @@ let
     pipewire
     udev
     wayland
-    xorg.libxcb
+    libxcb
     zlib
     snappy
     libkrb5
diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index b3c1cb7f7210..13bed02bd92a 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -77,7 +77,7 @@ buildFHSEnv {
       nss
       pango
       xorg.libX11
-      xorg.libxcb
+      libxcb
       xorg.libXcomposite
       xorg.libXdamage
       xorg.libXext
diff --git a/pkgs/by-name/ca/cargo-ui/package.nix b/pkgs/by-name/ca/cargo-ui/package.nix
index 8ec65814ae99..4f439b2329ce 100644
--- a/pkgs/by-name/ca/cargo-ui/package.nix
+++ b/pkgs/by-name/ca/cargo-ui/package.nix
@@ -10,6 +10,7 @@
   fontconfig,
   libGL,
   xorg,
+  libxcb,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -39,7 +40,7 @@ rustPlatform.buildRustPackage rec {
     xorg.libXcursor
     xorg.libXi
     xorg.libXrandr
-    xorg.libxcb
+    libxcb
   ];
 
   postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index 167881be91a9..b0536d248d55 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -22,6 +22,7 @@
   udev,
   systemdLibs,
   xorg,
+  libxcb,
   version ? "142.0.10",
   gitRevision ? "29548e2",
   chromiumVersion ? "142.0.7444.135",
@@ -55,7 +56,7 @@ let
     libGL
     udev
     systemdLibs
-    xorg.libxcb
+    libxcb
     xorg.libX11
     xorg.libXcomposite
     xorg.libXdamage
diff --git a/pkgs/by-name/ce/celestegame/package.nix b/pkgs/by-name/ce/celestegame/package.nix
index 9f0f38087dea..e5f51c3bff95 100644
--- a/pkgs/by-name/ce/celestegame/package.nix
+++ b/pkgs/by-name/ce/celestegame/package.nix
@@ -137,7 +137,7 @@ buildFHSEnv {
       xorg.libXdamage
       xorg.libXfixes
       xorg.libXext
-      xorg.libxcb
+      libxcb
       xorg.libXcursor
       xorg.libXinerama
       xorg.libXi
diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
index f5f65382a762..0ff41d49737b 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
@@ -21,6 +21,7 @@
   nss,
   wayland,
   xorg,
+  libxcb,
   buildFHSEnv,
   copyDesktopItems,
   makeDesktopItem,
@@ -90,7 +91,7 @@ let
       xorg.libXrandr
       xorg.libXrender
       xorg.libXtst
-      xorg.libxcb
+      libxcb
       xorg.xcbutilimage
       xorg.xcbutilkeysyms
       xorg.xcbutilrenderutil
diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index ec22c2d055c7..d6d6f4ceeb5a 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -10,6 +10,7 @@
   dbus,
   libGLU,
   xorg,
+  libxcb,
   buildFHSEnv,
   bash,
   writeText,
@@ -236,7 +237,7 @@ buildFHSEnv {
       xorg.libXt
       xorg.libXtst
       xorg.libXxf86vm
-      xorg.libxcb
+      libxcb
       xorg.xcbutil
       xorg.xcbutilimage
       xorg.xcbutilkeysyms
diff --git a/pkgs/by-name/de/deezer-enhanced/package.nix b/pkgs/by-name/de/deezer-enhanced/package.nix
index bbc0468530f3..a88d5c153f93 100644
--- a/pkgs/by-name/de/deezer-enhanced/package.nix
+++ b/pkgs/by-name/de/deezer-enhanced/package.nix
@@ -10,6 +10,7 @@
 
   ### Libs
   xorg,
+  libxcb,
   libxkbcommon,
   glib,
   nss,
@@ -53,7 +54,7 @@ stdenvNoCC.mkDerivation rec {
     xorg.libXext
     xorg.libXfixes
     xorg.libXrandr
-    xorg.libxcb
+    libxcb
 
     ### Systemd libs
     systemdLibs
@@ -96,7 +97,7 @@ stdenvNoCC.mkDerivation rec {
           xorg.libXext
           xorg.libXfixes
           xorg.libXrandr
-          xorg.libxcb
+          libxcb
 
           ### Systemd libs
           systemdLibs
diff --git a/pkgs/by-name/dr/dreamchess/package.nix b/pkgs/by-name/dr/dreamchess/package.nix
index d53a874d8d91..fe0390f290c0 100644
--- a/pkgs/by-name/dr/dreamchess/package.nix
+++ b/pkgs/by-name/dr/dreamchess/package.nix
@@ -18,6 +18,7 @@
   libGL,
   libGLU,
   xorg,
+  libxcb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -46,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXext
     libGL
     libGLU
-    xorg.libxcb
+    libxcb
     xorg.libX11
   ];
   nativeBuildInputs = [
diff --git a/pkgs/by-name/e-/e-search/package.nix b/pkgs/by-name/e-/e-search/package.nix
index 6d7b1fa47a6a..5d9a368eecbc 100644
--- a/pkgs/by-name/e-/e-search/package.nix
+++ b/pkgs/by-name/e-/e-search/package.nix
@@ -27,6 +27,7 @@
   pango,
   pangomm,
   xorg,
+  libxcb,
   zlib,
   nix-update-script,
   commandLineArgs ? "",
@@ -112,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXrandr
     xorg.libXt
     xorg.libXtst
-    xorg.libxcb
+    libxcb
     zlib
   ];
 
diff --git a/pkgs/by-name/el/electron-fiddle/package.nix b/pkgs/by-name/el/electron-fiddle/package.nix
index 85d7c0689272..863c655e9e2b 100644
--- a/pkgs/by-name/el/electron-fiddle/package.nix
+++ b/pkgs/by-name/el/electron-fiddle/package.nix
@@ -135,7 +135,7 @@ buildFHSEnv {
       xorg.libXext
       xorg.libXfixes
       xorg.libXrandr
-      xorg.libxcb
+      libxcb
 
       # for running Electron before 18.3.5/19.0.5/20.0.0 inside
       gdk-pixbuf
diff --git a/pkgs/by-name/en/enpass/package.nix b/pkgs/by-name/en/enpass/package.nix
index ef25ad4b3802..da14a62ea40a 100644
--- a/pkgs/by-name/en/enpass/package.nix
+++ b/pkgs/by-name/en/enpass/package.nix
@@ -3,6 +3,7 @@
   fetchurl,
   dpkg,
   xorg,
+  libxcb,
   glib,
   libGLU,
   libGL,
@@ -56,7 +57,7 @@ let
     xorg.libICE
     xorg.libXrender
     xorg.libXScrnSaver
-    xorg.libxcb
+    libxcb
     libcap
     glib
     gtk3
diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index 546cdcf30f10..103a10604330 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -36,7 +36,7 @@ buildFHSEnv {
           libgbm
           shaderc
           xorg.libX11
-          xorg.libxcb
+          libxcb
           xorg.libXrandr
           xorg.libXrender
           xorg.xorgproto
diff --git a/pkgs/by-name/ev/everspace/package.nix b/pkgs/by-name/ev/everspace/package.nix
index aa6edff81292..7aabc1776f22 100644
--- a/pkgs/by-name/ev/everspace/package.nix
+++ b/pkgs/by-name/ev/everspace/package.nix
@@ -18,6 +18,7 @@
 
   # Unreal Engine 4 Dependencies
   xorg,
+  libxcb,
 }:
 
 # Known issues:
@@ -61,7 +62,7 @@ stdenv.mkDerivation rec {
     xorg.libXrandr
     xorg.libXrender
     xorg.libXxf86vm
-    xorg.libxcb
+    libxcb
   ];
 
   unpackPhase = ''
diff --git a/pkgs/by-name/ex/exodus/package.nix b/pkgs/by-name/ex/exodus/package.nix
index cf299cea789b..fdca3d002084 100644
--- a/pkgs/by-name/ex/exodus/package.nix
+++ b/pkgs/by-name/ex/exodus/package.nix
@@ -13,6 +13,7 @@
   cairo,
   gdk-pixbuf,
   xorg,
+  libxcb,
   xorg_sys_opengl,
   util-linux,
   alsa-lib,
@@ -63,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
         cairo
         gdk-pixbuf
         xorg.libX11
-        xorg.libxcb
+        libxcb
         xorg.libXcomposite
         xorg.libXcursor
         xorg.libXdamage
diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index 22c2f199c903..79d01b4e6557 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -24,6 +24,7 @@
   libGL,
   wayland,
   xorg,
+  libxcb,
   withQt ? true,
   qt6,
 }:
@@ -36,7 +37,7 @@ let
     libGL
     wayland
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXrandr
     xorg.libXrender
     xorg.xorgproto
diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index dcba465b498f..756e1fa0ba63 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -9,6 +9,7 @@
   ninja,
   cmake,
   xorg,
+  libxcb,
   libdrm,
   libei,
   vulkan-loader,
@@ -129,7 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
     pipewire
     hwdata
     xorg.libX11
-    xorg.libxcb
+    libxcb
     wayland
     wayland-protocols
     vulkan-loader
diff --git a/pkgs/by-name/gd/gdlauncher-carbon/package.nix b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
index 800a799b40fc..a20f7f3ec01e 100644
--- a/pkgs/by-name/gd/gdlauncher-carbon/package.nix
+++ b/pkgs/by-name/gd/gdlauncher-carbon/package.nix
@@ -8,6 +8,7 @@
   copyDesktopItems,
   autoPatchelfHook,
   xorg,
+  libxcb,
   libpulseaudio,
   libGL,
   udev,
@@ -46,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    xorg.libxcb
+    libxcb
     stdenv.cc.cc.lib
   ];
 
diff --git a/pkgs/by-name/go/gobble/package.nix b/pkgs/by-name/go/gobble/package.nix
index 31d3a75a3b76..fed8ce67400f 100644
--- a/pkgs/by-name/go/gobble/package.nix
+++ b/pkgs/by-name/go/gobble/package.nix
@@ -2,7 +2,7 @@
   lib,
   rustPlatform,
   fetchFromGitHub,
-  xorg,
+  libxcb,
   installShellFiles,
   pandoc,
 }:
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage rec {
 
   cargoHash = "sha256-DnIZTeRyxhmVK2uB21ScPiEyL4k9kAWfVoLNIAM9P68=";
 
-  buildInputs = [ xorg.libxcb ];
+  buildInputs = [ libxcb ];
   nativeBuildInputs = [
     pandoc
     installShellFiles
diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
index 82445c16ce85..16e09f166272 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -5,7 +5,7 @@
   fetchurl,
   rustPlatform,
   dbus,
-  xorg,
+  libxcb,
   pkg-config,
   protobuf,
   openssl,
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     dbus
     openssl
   ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ xorg.libxcb ];
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ libxcb ];
 
   env.LIBCLANG_PATH = "${lib.getLib llvmPackages.libclang}/lib";
 
diff --git a/pkgs/by-name/gr/graphite/package.nix b/pkgs/by-name/gr/graphite/package.nix
index f523b0b924f4..0088fa66be35 100644
--- a/pkgs/by-name/gr/graphite/package.nix
+++ b/pkgs/by-name/gr/graphite/package.nix
@@ -26,6 +26,7 @@
   libGL,
   libxkbcommon,
   xorg,
+  libxcb,
 }:
 
 let
@@ -124,7 +125,7 @@ let
     openssl
     libxkbcommon
     xorg.libXcursor
-    xorg.libxcb
+    libxcb
     xorg.libX11
   ];
   cef = cef-binary.overrideAttrs {
diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 002c5c3fa223..59fe87fc2b93 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -8,6 +8,7 @@
   icu,
   openssl,
   xorg,
+  libxcb,
   gtk3,
   glib,
   nss,
@@ -160,7 +161,7 @@ buildDotnetModule (finalAttrs: {
     xorg.libXext
     xorg.libXfixes
     xorg.libXrandr
-    xorg.libxcb
+    libxcb
 
     dbus
     atk
diff --git a/pkgs/by-name/ha/halloy/package.nix b/pkgs/by-name/ha/halloy/package.nix
index 074d88c7e8f4..d440ee04f37f 100644
--- a/pkgs/by-name/ha/halloy/package.nix
+++ b/pkgs/by-name/ha/halloy/package.nix
@@ -13,6 +13,7 @@
   vulkan-loader,
   wayland,
   xorg,
+  libxcb,
   alsa-lib,
 }:
 
@@ -46,7 +47,7 @@ rustPlatform.buildRustPackage rec {
     xorg.libX11
     xorg.libXcursor
     xorg.libXi
-    xorg.libxcb
+    libxcb
   ];
 
   desktopItems = [
diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
index 472c5fc80dfe..69db02085431 100644
--- a/pkgs/by-name/he/hey-mail/package.nix
+++ b/pkgs/by-name/he/hey-mail/package.nix
@@ -31,6 +31,7 @@
   pango,
   cairo,
   xorg,
+  libxcb,
   ffmpeg,
   http-parser,
   nss,
@@ -62,7 +63,7 @@ let
     gdk-pixbuf
     pango
     cairo
-    xorg.libxcb
+    libxcb
     xorg.libX11
     xorg.libXcomposite
     xorg.libXcursor
diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index 0b9b1e4b9fb2..86d0566d7197 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -56,10 +56,10 @@ buildFHSEnv {
       xorg.libXcomposite
       xorg.libXdamage
       xorg.libXtst
-      xorg.libxcb
+      libxcb
       xorg.libXScrnSaver
       xorg.libXrandr
-      xorg.libxcb
+      libxcb
       xorg.libxkbfile
       xorg.libxshmfence
       xorg.xcbutil
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index 6fb149c7fb6f..5217644f202f 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -40,6 +40,7 @@
   wayland-protocols,
   wayland-scanner,
   xorg,
+  libxcb,
   xwayland,
   debug ? false,
   enableXWayland ? true,
@@ -175,7 +176,7 @@ customStdenv.mkDerivation (finalAttrs: {
     (optionals customStdenv.hostPlatform.isBSD [ epoll-shim ])
     (optionals customStdenv.hostPlatform.isMusl [ libexecinfo ])
     (optionals enableXWayland [
-      xorg.libxcb
+      libxcb
       xorg.libXdmcp
       xorg.xcbutilerrors
       xorg.xcbutilwm
diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
index ab78ed059636..4128dfdc6a1e 100644
--- a/pkgs/by-name/id/ida-free/package.nix
+++ b/pkgs/by-name/id/ida-free/package.nix
@@ -18,6 +18,7 @@
   openssl,
   stdenv,
   xorg,
+  libxcb,
   zlib,
 }:
 stdenv.mkDerivation (finalAttrs: rec {
@@ -58,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     xorg.libSM
     xorg.libX11
     xorg.libXau
-    xorg.libxcb
+    libxcb
     xorg.libXext
     xorg.libXi
     xorg.libXrender
diff --git a/pkgs/by-name/im/imv/package.nix b/pkgs/by-name/im/imv/package.nix
index 18d4da04410f..3195f5f67d11 100644
--- a/pkgs/by-name/im/imv/package.nix
+++ b/pkgs/by-name/im/imv/package.nix
@@ -15,6 +15,7 @@
   inih,
   withWindowSystem ? if stdenv.hostPlatform.isLinux then "all" else "x11",
   xorg,
+  libxcb,
   libxkbcommon,
   libGL,
   wayland,
@@ -50,7 +51,7 @@ let
   windowSystems = {
     all = windowSystems.x11 ++ windowSystems.wayland;
     x11 = [
-      xorg.libxcb
+      libxcb
       xorg.libX11
     ];
     wayland = [
diff --git a/pkgs/by-name/in/inlyne/package.nix b/pkgs/by-name/in/inlyne/package.nix
index 632b8deb8370..cac55d6ab995 100644
--- a/pkgs/by-name/in/inlyne/package.nix
+++ b/pkgs/by-name/in/inlyne/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   fontconfig,
   xorg,
+  libxcb,
   libxkbcommon,
   wayland,
   libGL,
@@ -38,7 +39,7 @@ rustPlatform.buildRustPackage rec {
     xorg.libXcursor
     xorg.libXi
     xorg.libXrandr
-    xorg.libxcb
+    libxcb
     wayland
     libxkbcommon
     openssl
diff --git a/pkgs/by-name/ki/kime/package.nix b/pkgs/by-name/ki/kime/package.nix
index e426b3f45bec..c97167e898fb 100644
--- a/pkgs/by-name/ki/kime/package.nix
+++ b/pkgs/by-name/ki/kime/package.nix
@@ -13,7 +13,7 @@
   dbus,
   libdbusmenu,
   withXim ? true,
-  xorg,
+  libxcb,
   cairo,
   withGtk3 ? true,
   gtk3,
@@ -110,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
       libdbusmenu
     ]
     ++ lib.optionals withXim [
-      xorg.libxcb
+      libxcb
       cairo
     ]
     ++ lib.optionals withGtk3 [ gtk3 ]
diff --git a/pkgs/by-name/ki/kingstvis/package.nix b/pkgs/by-name/ki/kingstvis/package.nix
index e5d310405a49..812b4545515b 100644
--- a/pkgs/by-name/ki/kingstvis/package.nix
+++ b/pkgs/by-name/ki/kingstvis/package.nix
@@ -9,6 +9,7 @@
   libGL,
   xkeyboard_config,
   xorg,
+  libxcb,
   zlib,
 }:
 
@@ -37,7 +38,7 @@ buildFHSEnv {
     xorg.libXext
     xorg.libXi
     xorg.libXrender
-    xorg.libxcb
+    libxcb
     zlib
   ];
 
diff --git a/pkgs/by-name/la/lapce/package.nix b/pkgs/by-name/la/lapce/package.nix
index bd9e066f8762..c7b8c8a0812f 100644
--- a/pkgs/by-name/la/lapce/package.nix
+++ b/pkgs/by-name/la/lapce/package.nix
@@ -18,6 +18,7 @@
   wayland,
   gobject-introspection,
   xorg,
+  libxcb,
 }:
 let
   rpathLibs = lib.optionals stdenv.hostPlatform.isLinux [
@@ -28,7 +29,7 @@ let
     xorg.libXi
     xorg.libXrandr
     xorg.libXxf86vm
-    xorg.libxcb
+    libxcb
     wayland
   ];
 in
diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
index 3d2d4471e6af..2418089fbba8 100644
--- a/pkgs/by-name/le/legends-of-equestria/package.nix
+++ b/pkgs/by-name/le/legends-of-equestria/package.nix
@@ -28,6 +28,7 @@
   libasyncns,
   pango,
   xorg,
+  libxcb,
   wayland,
 }:
 
@@ -67,7 +68,7 @@ let
     vulkan-loader
     libasyncns
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXau
     xorg.libXdmcp
     xorg.libXext
diff --git a/pkgs/by-name/li/libcosmicAppHook/package.nix b/pkgs/by-name/li/libcosmicAppHook/package.nix
index 976b14013620..501f0835d423 100644
--- a/pkgs/by-name/li/libcosmicAppHook/package.nix
+++ b/pkgs/by-name/li/libcosmicAppHook/package.nix
@@ -16,6 +16,7 @@
   libGL,
   libxkbcommon,
   xorg,
+  libxcb,
   wayland,
   vulkan-loader,
 
@@ -39,7 +40,7 @@ makeSetupHook {
       xorg.libX11
       xorg.libXcursor
       xorg.libXi
-      xorg.libxcb
+      libxcb
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
       wayland
diff --git a/pkgs/by-name/li/lightburn/package.nix b/pkgs/by-name/li/lightburn/package.nix
index df15a74ba638..b0e0e91b79a3 100644
--- a/pkgs/by-name/li/lightburn/package.nix
+++ b/pkgs/by-name/li/lightburn/package.nix
@@ -13,6 +13,7 @@
   makeDesktopItem,
   copyDesktopItems,
   xorg,
+  libxcb,
   libGL,
   alsa-lib,
   freetype,
@@ -44,7 +45,7 @@ stdenv.mkDerivation rec {
     libgpg-error
     e2fsprogs
     xorg.libX11
-    xorg.libxcb
+    libxcb
     libGL
     alsa-lib
     freetype
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 21444c992e7b..02ee0168bbbb 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -29,7 +29,7 @@ let
       xorg.libX11
       xorg.libXrender
       xorg.libXrandr
-      xorg.libxcb
+      libxcb
       xorg.libXmu
       xorg.libpthreadstubs
       xorg.libXext
diff --git a/pkgs/by-name/ma/mathematica/generic.nix b/pkgs/by-name/ma/mathematica/generic.nix
index d642028cae39..ae11a8693680 100644
--- a/pkgs/by-name/ma/mathematica/generic.nix
+++ b/pkgs/by-name/ma/mathematica/generic.nix
@@ -46,6 +46,7 @@
   xcbutilkeysyms,
   xkeyboard_config,
   xorg,
+  libxcb,
   zlib,
   # options
   cudaSupport,
@@ -130,7 +131,7 @@ stdenv.mkDerivation {
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
-    xorg.libxcb
+    libxcb
   ]
   ++ lib.optional cudaSupport cudaEnv;
 
diff --git a/pkgs/by-name/mo/moonlight-embedded/package.nix b/pkgs/by-name/mo/moonlight-embedded/package.nix
index eb92a97cc0f4..6bb435a0e650 100644
--- a/pkgs/by-name/mo/moonlight-embedded/package.nix
+++ b/pkgs/by-name/mo/moonlight-embedded/package.nix
@@ -12,6 +12,7 @@
   ffmpeg,
   pkg-config,
   xorg,
+  libxcb,
   libvdpau,
   libpulseaudio,
   libcec,
@@ -51,7 +52,7 @@ stdenv.mkDerivation rec {
     udev
     SDL2
     ffmpeg
-    xorg.libxcb
+    libxcb
     libvdpau
     libpulseaudio
     libcec
diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index f1e2fd3474f1..2008ce9eeb35 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -21,6 +21,7 @@
   libGL,
   wayland,
   xorg,
+  libxcb,
   autoPatchelfHook,
   systemd,
   libnotify,
@@ -60,7 +61,7 @@ let
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
-    xorg.libxcb
+    libxcb
     xorg.libxshmfence
     nspr
     nss
diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index 5eeeae31c7ea..db274b2843c8 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -22,6 +22,7 @@
   nss,
   pango,
   xorg,
+  libxcb,
   writeScript,
 }:
 let
@@ -60,7 +61,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     pango
     xorg.libX11
     xorg.libXcomposite
-    xorg.libxcb
+    libxcb
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index bece26ceeea9..393a81542a36 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxcb,
   alsa-lib,
   freetype,
   glib,
@@ -73,7 +74,7 @@ let
     xorg.libICE
     xorg.libSM
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXcomposite
     xorg.libXcursor
     xorg.libXdamage
diff --git a/pkgs/by-name/nz/nzportable/fteqw.nix b/pkgs/by-name/nz/nzportable/fteqw.nix
index 8be5ef62f08e..7e2cad2218f1 100644
--- a/pkgs/by-name/nz/nzportable/fteqw.nix
+++ b/pkgs/by-name/nz/nzportable/fteqw.nix
@@ -15,6 +15,7 @@
   gnutls,
   libGL,
   xorg,
+  libxcb,
   alsa-lib,
   libjpeg,
   libogg,
@@ -61,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libGL
-    xorg.libxcb
+    libxcb
     xorg.libX11
     xorg.libXrandr
     xorg.libXcursor
diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index 560763fb7024..0a00ee13d24e 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -36,6 +36,7 @@
   wrapGAppsHook3,
   xkeyboard_config,
   xorg,
+  libxcb,
 }:
 let
 
@@ -107,7 +108,7 @@ let
       qt5.qtsvg
       qt5.qtwayland
       xorg.libX11
-      xorg.libxcb
+      libxcb
       xorg.libXcomposite
       xorg.libXcursor
       xorg.libXdamage
diff --git a/pkgs/by-name/pe/pencil/package.nix b/pkgs/by-name/pe/pencil/package.nix
index 544122a42127..f769159ffd5b 100644
--- a/pkgs/by-name/pe/pencil/package.nix
+++ b/pkgs/by-name/pe/pencil/package.nix
@@ -24,6 +24,7 @@
   nss,
   pango,
   xorg,
+  libxcb,
   systemd,
 }:
 let
@@ -48,7 +49,7 @@ let
     nss
     pango
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXScrnSaver
     xorg.libXcomposite
     xorg.libXcursor
diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index eab8dbafedad..746252292db6 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -30,6 +30,7 @@
   wrapGAppsHook3,
   xdg-utils,
   xorg,
+  libxcb,
 }:
 stdenv.mkDerivation rec {
   pname = "plasticity";
@@ -78,7 +79,7 @@ stdenv.mkDerivation rec {
     libglvnd
     vulkan-loader # may help with nvidia users
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXcomposite
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 196ae0419a16..19649cdcb423 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -39,6 +39,7 @@
   pango,
   udev,
   xorg,
+  libxcb,
   bintools,
   makeDesktopItem,
   # It's unknown which version of openssl that postman expects but it seems that
@@ -140,7 +141,7 @@ stdenv.mkDerivation {
           nss
           pango
           udev
-          xorg.libxcb
+          libxcb
           xorg.libxshmfence
         ]
       }" $file
diff --git a/pkgs/by-name/pu/publii/package.nix b/pkgs/by-name/pu/publii/package.nix
index 183bfe79102d..d1781c964e60 100644
--- a/pkgs/by-name/pu/publii/package.nix
+++ b/pkgs/by-name/pu/publii/package.nix
@@ -24,6 +24,7 @@
   udev,
   xdg-utils,
   xorg,
+  libxcb,
 }:
 
 stdenv.mkDerivation rec {
@@ -63,7 +64,7 @@ stdenv.mkDerivation rec {
     nss
     pango
     xorg.libX11
-    xorg.libxcb
+    libxcb
   ];
 
   unpackPhase = ''
diff --git a/pkgs/by-name/pu/pulsar/package.nix b/pkgs/by-name/pu/pulsar/package.nix
index fe56d2b32d66..e99a40a998bd 100644
--- a/pkgs/by-name/pu/pulsar/package.nix
+++ b/pkgs/by-name/pu/pulsar/package.nix
@@ -19,6 +19,7 @@
   nss,
   nspr,
   xorg,
+  libxcb,
   libdrm,
   libsecret,
   libxkbcommon,
@@ -63,7 +64,7 @@ let
     nspr
     libdrm
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXcomposite
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
index c242c0532c72..babe8085e6b0 100644
--- a/pkgs/by-name/qq/qqmusic/package.nix
+++ b/pkgs/by-name/qq/qqmusic/package.nix
@@ -28,6 +28,7 @@
   pciutils,
   udev,
   xorg,
+  libxcb,
 }:
 ################################################################################
 # Mostly based on qqmusic-bin package from AUR:
@@ -70,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     pciutils
     udev
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXcomposite
     xorg.libXcursor
     xorg.libXdamage
diff --git a/pkgs/by-name/qu/quickshell/package.nix b/pkgs/by-name/qu/quickshell/package.nix
index dbbe5f9ce567..ec536d246093 100644
--- a/pkgs/by-name/qu/quickshell/package.nix
+++ b/pkgs/by-name/qu/quickshell/package.nix
@@ -14,7 +14,7 @@
   wayland,
   wayland-protocols,
   wayland-scanner,
-  xorg,
+  libxcb,
   libdrm,
   libgbm,
   pipewire,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgbm
     breakpad
     jemalloc
-    xorg.libxcb
+    libxcb
     pam
     pipewire
   ];
diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index a0464109488d..feb030c8bb7b 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -17,6 +17,7 @@
   cairo,
   pango,
   xorg,
+  libxcb,
   libxkbcommon,
   vulkan-loader,
   libjpeg,
@@ -83,7 +84,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     xorg.libXext
     xorg.libXrandr
     xorg.libXrender
-    xorg.libxcb
+    libxcb
     xorg.libXfixes
     libxkbcommon
     vulkan-loader
diff --git a/pkgs/by-name/re/react-native-debugger/package.nix b/pkgs/by-name/re/react-native-debugger/package.nix
index 56afb1b73ee2..58e8466740d6 100644
--- a/pkgs/by-name/re/react-native-debugger/package.nix
+++ b/pkgs/by-name/re/react-native-debugger/package.nix
@@ -5,6 +5,7 @@
   unzip,
   cairo,
   xorg,
+  libxcb,
   gdk-pixbuf,
   fontconfig,
   pango,
@@ -55,7 +56,7 @@ let
     xorg.libX11
     xorg.libXcursor
     xorg.libXtst
-    xorg.libxcb
+    libxcb
     xorg.libXext
     xorg.libXi
     xorg.libXdamage
diff --git a/pkgs/by-name/ri/ripasso-cursive/package.nix b/pkgs/by-name/ri/ripasso-cursive/package.nix
index b3ea8c3a235c..fb5e4b50300b 100644
--- a/pkgs/by-name/ri/ripasso-cursive/package.nix
+++ b/pkgs/by-name/ri/ripasso-cursive/package.nix
@@ -15,7 +15,7 @@
   libgpg-error,
   nettle,
   openssl,
-  xorg,
+  libxcb,
 
   nix-update-script,
 }:
@@ -53,7 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libgpg-error
     nettle
     openssl
-    xorg.libxcb
+    libxcb
   ];
 
   checkFlags = lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/by-name/ro/robo3t/package.nix b/pkgs/by-name/ro/robo3t/package.nix
index 908532859156..211efd3046d1 100644
--- a/pkgs/by-name/ro/robo3t/package.nix
+++ b/pkgs/by-name/ro/robo3t/package.nix
@@ -6,6 +6,7 @@
   zlib,
   glib,
   xorg,
+  libxcb,
   dbus,
   fontconfig,
   libGL,
@@ -50,7 +51,7 @@ stdenv.mkDerivation rec {
     zlib
     glib
     xorg.libXi
-    xorg.libxcb
+    libxcb
     xorg.libXrender
     xorg.libX11
     xorg.libSM
diff --git a/pkgs/by-name/ru/rusty-psn/package.nix b/pkgs/by-name/ru/rusty-psn/package.nix
index 4ce2c02cd5ce..c9a9e88c0a4b 100644
--- a/pkgs/by-name/ru/rusty-psn/package.nix
+++ b/pkgs/by-name/ru/rusty-psn/package.nix
@@ -12,6 +12,7 @@
   freetype,
   openssl,
   xorg,
+  libxcb,
   libGL,
   libxkbcommon,
   wayland,
@@ -51,12 +52,12 @@ rustPlatform.buildRustPackage rec {
     gtk3
     freetype
     openssl
-    xorg.libxcb
+    libxcb
     xorg.libX11
     xorg.libXcursor
     xorg.libXrandr
     xorg.libXi
-    xorg.libxcb
+    libxcb
     libGL
     libxkbcommon
     wayland
diff --git a/pkgs/by-name/sa/safecloset/package.nix b/pkgs/by-name/sa/safecloset/package.nix
index d4fefc1961f3..cb8932ce1fa3 100644
--- a/pkgs/by-name/sa/safecloset/package.nix
+++ b/pkgs/by-name/sa/safecloset/package.nix
@@ -3,7 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   stdenv,
-  xorg,
+  libxcb,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -20,7 +20,7 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-BSWUWB8OrdmDtU+cGCVp75hakpdd9G3cs9ythDn4nnY=";
 
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
-    xorg.libxcb
+    libxcb
   ];
 
   checkFlags = [
diff --git a/pkgs/by-name/sa/saleae-logic-2/package.nix b/pkgs/by-name/sa/saleae-logic-2/package.nix
index ba28e7f0bb61..ed89c68d1921 100644
--- a/pkgs/by-name/sa/saleae-logic-2/package.nix
+++ b/pkgs/by-name/sa/saleae-logic-2/package.nix
@@ -42,7 +42,7 @@ appimageTools.wrapType2 {
       unzip
       glib
       xorg.libX11
-      xorg.libxcb
+      libxcb
       xorg.libXcomposite
       xorg.libXcursor
       xorg.libXdamage
diff --git a/pkgs/by-name/sc/screen-pipe/package.nix b/pkgs/by-name/sc/screen-pipe/package.nix
index e67a07584be4..0231c0568eed 100644
--- a/pkgs/by-name/sc/screen-pipe/package.nix
+++ b/pkgs/by-name/sc/screen-pipe/package.nix
@@ -10,7 +10,7 @@
   sqlite,
   stdenv,
   alsa-lib,
-  xorg,
+  libxcb,
 }:
 rustPlatform.buildRustPackage rec {
   pname = "screen-pipe";
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
-    xorg.libxcb
+    libxcb
   ];
 
   buildFeatures = lib.optional stdenv.hostPlatform.isDarwin "metal";
diff --git a/pkgs/by-name/se/seamly2d/package.nix b/pkgs/by-name/se/seamly2d/package.nix
index 038e8e2104ca..93cc8bc3deee 100644
--- a/pkgs/by-name/se/seamly2d/package.nix
+++ b/pkgs/by-name/se/seamly2d/package.nix
@@ -10,6 +10,7 @@
   fontconfig,
   freetype,
   xorg,
+  libxcb,
   python3,
   git,
 }:
@@ -39,7 +40,7 @@ stdenv.mkDerivation rec {
     freetype
     xorg.libXi
     xorg.libXrender
-    xorg.libxcb
+    libxcb
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/se/servo/package.nix b/pkgs/by-name/se/servo/package.nix
index fd6b64e8ea70..7561940af7cb 100644
--- a/pkgs/by-name/se/servo/package.nix
+++ b/pkgs/by-name/se/servo/package.nix
@@ -35,6 +35,7 @@
   vulkan-loader,
   wayland,
   xorg,
+  libxcb,
   zlib,
 
   # tests
@@ -128,7 +129,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     wayland
     xorg.libX11
-    xorg.libxcb
+    libxcb
     udev
     vulkan-loader
   ];
diff --git a/pkgs/by-name/sf/sfizz-ui/package.nix b/pkgs/by-name/sf/sfizz-ui/package.nix
index 68b30ee36caa..b7c0bb1711c3 100644
--- a/pkgs/by-name/sf/sfizz-ui/package.nix
+++ b/pkgs/by-name/sf/sfizz-ui/package.nix
@@ -5,6 +5,7 @@
   libjack2,
   libsndfile,
   xorg,
+  libxcb,
   freetype,
   libxkbcommon,
   cairo,
@@ -47,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     pango
     xorg.libX11
     xorg.libXau
-    xorg.libxcb
+    libxcb
     xorg.libXdmcp
     xorg.xcbutil
     xorg.xcbutilcursor
diff --git a/pkgs/by-name/sf/sfizz/package.nix b/pkgs/by-name/sf/sfizz/package.nix
index 931331a559b0..b1d4c64f3035 100644
--- a/pkgs/by-name/sf/sfizz/package.nix
+++ b/pkgs/by-name/sf/sfizz/package.nix
@@ -5,6 +5,7 @@
   libjack2,
   libsndfile,
   xorg,
+  libxcb,
   freetype,
   libxkbcommon,
   cairo,
@@ -40,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libvorbis
     libopus
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXau
     xorg.libXdmcp
     xorg.xcbutil
diff --git a/pkgs/by-name/si/sidequest/package.nix b/pkgs/by-name/si/sidequest/package.nix
index 9bc2341ac105..19803493f3f8 100644
--- a/pkgs/by-name/si/sidequest/package.nix
+++ b/pkgs/by-name/si/sidequest/package.nix
@@ -21,6 +21,7 @@
   nspr,
   libdrm,
   xorg,
+  libxcb,
   libxkbcommon,
   libxshmfence,
   pango,
@@ -94,7 +95,7 @@ let
             nspr
             libdrm
             xorg.libX11
-            xorg.libxcb
+            libxcb
             xorg.libXcomposite
             xorg.libXdamage
             xorg.libXext
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 98b6d389f467..e30357701a6f 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -24,6 +24,7 @@
   dbus,
   libX11,
   xorg,
+  libxcb,
   libXi,
   libXcursor,
   libXdamage,
@@ -187,7 +188,7 @@ stdenv.mkDerivation rec {
     nss
     pango
     systemdLibs
-    xorg.libxcb
+    libxcb
     xorg.libxshmfence
   ];
 
diff --git a/pkgs/by-name/sl/slint-lsp/package.nix b/pkgs/by-name/sl/slint-lsp/package.nix
index ff24feebaa9b..0b28cf3435ac 100644
--- a/pkgs/by-name/sl/slint-lsp/package.nix
+++ b/pkgs/by-name/sl/slint-lsp/package.nix
@@ -8,6 +8,7 @@
   fontconfig,
   libGL,
   xorg,
+  libxcb,
   libxkbcommon,
   wayland,
   versionCheckHook,
@@ -27,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   rpathLibs = [
     fontconfig
     libGL
-    xorg.libxcb
+    libxcb
     xorg.libX11
     xorg.libXcursor
     xorg.libXi
@@ -42,7 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     pkg-config
     fontconfig
   ];
-  buildInputs = finalAttrs.rpathLibs ++ [ xorg.libxcb.dev ];
+  buildInputs = finalAttrs.rpathLibs ++ [ libxcb.dev ];
 
   # Tests requires `i_slint_backend_testing` which is only a dev dependency
   doCheck = false;
diff --git a/pkgs/by-name/so/sommelier/package.nix b/pkgs/by-name/so/sommelier/package.nix
index 21bf11036ed5..42cebc1332df 100644
--- a/pkgs/by-name/so/sommelier/package.nix
+++ b/pkgs/by-name/so/sommelier/package.nix
@@ -11,7 +11,7 @@
   libxkbcommon,
   libgbm,
   pixman,
-  xorg,
+  libxcb,
   wayland,
   gtest,
 }:
@@ -40,7 +40,7 @@ stdenv.mkDerivation {
     libgbm
     pixman
     wayland
-    xorg.libxcb
+    libxcb
   ];
 
   preConfigure = ''
diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index a706ca4117a5..b89e062726e0 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxcb,
   alsa-lib,
   makeShellWrapper,
   wrapGAppsHook3,
@@ -82,7 +83,7 @@ let
     xorg.libICE
     xorg.libSM
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXcomposite
     xorg.libXcursor
     xorg.libXdamage
diff --git a/pkgs/by-name/st/staruml/package.nix b/pkgs/by-name/st/staruml/package.nix
index 8bcfe77a47fa..9a211edc51e1 100644
--- a/pkgs/by-name/st/staruml/package.nix
+++ b/pkgs/by-name/st/staruml/package.nix
@@ -9,6 +9,7 @@
   glib,
   systemd,
   xorg,
+  libxcb,
   nss,
   nspr,
   atk,
@@ -77,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
           gtk3
           xorg.libXdamage
           xorg.libX11
-          xorg.libxcb
+          libxcb
           xorg.libXcomposite
           xorg.libXcursor
           xorg.libXext
diff --git a/pkgs/by-name/st/stm32cubemx/package.nix b/pkgs/by-name/st/stm32cubemx/package.nix
index ac6dca9e4e36..aadea8bdba54 100644
--- a/pkgs/by-name/st/stm32cubemx/package.nix
+++ b/pkgs/by-name/st/stm32cubemx/package.nix
@@ -131,7 +131,7 @@ buildFHSEnv {
       nss
       pango
       xorg.libX11
-      xorg.libxcb
+      libxcb
       xorg.libXcomposite
       xorg.libXdamage
       xorg.libXext
diff --git a/pkgs/by-name/sy/systeroid/package.nix b/pkgs/by-name/sy/systeroid/package.nix
index 6a934a616e64..7c80808ac652 100644
--- a/pkgs/by-name/sy/systeroid/package.nix
+++ b/pkgs/by-name/sy/systeroid/package.nix
@@ -3,7 +3,7 @@
   rustPlatform,
   fetchFromGitHub,
   linux-doc,
-  xorg,
+  libxcb,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage rec {
   cargoHash = "sha256-Gce7DqhGD0CeBTPEqKhzdQ3IIHA6kjoWrejj4V8gT1I=";
 
   buildInputs = [
-    xorg.libxcb
+    libxcb
   ];
 
   # tries to access /sys/
diff --git a/pkgs/by-name/ta/tableplus/linux.nix b/pkgs/by-name/ta/tableplus/linux.nix
index 7d5e1f3fdaee..797fbe7bce7c 100644
--- a/pkgs/by-name/ta/tableplus/linux.nix
+++ b/pkgs/by-name/ta/tableplus/linux.nix
@@ -12,6 +12,7 @@
   stdenv,
   wrapGAppsHook3,
   xorg,
+  libxcb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -42,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
-    xorg.libxcb
+    libxcb
   ];
 
   unpackPhase = ''
diff --git a/pkgs/by-name/ta/tacentview/package.nix b/pkgs/by-name/ta/tacentview/package.nix
index 2901b81e21f3..17bf384f8948 100644
--- a/pkgs/by-name/ta/tacentview/package.nix
+++ b/pkgs/by-name/ta/tacentview/package.nix
@@ -9,6 +9,7 @@
   stdenv,
   tacent,
   xorg,
+  libxcb,
   zenity,
 }:
 
@@ -34,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     stdenv.cc.cc.lib
     tacent
     xorg.libX11
-    xorg.libxcb
+    libxcb
     zenity
   ];
 
diff --git a/pkgs/by-name/to/touchegg/package.nix b/pkgs/by-name/to/touchegg/package.nix
index ddb82d4895c0..e35998c91514 100644
--- a/pkgs/by-name/to/touchegg/package.nix
+++ b/pkgs/by-name/to/touchegg/package.nix
@@ -9,6 +9,7 @@
   pugixml,
   cairo,
   xorg,
+  libxcb,
   gtk3-x11,
   pkg-config,
   cmake,
@@ -66,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXi
     xorg.libXdmcp
     xorg.libpthreadstubs
-    xorg.libxcb
+    libxcb
   ];
 
   env.PKG_CONFIG_SYSTEMD_SYSTEMDSYSTEMUNITDIR = "${placeholder "out"}/lib/systemd/system";
diff --git a/pkgs/by-name/tr/tradingview/package.nix b/pkgs/by-name/tr/tradingview/package.nix
index a19ed8864e20..dd9d7bb7ec95 100644
--- a/pkgs/by-name/tr/tradingview/package.nix
+++ b/pkgs/by-name/tr/tradingview/package.nix
@@ -20,6 +20,7 @@
   systemd,
   wayland,
   xorg,
+  libxcb,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -54,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     sqlite
     systemd
     wayland
-    xorg.libxcb
+    libxcb
     xorg.libX11
     xorg.libXext
   ];
diff --git a/pkgs/by-name/tr/transito/package.nix b/pkgs/by-name/tr/transito/package.nix
index f9f6842447fe..1a5091eb7a6f 100644
--- a/pkgs/by-name/tr/transito/package.nix
+++ b/pkgs/by-name/tr/transito/package.nix
@@ -8,6 +8,7 @@
   libxkbcommon,
   wayland,
   xorg,
+  libxcb,
   libGL,
   sqlite,
 }:
@@ -32,7 +33,7 @@ buildGoModule rec {
     xorg.libX11
     xorg.libXcursor
     xorg.libXfixes
-    xorg.libxcb
+    libxcb
     libGL
     sqlite
   ];
diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
index 06e15d9996d7..a3ab9ef83343 100644
--- a/pkgs/by-name/ty/typora/package.nix
+++ b/pkgs/by-name/ty/typora/package.nix
@@ -93,7 +93,7 @@ let
         xorg.libXdamage
         xorg.libXext
         xorg.libXfixes
-        xorg.libxcb
+        libxcb
       ]);
     runScript = ''
       Typora "$@"
diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index 8fac9d1b9186..b4acc4f5903c 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
         xorg.libXext
         xorg.libXdamage
         xorg.libXfixes
-        xorg.libxcb
+        libxcb
         xorg.libxshmfence
         xorg.libXScrnSaver
         xorg.libXtst
diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index fb2461304b5a..a1a6c9c9a467 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -56,6 +56,7 @@
   wavpack,
   wayland,
   xorg,
+  libxcb,
   xvidcore,
   zlib,
   zstd,
@@ -146,7 +147,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXrender
     xorg.libXScrnSaver
     xorg.libXtst
-    xorg.libxcb
+    libxcb
     xorg.xcbutilimage
     xorg.xcbutilkeysyms
     xorg.xcbutilrenderutil
diff --git a/pkgs/by-name/wa/warp-terminal/package.nix b/pkgs/by-name/wa/warp-terminal/package.nix
index 7687eb10141b..221a283210e9 100644
--- a/pkgs/by-name/wa/warp-terminal/package.nix
+++ b/pkgs/by-name/wa/warp-terminal/package.nix
@@ -15,6 +15,7 @@
   wayland,
   xdg-utils,
   xorg,
+  libxcb,
   zlib,
   makeWrapper,
   waylandSupport ? false,
@@ -63,7 +64,7 @@ let
       vulkan-loader
       xdg-utils
       xorg.libX11
-      xorg.libxcb
+      libxcb
       xorg.libXcursor
       xorg.libXi
     ]
diff --git a/pkgs/by-name/wa/waywall/package.nix b/pkgs/by-name/wa/waywall/package.nix
index 6ee54a18ef1a..6dc8de7c0d0a 100644
--- a/pkgs/by-name/wa/waywall/package.nix
+++ b/pkgs/by-name/wa/waywall/package.nix
@@ -14,7 +14,7 @@
   wayland,
   wayland-protocols,
   wayland-scanner,
-  xorg,
+  libxcb,
   xwayland,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     luajit
     wayland
     wayland-protocols
-    xorg.libxcb
+    libxcb
     xwayland
   ];
 
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index 7bf9ed739bbb..4a3ac22a3e07 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -7,6 +7,7 @@
   nss,
   nspr,
   xorg,
+  libxcb,
   pango,
   zlib,
   atkmm,
@@ -77,7 +78,7 @@ let
     xorg.libXext
     xorg.libSM
     xorg.libICE
-    xorg.libxcb
+    libxcb
     libxkbcommon
     xorg.libxshmfence
     xorg.libXi
diff --git a/pkgs/by-name/wi/winbox4/build-from-zip.nix b/pkgs/by-name/wi/winbox4/build-from-zip.nix
index 2511666ef38f..34a0fadbf295 100644
--- a/pkgs/by-name/wi/winbox4/build-from-zip.nix
+++ b/pkgs/by-name/wi/winbox4/build-from-zip.nix
@@ -16,6 +16,7 @@
   unzip,
   writeShellApplication,
   xorg,
+  libxcb,
   zlib,
   metaCommon ? { },
 }:
@@ -44,7 +45,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     freetype
     libGL
     libxkbcommon
-    xorg.libxcb
+    libxcb
     xorg.xcbutilimage
     xorg.xcbutilkeysyms
     xorg.xcbutilrenderutil
diff --git a/pkgs/by-name/wi/windterm/package.nix b/pkgs/by-name/wi/windterm/package.nix
index 1d7188b37bec..2875e73ee44e 100644
--- a/pkgs/by-name/wi/windterm/package.nix
+++ b/pkgs/by-name/wi/windterm/package.nix
@@ -11,6 +11,7 @@
   alsa-lib,
   pulseaudio,
   xorg,
+  libxcb,
   gtk3,
   atk,
   pango,
@@ -40,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    xorg.libxcb
+    libxcb
     xorg.xcbutil
     xorg.libXtst
     xorg.xcbutilimage
diff --git a/pkgs/by-name/x1/x11spice/package.nix b/pkgs/by-name/x1/x11spice/package.nix
index 3aa2b7f19871..71194837b9a0 100644
--- a/pkgs/by-name/x1/x11spice/package.nix
+++ b/pkgs/by-name/x1/x11spice/package.nix
@@ -5,6 +5,7 @@
   autoreconfHook,
   pkg-config,
   xorg,
+  libxcb,
   gtk2,
   spice,
   spice-protocol,
@@ -28,7 +29,7 @@ stdenv.mkDerivation {
   ];
 
   buildInputs = [
-    xorg.libxcb
+    libxcb
     xorg.xcbutil
     xorg.utilmacros
     gtk2
diff --git a/pkgs/by-name/xi/xidlehook/package.nix b/pkgs/by-name/xi/xidlehook/package.nix
index 5a15922e7a64..cd114c533ed6 100644
--- a/pkgs/by-name/xi/xidlehook/package.nix
+++ b/pkgs/by-name/xi/xidlehook/package.nix
@@ -5,6 +5,7 @@
   fetchFromGitLab,
   python3,
   xorg,
+  libxcb,
   libpulseaudio,
   pkg-config,
   patchelf,
@@ -28,7 +29,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXScrnSaver
     libpulseaudio
   ];
diff --git a/pkgs/by-name/xm/xmind/package.nix b/pkgs/by-name/xm/xmind/package.nix
index fafd6faf69af..517c1a84df1f 100644
--- a/pkgs/by-name/xm/xmind/package.nix
+++ b/pkgs/by-name/xm/xmind/package.nix
@@ -18,6 +18,7 @@
   alsa-lib,
   expat,
   xorg,
+  libxcb,
   libgbm,
   systemd,
   libGL,
@@ -41,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.getLib stdenv.cc.cc)
     xorg.libX11
     xorg.libXext
-    xorg.libxcb
+    libxcb
     xorg.libXcomposite
     xorg.libXdamage
     xorg.libXfixes
diff --git a/pkgs/by-name/yo/youtube-tui/package.nix b/pkgs/by-name/yo/youtube-tui/package.nix
index c4508c1cde15..d5010b41531c 100644
--- a/pkgs/by-name/yo/youtube-tui/package.nix
+++ b/pkgs/by-name/yo/youtube-tui/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   openssl,
-  xorg,
+  libxcb,
   stdenv,
   python3,
   makeBinaryWrapper,
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     openssl
-    xorg.libxcb
+    libxcb
     libsixel
     mpv
   ];
diff --git a/pkgs/by-name/ze/zed-editor/package.nix b/pkgs/by-name/ze/zed-editor/package.nix
index f35669333952..2bc01121d90c 100644
--- a/pkgs/by-name/ze/zed-editor/package.nix
+++ b/pkgs/by-name/ze/zed-editor/package.nix
@@ -19,7 +19,7 @@
   libxkbcommon,
   wayland,
   libglvnd,
-  xorg,
+  libxcb,
   stdenv,
   makeFontsConf,
   vulkan-loader,
@@ -170,7 +170,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     alsa-lib
     libxkbcommon
     wayland
-    xorg.libxcb
+    libxcb
     # required by livekit:
     libGL
     libX11
diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index 433fd2acb869..59bd113c4014 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -204,7 +204,7 @@ let
       pkgs.xorg.libXrandr
       pkgs.xorg.libXrender
       pkgs.xorg.libXtst
-      pkgs.xorg.libxcb
+      pkgs.libxcb
       pkgs.xorg.libxshmfence
       pkgs.xorg.xcbutilcursor
       pkgs.xorg.xcbutilimage
diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
index 321c9521450b..d78442add42c 100644
--- a/pkgs/by-name/zo/zotero-beta/package.nix
+++ b/pkgs/by-name/zo/zotero-beta/package.nix
@@ -13,6 +13,7 @@
   gtk3,
   libGL,
   xorg,
+  libxcb,
   libgbm,
   pango,
   pciutils,
@@ -53,7 +54,7 @@ stdenv.mkDerivation rec {
       xorg.libXi
       xorg.libXrandr
       xorg.libXtst
-      xorg.libxcb
+      libxcb
       libgbm
       pango
       pciutils
diff --git a/pkgs/by-name/zo/zotero/linux.nix b/pkgs/by-name/zo/zotero/linux.nix
index 9b7368510194..a6fb535aaecc 100644
--- a/pkgs/by-name/zo/zotero/linux.nix
+++ b/pkgs/by-name/zo/zotero/linux.nix
@@ -16,6 +16,7 @@
   libGL,
   libva,
   xorg,
+  libxcb,
   libgbm,
   pango,
   pciutils,
@@ -60,7 +61,7 @@ stdenv.mkDerivation rec {
         xorg.libXi
         xorg.libXrandr
         xorg.libXtst
-        xorg.libxcb
+        libxcb
         libgbm
         pango
         pciutils
diff --git a/pkgs/data/themes/adwaita-qt/default.nix b/pkgs/data/themes/adwaita-qt/default.nix
index af90b8dd0e41..aa80c27297ad 100644
--- a/pkgs/data/themes/adwaita-qt/default.nix
+++ b/pkgs/data/themes/adwaita-qt/default.nix
@@ -8,7 +8,7 @@
   qtbase,
   qtwayland,
   qt5,
-  xorg,
+  libxcb,
   useQt6 ? false,
 }:
 
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     qtbase
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    xorg.libxcb
+    libxcb
   ]
   ++ lib.optionals (!useQt6) [
     qt5.qtx11extras
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index ae8d23c92e1f..8c9aafa58cf6 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -54,6 +54,7 @@
   wayland-scanner,
   writeText,
   xorg,
+  libxcb,
   zlib,
   directoryListingUpdater,
 }:
@@ -143,7 +144,7 @@ stdenv.mkDerivation rec {
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
-    xorg.libxcb
+    libxcb
   ];
 
   dontDropIconThemeCache = true;
diff --git a/pkgs/desktops/lumina/lumina/default.nix b/pkgs/desktops/lumina/lumina/default.nix
index 03bae0e92b59..456166219671 100644
--- a/pkgs/desktops/lumina/lumina/default.nix
+++ b/pkgs/desktops/lumina/lumina/default.nix
@@ -13,6 +13,7 @@
   qttools,
   qtx11extras,
   xorg,
+  libxcb,
   xscreensaver,
   wrapGAppsHook3,
 }:
@@ -45,7 +46,7 @@ mkDerivation rec {
     qtx11extras
     xorg.libXcursor
     xorg.libXdamage
-    xorg.libxcb
+    libxcb
     xorg.xcbutilimage
     xorg.xcbutilwm
     xscreensaver
diff --git a/pkgs/development/compilers/flutter/engine/package.nix b/pkgs/development/compilers/flutter/engine/package.nix
index 36b2e538bf46..ab65fd38332e 100644
--- a/pkgs/development/compilers/flutter/engine/package.nix
+++ b/pkgs/development/compilers/flutter/engine/package.nix
@@ -20,6 +20,7 @@
   gn,
   openbox,
   xorg,
+  libxcb,
   libglvnd,
   libepoxy,
   wayland,
@@ -114,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
               harfbuzz
               pango
               cairo
-              xorg.libxcb
+              libxcb
               xorg.libX11
               xorg.libXcursor
               xorg.libXrandr
diff --git a/pkgs/development/libraries/gstreamer/vaapi/default.nix b/pkgs/development/libraries/gstreamer/vaapi/default.nix
index 4f19e307addd..06815ce591d4 100644
--- a/pkgs/development/libraries/gstreamer/vaapi/default.nix
+++ b/pkgs/development/libraries/gstreamer/vaapi/default.nix
@@ -14,6 +14,7 @@
   libdrm,
   udev,
   xorg,
+  libxcb,
   libGLU,
   libGL,
   gstreamer,
@@ -64,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     libdrm
     udev
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXext
     xorg.libXv
     xorg.libXrandr
diff --git a/pkgs/development/libraries/intel-oneapi/base.nix b/pkgs/development/libraries/intel-oneapi/base.nix
index c110ab2331e6..5a84c1235de3 100644
--- a/pkgs/development/libraries/intel-oneapi/base.nix
+++ b/pkgs/development/libraries/intel-oneapi/base.nix
@@ -11,6 +11,7 @@
   libdrm,
   elfutils,
   xorg,
+  libxcb,
   glib,
   nss,
   nspr,
@@ -89,7 +90,7 @@ intel-oneapi.mkIntelOneApi (finalAttrs: {
       xorg.libX11
       xorg.libXxf86vm
       xorg.libXext
-      xorg.libxcb
+      libxcb
       xorg.libXcomposite
       xorg.libXdamage
       xorg.libXfixes
@@ -136,7 +137,7 @@ intel-oneapi.mkIntelOneApi (finalAttrs: {
       zlib
       xorg.libX11
       xorg.libXext
-      xorg.libxcb
+      libxcb
       xorg.libXcomposite
       xorg.libXdamage
       xorg.libXfixes
diff --git a/pkgs/development/libraries/mesa/darwin.nix b/pkgs/development/libraries/mesa/darwin.nix
index ae83293ff650..3a3b2dba97b2 100644
--- a/pkgs/development/libraries/mesa/darwin.nix
+++ b/pkgs/development/libraries/mesa/darwin.nix
@@ -12,6 +12,7 @@
   pkg-config,
   python3Packages,
   xorg,
+  libxcb,
   zlib,
 }:
 let
@@ -48,7 +49,7 @@ stdenv.mkDerivation {
     xorg.libX11
     xorg.libXext
     xorg.libXfixes
-    xorg.libxcb
+    libxcb
     zlib
   ];
 
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index 26df9fecb041..04b50824d717 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -40,6 +40,7 @@
   wayland-scanner,
   xcbutilkeysyms,
   xorg,
+  libxcb,
   zstd,
   enablePatentEncumberedCodecs ? true,
   withValgrind ? lib.meta.availableOn stdenv.hostPlatform valgrind-light,
@@ -268,7 +269,7 @@ stdenv.mkDerivation {
     libunwind
     libva-minimal
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXext
     xorg.libXfixes
     xorg.libXrandr
diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index 8aa898b1615c..eb79e685633a 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -58,6 +58,7 @@
   x11Support ? true,
   libcanberra,
   xorg,
+  libxcb,
   libmysofa,
   ffadoSupport ?
     x11Support
@@ -167,7 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals x11Support [
     libcanberra
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXfixes
   ]
   ++ lib.optionals bluezSupport [
diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index d2a8cca574fb..71c78f1095c2 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -44,7 +44,7 @@ deployAndroidPackage {
       xorg.libXext
       xorg.libXdamage
       xorg.libXfixes
-      xorg.libxcb
+      libxcb
       xorg.libXcomposite
       xorg.libXcursor
       xorg.libXi
diff --git a/pkgs/development/python-modules/xcffib/default.nix b/pkgs/development/python-modules/xcffib/default.nix
index bdd628a6a0a7..71e9378f45e2 100644
--- a/pkgs/development/python-modules/xcffib/default.nix
+++ b/pkgs/development/python-modules/xcffib/default.nix
@@ -5,6 +5,7 @@
   fetchPypi,
   pytestCheckHook,
   xorg,
+  libxcb,
 }:
 
 buildPythonPackage rec {
@@ -19,7 +20,7 @@ buildPythonPackage rec {
 
   postPatch = ''
     # Hardcode cairo library path
-    sed -e 's,ffi\.dlopen(,&"${xorg.libxcb.out}/lib/" + ,' -i xcffib/__init__.py
+    sed -e 's,ffi\.dlopen(,&"${libxcb.out}/lib/" + ,' -i xcffib/__init__.py
   '';
 
   propagatedNativeBuildInputs = [ cffi ];
diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index 419d835e24cd..05beb2cdc917 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -25,6 +25,7 @@
   nss,
   nspr,
   xorg,
+  libxcb,
   pango,
   systemd,
   pciutils,
@@ -102,7 +103,7 @@ let
     nss
     nspr
     xorg.libX11
-    xorg.libxcb
+    libxcb
     xorg.libXcomposite
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/development/tools/electron/chromedriver/generic.nix b/pkgs/development/tools/electron/chromedriver/generic.nix
index b3d1ca7f8cf2..02918284e028 100644
--- a/pkgs/development/tools/electron/chromedriver/generic.nix
+++ b/pkgs/development/tools/electron/chromedriver/generic.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   glib,
-  xorg,
+  libxcb,
   nspr,
   nss,
   autoPatchelfHook,
@@ -65,7 +65,7 @@ let
     buildInputs = [
       (lib.getLib stdenv.cc.cc)
       glib
-      xorg.libxcb
+      libxcb
       nspr
       nss
     ];
diff --git a/pkgs/development/web/playwright/chromium.nix b/pkgs/development/web/playwright/chromium.nix
index 3b5d36592461..dbe6d10baa05 100644
--- a/pkgs/development/web/playwright/chromium.nix
+++ b/pkgs/development/web/playwright/chromium.nix
@@ -32,6 +32,7 @@
   systemd,
   vulkan-loader,
   xorg,
+  libxcb,
   ...
 }:
 let
@@ -86,7 +87,7 @@ let
       xorg.libXext
       xorg.libXfixes
       xorg.libXrandr
-      xorg.libxcb
+      libxcb
     ];
 
     installPhase = ''
diff --git a/pkgs/os-specific/linux/lenovo-legion/app.nix b/pkgs/os-specific/linux/lenovo-legion/app.nix
index 472947f1b0dd..ec001847516f 100644
--- a/pkgs/os-specific/linux/lenovo-legion/app.nix
+++ b/pkgs/os-specific/linux/lenovo-legion/app.nix
@@ -1,7 +1,7 @@
 {
   lib,
   fetchFromGitHub,
-  xorg,
+  libxcb,
   wrapQtAppsHook,
   python3,
   nix-update-script,
@@ -34,7 +34,7 @@ python3.pkgs.buildPythonApplication rec {
     pillow
     pyyaml
     darkdetect
-    xorg.libxcb
+    libxcb
   ];
 
   postPatch = ''
diff --git a/pkgs/os-specific/linux/nvidia-x11/generic.nix b/pkgs/os-specific/linux/nvidia-x11/generic.nix
index ecc245e5a81d..b511e2b4ff01 100644
--- a/pkgs/os-specific/linux/nvidia-x11/generic.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/generic.nix
@@ -110,7 +110,7 @@ let
         xorg.libX11
         xorg.libXv
         xorg.libXrandr
-        xorg.libxcb
+        libxcb
         zlib
         stdenv.cc.cc
         wayland
diff --git a/pkgs/tools/audio/yabridge/default.nix b/pkgs/tools/audio/yabridge/default.nix
index d5356b6e9eb7..37b9d3e742eb 100644
--- a/pkgs/tools/audio/yabridge/default.nix
+++ b/pkgs/tools/audio/yabridge/default.nix
@@ -103,7 +103,7 @@ multiStdenv.mkDerivation (finalAttrs: {
     # Hard code bitbridge & runtime dependencies
     (replaceVars ./hardcode-dependencies.patch {
       libdbus = dbus.lib;
-      libxcb32 = pkgsi686Linux.xorg.libxcb;
+      libxcb32 = pkgsi686Linux.libxcb;
       inherit wine;
     })
 
diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index a856cb60b7f8..df3d03e84c9d 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -23,6 +23,7 @@
   pango,
   systemd,
   xorg,
+  libxcb,
   autoPatchelfHook,
   wrapGAppsHook3,
   runtimeShell,
@@ -77,7 +78,7 @@ stdenv.mkDerivation rec {
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
-    xorg.libxcb
+    libxcb
     libdrm
     libgbm
   ];
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index e15319aa85d9..4ac180076a12 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -38268,7 +38268,7 @@ with self;
     env.AUTOMATED_TESTING = false;
     nativeBuildInputs = [ pkgs.pkg-config ];
     buildInputs = [
-      pkgs.xorg.libxcb
+      pkgs.libxcb
       pkgs.xorg.xcbproto
       pkgs.xorg.xcbutil
       pkgs.xorg.xcbutilwm
