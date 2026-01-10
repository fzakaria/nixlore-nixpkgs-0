From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] treewide: rename all references to xorg.libXdamage to libxdamage
Date: Sat, 10 Jan 2026 21:52:24 +0000
Message-ID: <478832.patch.d2ffe7375653@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/d2ffe73756531dff429b82fef56cb669016ff3be
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/android-studio/common.nix         | 4 ++--
 pkgs/applications/editors/vscode/generic.nix                | 3 ++-
 .../misc/cubocore-packages/coretoppings/default.nix         | 4 ++--
 pkgs/applications/networking/browsers/chromium/common.nix   | 6 +++---
 pkgs/applications/networking/dropbox/default.nix            | 2 +-
 .../networking/instant-messengers/discord/linux.nix         | 6 +++---
 .../networking/instant-messengers/franz/generic.nix         | 3 ++-
 .../instant-messengers/telegram/telegram-desktop/tg_owt.nix | 4 ++--
 pkgs/applications/networking/remote/teamviewer/default.nix  | 4 ++--
 pkgs/applications/version-management/p4v/linux.nix          | 4 ++--
 pkgs/applications/video/streamlink-twitch-gui/bin.nix       | 3 ++-
 pkgs/build-support/appimage/default.nix                     | 2 +-
 pkgs/build-support/build-mozilla-mach/default.nix           | 3 ++-
 pkgs/by-name/_1/_1password-gui/linux.nix                    | 4 ++--
 pkgs/by-name/ai/airtame/package.nix                         | 3 ++-
 pkgs/by-name/an/animeko/package.nix                         | 4 ++--
 pkgs/by-name/an/anydesk/package.nix                         | 3 ++-
 pkgs/by-name/ap/appgate-sdp/package.nix                     | 3 ++-
 pkgs/by-name/av/avocode/package.nix                         | 3 ++-
 pkgs/by-name/az/azuredatastudio/package.nix                 | 3 ++-
 pkgs/by-name/be/beekeeper-studio/package.nix                | 3 ++-
 pkgs/by-name/bl/bloodhound/package.nix                      | 3 ++-
 pkgs/by-name/bl/bluemail/package.nix                        | 4 ++--
 pkgs/by-name/br/brave/make-brave.nix                        | 4 ++--
 pkgs/by-name/bu/burpsuite/package.nix                       | 2 +-
 pkgs/by-name/by/byzanz/package.nix                          | 4 ++--
 pkgs/by-name/ce/cef-binary/package.nix                      | 3 ++-
 pkgs/by-name/ce/celestegame/package.nix                     | 2 +-
 pkgs/by-name/ci/cinnamon/package.nix                        | 4 ++--
 pkgs/by-name/ci/ciscoPacketTracer8/package.nix              | 3 ++-
 pkgs/by-name/cl/clutter/package.nix                         | 4 ++--
 pkgs/by-name/co/cogl/package.nix                            | 3 ++-
 pkgs/by-name/da/davinci-resolve/package.nix                 | 3 ++-
 pkgs/by-name/de/deezer-enhanced/package.nix                 | 5 +++--
 pkgs/by-name/e1/e16/package.nix                             | 4 ++--
 pkgs/by-name/el/electron-fiddle/package.nix                 | 2 +-
 pkgs/by-name/ex/exodus/package.nix                          | 3 ++-
 pkgs/by-name/fa/fastcompmgr/package.nix                     | 3 ++-
 pkgs/by-name/fe/feishu/package.nix                          | 6 +++---
 pkgs/by-name/fi/find-cursor/package.nix                     | 4 ++--
 pkgs/by-name/fr/freerdp/package.nix                         | 4 ++--
 pkgs/by-name/ga/gamescope/package.nix                       | 3 ++-
 pkgs/by-name/gi/github-desktop/package.nix                  | 4 ++--
 pkgs/by-name/gi/gitkraken/package.nix                       | 4 ++--
 pkgs/by-name/go/google-chrome/package.nix                   | 4 ++--
 pkgs/by-name/gp/gpu-screen-recorder/package.nix             | 4 ++--
 pkgs/by-name/gr/grayjay/package.nix                         | 3 ++-
 pkgs/by-name/he/hey-mail/package.nix                        | 3 ++-
 pkgs/by-name/ho/houdini/package.nix                         | 2 +-
 pkgs/by-name/hy/hyper/package.nix                           | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                           | 4 ++--
 pkgs/by-name/ma/magpie/package.nix                          | 4 ++--
 pkgs/by-name/ma/mailspring/linux.nix                        | 3 ++-
 pkgs/by-name/ma/mathematica/generic.nix                     | 3 ++-
 pkgs/by-name/me/metacity/package.nix                        | 3 ++-
 pkgs/by-name/mi/microsoft-edge/package.nix                  | 4 ++--
 pkgs/by-name/mo/mongodb-compass/package.nix                 | 3 ++-
 pkgs/by-name/mu/muffin/package.nix                          | 4 ++--
 pkgs/by-name/mu/mullvad-vpn/package.nix                     | 3 ++-
 pkgs/by-name/mu/multiviewer-for-f1/package.nix              | 3 ++-
 pkgs/by-name/mu/mutter/package.nix                          | 4 ++--
 pkgs/by-name/mu/mutter46/package.nix                        | 4 ++--
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix          | 3 ++-
 pkgs/by-name/no/nordpass/package.nix                        | 3 ++-
 pkgs/by-name/nx/nx-libs/package.nix                         | 3 ++-
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix       | 3 ++-
 pkgs/by-name/pc/pcloud/package.nix                          | 4 ++--
 pkgs/by-name/pe/pencil/package.nix                          | 3 ++-
 pkgs/by-name/pi/pixinsight/package.nix                      | 3 ++-
 pkgs/by-name/pl/planetary_annihilation/package.nix          | 3 ++-
 pkgs/by-name/pl/plasticity/package.nix                      | 3 ++-
 pkgs/by-name/pl/plex-desktop/package.nix                    | 3 ++-
 pkgs/by-name/pl/plex-htpc/package.nix                       | 3 ++-
 pkgs/by-name/po/polar-bookshelf/package.nix                 | 4 ++--
 pkgs/by-name/po/polar-bookshelf1/package.nix                | 4 ++--
 pkgs/by-name/po/positron-bin/package.nix                    | 4 ++--
 pkgs/by-name/po/postman/linux.nix                           | 4 ++--
 pkgs/by-name/pr/premid/package.nix                          | 6 +++---
 pkgs/by-name/pu/pulsar/package.nix                          | 3 ++-
 pkgs/by-name/qq/qq/package.nix                              | 4 ++--
 pkgs/by-name/qq/qqmusic/package.nix                         | 3 ++-
 pkgs/by-name/re/react-native-debugger/package.nix           | 3 ++-
 pkgs/by-name/ro/roam-research/linux.nix                     | 4 ++--
 pkgs/by-name/sa/saleae-logic-2/package.nix                  | 2 +-
 pkgs/by-name/si/sidequest/package.nix                       | 3 ++-
 pkgs/by-name/si/signal-desktop-bin/generic.nix              | 4 ++--
 pkgs/by-name/sk/skippy-xd/package.nix                       | 4 ++--
 pkgs/by-name/sl/slack/linux.nix                             | 3 ++-
 pkgs/by-name/sn/snapmaker-luban/package.nix                 | 6 +++---
 pkgs/by-name/sp/spotify/linux.nix                           | 3 ++-
 pkgs/by-name/st/staruml/package.nix                         | 3 ++-
 pkgs/by-name/st/stm32cubemx/package.nix                     | 2 +-
 pkgs/by-name/ta/tana/package.nix                            | 4 ++--
 pkgs/by-name/te/teamspeak6-client/package.nix               | 3 ++-
 pkgs/by-name/te/tetrd/package.nix                           | 3 ++-
 pkgs/by-name/ti/tidal-hifi/package.nix                      | 4 ++--
 pkgs/by-name/ti/tigervnc/package.nix                        | 3 ++-
 pkgs/by-name/ti/tint2/package.nix                           | 4 ++--
 pkgs/by-name/to/todesk/package.nix                          | 4 ++--
 pkgs/by-name/ty/typora/package.nix                          | 2 +-
 pkgs/by-name/un/unityhub/package.nix                        | 2 +-
 pkgs/by-name/up/upwork/package.nix                          | 4 ++--
 pkgs/by-name/vi/viber/package.nix                           | 3 ++-
 pkgs/by-name/vi/vivaldi/package.nix                         | 4 ++--
 pkgs/by-name/vk/vk-messenger/package.nix                    | 3 ++-
 pkgs/by-name/vm/vmware-workstation/package.nix              | 3 ++-
 pkgs/by-name/wa/waveterm/package.nix                        | 4 ++--
 pkgs/by-name/we/webex/package.nix                           | 4 ++--
 pkgs/by-name/we/wechat-uos/package.nix                      | 3 ++-
 pkgs/by-name/we/wemeet/package.nix                          | 5 +++--
 pkgs/by-name/wp/wpsoffice-cn/package.nix                    | 3 ++-
 pkgs/by-name/wp/wpsoffice/package.nix                       | 3 ++-
 pkgs/by-name/x1/x11vnc/package.nix                          | 3 ++-
 pkgs/by-name/xf/xfdashboard/package.nix                     | 4 ++--
 pkgs/by-name/xf/xfwm4/package.nix                           | 4 ++--
 pkgs/by-name/xm/xmind/package.nix                           | 3 ++-
 pkgs/by-name/xp/xpipe/package.nix                           | 4 ++--
 pkgs/by-name/xp/xpra/package.nix                            | 3 ++-
 pkgs/by-name/xu/xunlei-uos/package.nix                      | 4 ++--
 pkgs/by-name/xw/xwinmosaic/package.nix                      | 4 ++--
 pkgs/by-name/zo/zoom-us/package.nix                         | 2 +-
 pkgs/by-name/zo/zotero-beta/package.nix                     | 3 ++-
 pkgs/by-name/zo/zotero/linux.nix                            | 3 ++-
 pkgs/desktops/enlightenment/efl/default.nix                 | 3 ++-
 pkgs/desktops/lumina/lumina/default.nix                     | 3 ++-
 pkgs/desktops/lxqt/lxqt-panel/default.nix                   | 4 ++--
 pkgs/desktops/mate/marco/default.nix                        | 4 ++--
 pkgs/development/compilers/jetbrains-jdk/17.nix             | 4 ++--
 pkgs/development/compilers/jetbrains-jdk/default.nix        | 4 ++--
 pkgs/development/compilers/jetbrains-jdk/jcef.nix           | 4 ++--
 pkgs/development/cuda-modules/packages/nsight_systems.nix   | 3 ++-
 pkgs/development/interpreters/python/conda/default.nix      | 2 +-
 pkgs/development/libraries/gstreamer/good/default.nix       | 3 ++-
 pkgs/development/libraries/gtk/2.x.nix                      | 4 ++--
 pkgs/development/libraries/gtk/3.x.nix                      | 3 ++-
 pkgs/development/libraries/gtk/4.x.nix                      | 3 ++-
 pkgs/development/libraries/intel-oneapi/base.nix            | 5 +++--
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix     | 4 ++--
 .../libraries/qt-6/modules/qtwebengine/default.nix          | 3 ++-
 pkgs/development/mobile/androidenv/emulator.nix             | 2 +-
 pkgs/development/tools/electron/binary/generic.nix          | 3 ++-
 pkgs/development/tools/nwjs/default.nix                     | 3 ++-
 pkgs/development/tools/replay-io/default.nix                | 4 ++--
 pkgs/development/web/playwright/chromium-headless-shell.nix | 4 ++--
 pkgs/development/web/playwright/chromium.nix                | 3 ++-
 pkgs/kde/gear/krfb/default.nix                              | 4 ++--
 pkgs/os-specific/linux/conky/default.nix                    | 6 +++---
 pkgs/tools/admin/turbovnc/default.nix                       | 3 ++-
 pkgs/tools/security/keybase/gui.nix                         | 3 ++-
 149 files changed, 294 insertions(+), 222 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 838362f5fa85..d4493842ec1a 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -46,7 +46,7 @@
   libxkbfile,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -181,7 +181,7 @@ let
             libxkbfile
             libxcomposite
             libxcursor
-            libXdamage
+            libxdamage
             libXfixes
             libGL
             libdrm
diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 381ae127e8d6..bdeef43960ee 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -17,6 +17,7 @@
   nss,
   nspr,
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   libxkbfile,
@@ -118,7 +119,7 @@ stdenv.mkDerivation (
             libxkbcommon
             libx11
             libxcomposite
-            xorg.libXdamage
+            libxdamage
             libxcb
             xorg.libXext
             xorg.libXfixes
diff --git a/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix b/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
index bdde242eae78..8c42c4bc91b8 100644
--- a/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/coretoppings/default.nix
@@ -11,7 +11,7 @@
   wf-recorder,
   libdbusmenu,
   playerctl,
-  xorg,
+  libxdamage,
   xrandr,
   xinput,
   iio-sensor-proxy,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     playerctl
     xrandr
     xinput
-    xorg.libXdamage
+    libxdamage
     iio-sensor-proxy
     inotify-tools
     bluez
diff --git a/pkgs/applications/networking/browsers/chromium/common.nix b/pkgs/applications/networking/browsers/chromium/common.nix
index 3e7133398dfc..ca98f57f1db7 100644
--- a/pkgs/applications/networking/browsers/chromium/common.nix
+++ b/pkgs/applications/networking/browsers/chromium/common.nix
@@ -70,7 +70,7 @@
   pciutils,
   protobuf,
   speechd-minimal,
-  libXdamage,
+  libxdamage,
   at-spi2-core,
   pipewire,
   libva,
@@ -367,7 +367,7 @@ let
       pciutils
       protobuf
       speechd-minimal
-      libXdamage
+      libxdamage
       at-spi2-core
       pipewire
       libva
@@ -428,7 +428,7 @@ let
       pciutils
       protobuf
       speechd-minimal
-      libXdamage
+      libxdamage
       at-spi2-core
       pipewire
       libva
diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index ce6c6f2fda23..e16c87a42d6b 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -60,7 +60,7 @@ buildFHSEnv {
       libsm
       libx11
       libxcomposite
-      xorg.libXdamage
+      libxdamage
       xorg.libXext
       xorg.libXfixes
       xorg.libXrender
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 8e73ad125483..9789894ac06b 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -36,7 +36,7 @@
   libXScrnSaver,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -116,7 +116,7 @@ stdenv.mkDerivation (finalAttrs: {
     cups
     libdrm
     libuuid
-    libXdamage
+    libxdamage
     libx11
     libXScrnSaver
     libXtst
@@ -159,7 +159,7 @@ stdenv.mkDerivation (finalAttrs: {
       libuuid
       libva
       libxcursor
-      libXdamage
+      libxdamage
       libXext
       libXfixes
       libXi
diff --git a/pkgs/applications/networking/instant-messengers/franz/generic.nix b/pkgs/applications/networking/instant-messengers/franz/generic.nix
index ff49e71e2436..ff3d4144c6a7 100644
--- a/pkgs/applications/networking/instant-messengers/franz/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/franz/generic.nix
@@ -6,6 +6,7 @@
   autoPatchelfHook,
   dpkg,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -73,7 +74,7 @@ stdenv.mkDerivation (
     buildInputs = extraBuildInputs ++ [
       xorg.libXi
       libxcursor
-      xorg.libXdamage
+      libxdamage
       xorg.libXrandr
       libxcomposite
       xorg.libXext
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index def62439a348..9d5bf433da9e 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -16,7 +16,7 @@
   libx11,
   libXtst,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXext,
   libXrender,
   libXrandr,
@@ -83,7 +83,7 @@ stdenv.mkDerivation {
     libx11
     libXtst
     libxcomposite
-    libXdamage
+    libxdamage
     libXext
     libXrender
     libXrandr
diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index 9f21ab5959c6..80c1a6bb7dcd 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -12,7 +12,7 @@
   libXrandr,
   libx11,
   libXext,
-  libXdamage,
+  libxdamage,
   libXtst,
   libsm,
   libXfixes,
@@ -130,7 +130,7 @@ mkDerivation rec {
         libXrandr
         libx11
         libXext
-        libXdamage
+        libxdamage
         libXtst
         libsm
         libXfixes
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index 76545ef56dad..a4f5086cd367 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -8,7 +8,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXi,
   libXrandr,
@@ -50,7 +50,7 @@ let
       libx11
       libxcomposite
       libxcursor
-      libXdamage
+      libxdamage
       libXext
       libXi
       libXrandr
diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
index 0fa5931a7987..663ad3f19a88 100644
--- a/pkgs/applications/video/streamlink-twitch-gui/bin.nix
+++ b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
@@ -25,6 +25,7 @@
   nss,
   nspr,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -80,7 +81,7 @@ stdenv.mkDerivation rec {
     libxcb
     libxcomposite
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index e09cc9c5faa7..f0ddda2009ee 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -160,7 +160,7 @@ rec {
         gdk-pixbuf
 
         xorg.libXinerama
-        xorg.libXdamage
+        libxdamage
         libxcursor
         xorg.libXrender
         xorg.libXScrnSaver
diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 5479efab8129..afadba8212f0 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -94,6 +94,7 @@ in
   onnxruntime,
   pango,
   xorg,
+  libxdamage,
   libxcursor,
   libx11,
   xorgproto,
@@ -564,7 +565,7 @@ buildStdenv.mkDerivation {
       pango
       libx11
       libxcursor
-      xorg.libXdamage
+      libxdamage
       xorg.libXext
       xorg.libXft
       xorg.libXi
diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
index a8d336addfa6..d49e14163fad 100644
--- a/pkgs/by-name/_1/_1password-gui/linux.nix
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -20,7 +20,7 @@
   gtk3,
   libx11,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXrandr,
@@ -84,7 +84,7 @@ stdenv.mkDerivation {
           gtk3
           libx11
           libxcomposite
-          libXdamage
+          libxdamage
           libXext
           libXfixes
           libXrandr
diff --git a/pkgs/by-name/ai/airtame/package.nix b/pkgs/by-name/ai/airtame/package.nix
index 704a85c5c838..7691cfa0b236 100644
--- a/pkgs/by-name/ai/airtame/package.nix
+++ b/pkgs/by-name/ai/airtame/package.nix
@@ -24,6 +24,7 @@
   vulkan-loader,
   curlWithGnuTls,
   xorg,
+  libxdamage,
   libxcomposite,
   lib,
   libnotify,
@@ -33,7 +34,7 @@
 }:
 let
   xorgDeps = [
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     libxcomposite
diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
index e30ad57876de..d0b290710d29 100644
--- a/pkgs/by-name/an/animeko/package.nix
+++ b/pkgs/by-name/an/animeko/package.nix
@@ -80,7 +80,7 @@
   thrift,
   libGL,
   libx11,
-  libXdamage,
+  libxdamage,
   nss,
   nspr,
 }:
@@ -231,7 +231,7 @@ stdenv.mkDerivation (finalAttrs: {
     nspr
     libGL
     libx11
-    libXdamage
+    libxdamage
   ];
 
   dontWrapQtApps = true;
diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index 22ee2359243b..6dc274c14c07 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -18,6 +18,7 @@
   libGL,
   pango,
   xorg,
+  libxdamage,
   libx11,
   libsm,
   libice,
@@ -71,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb
     libxkbfile
     libx11
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/by-name/ap/appgate-sdp/package.nix b/pkgs/by-name/ap/appgate-sdp/package.nix
index 5cb2fe947f46..bc1d382beb7f 100644
--- a/pkgs/by-name/ap/appgate-sdp/package.nix
+++ b/pkgs/by-name/ap/appgate-sdp/package.nix
@@ -37,6 +37,7 @@
   systemd,
   xdg-utils,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -78,7 +79,7 @@ let
     xorg.libXScrnSaver
     libxcomposite
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/by-name/av/avocode/package.nix b/pkgs/by-name/av/avocode/package.nix
index 612949c64703..fe31a9dce511 100644
--- a/pkgs/by-name/av/avocode/package.nix
+++ b/pkgs/by-name/av/avocode/package.nix
@@ -22,6 +22,7 @@
   udev,
   adwaita-icon-theme,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -71,7 +72,7 @@ stdenv.mkDerivation rec {
     libxkbcommon
     xorg.libXi
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXrandr
     libxcomposite
     xorg.libXext
diff --git a/pkgs/by-name/az/azuredatastudio/package.nix b/pkgs/by-name/az/azuredatastudio/package.nix
index acd6f8c5d7ad..ef09069e8805 100644
--- a/pkgs/by-name/az/azuredatastudio/package.nix
+++ b/pkgs/by-name/az/azuredatastudio/package.nix
@@ -30,6 +30,7 @@
   systemd,
   wrapGAppsHook3,
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   libxshmfence,
@@ -172,7 +173,7 @@ stdenv.mkDerivation rec {
       libx11
       libxcb
       libxcomposite
-      xorg.libXdamage
+      libxdamage
       xorg.libXext
       xorg.libXfixes
       xorg.libXrandr
diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index 774a61959e25..cc33a8c26ecb 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -21,6 +21,7 @@
   nss,
   nspr,
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   libxcb,
@@ -70,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     (lib.getLib stdenv.cc.cc)
     libx11
     libxcomposite
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXrandr
diff --git a/pkgs/by-name/bl/bloodhound/package.nix b/pkgs/by-name/bl/bloodhound/package.nix
index 0c358cc61b2f..540732029eb1 100644
--- a/pkgs/by-name/bl/bloodhound/package.nix
+++ b/pkgs/by-name/bl/bloodhound/package.nix
@@ -34,6 +34,7 @@
   unzip,
   xdg-utils,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -81,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXScrnSaver
     libxcomposite
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/by-name/bl/bluemail/package.nix b/pkgs/by-name/bl/bluemail/package.nix
index d8e70610d742..b131da910a02 100644
--- a/pkgs/by-name/bl/bluemail/package.nix
+++ b/pkgs/by-name/bl/bluemail/package.nix
@@ -9,7 +9,7 @@
   gtk3,
   alsa-lib,
   nss,
-  libXdamage,
+  libxdamage,
   libdrm,
   libgbm,
   libxshmfence,
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
     gtk3
     alsa-lib
     nss
-    libXdamage
+    libxdamage
     libdrm
     libgbm
     libxshmfence
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 67120bde71b3..0326efd60dca 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -25,7 +25,7 @@
   libXScrnSaver,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -116,7 +116,7 @@ let
     libXScrnSaver
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index de1574bfdc8f..d339cbda163e 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -79,7 +79,7 @@ buildFHSEnv {
       libx11
       libxcb
       libxcomposite
-      xorg.libXdamage
+      libxdamage
       xorg.libXext
       xorg.libXfixes
       xorg.libXrandr
diff --git a/pkgs/by-name/by/byzanz/package.nix b/pkgs/by-name/by/byzanz/package.nix
index f124dda04f77..a40f53ee2e59 100644
--- a/pkgs/by-name/by/byzanz/package.nix
+++ b/pkgs/by-name/by/byzanz/package.nix
@@ -13,7 +13,7 @@
   libtool,
   pkg-config,
   which,
-  xorg,
+  libxdamage,
   xwininfo,
 }:
 
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
     cairo
     gtk3
     xwininfo
-    xorg.libXdamage
+    libxdamage
   ]
   ++ (with gst_all_1; [
     gstreamer
diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index 83e03baa9da3..d6bf2527a790 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -22,6 +22,7 @@
   udev,
   systemdLibs,
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   libxshmfence,
@@ -62,7 +63,7 @@ let
     libxcb
     libx11
     libxcomposite
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXrandr
diff --git a/pkgs/by-name/ce/celestegame/package.nix b/pkgs/by-name/ce/celestegame/package.nix
index 4e741c5406f6..1f3f8f6cf271 100644
--- a/pkgs/by-name/ce/celestegame/package.nix
+++ b/pkgs/by-name/ce/celestegame/package.nix
@@ -134,7 +134,7 @@ buildFHSEnv {
       vulkan-loader
       libx11
       libxcomposite
-      xorg.libXdamage
+      libxdamage
       xorg.libXfixes
       xorg.libXext
       libxcb
diff --git a/pkgs/by-name/ci/cinnamon/package.nix b/pkgs/by-name/ci/cinnamon/package.nix
index 058fb39eff7f..d9769300e661 100644
--- a/pkgs/by-name/ci/cinnamon/package.nix
+++ b/pkgs/by-name/ci/cinnamon/package.nix
@@ -23,7 +23,7 @@
   libsecret,
   libstartup_notification,
   libXtst,
-  libXdamage,
+  libxdamage,
   libgbm,
   muffin,
   networkmanager,
@@ -108,7 +108,7 @@ stdenv.mkDerivation rec {
     libsecret
     libstartup_notification
     libXtst
-    libXdamage
+    libxdamage
     libgbm
     muffin
     networkmanager
diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
index 3131cb313320..f4a333193ded 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
@@ -21,6 +21,7 @@
   nss,
   wayland,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -89,7 +90,7 @@ let
       xorg.libXScrnSaver
       libxcomposite
       libxcursor
-      xorg.libXdamage
+      libxdamage
       xorg.libXext
       xorg.libXfixes
       xorg.libXi
diff --git a/pkgs/by-name/cl/clutter/package.nix b/pkgs/by-name/cl/clutter/package.nix
index a6eb4a7bb363..99bf09fafdbe 100644
--- a/pkgs/by-name/cl/clutter/package.nix
+++ b/pkgs/by-name/cl/clutter/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libXext,
   libXfixes,
-  libXdamage,
+  libxdamage,
   libxcomposite,
   libXi,
   libxcb,
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
     libGLU
     libXext
     libXfixes
-    libXdamage
+    libxdamage
     libxcomposite
     libXi
     libxcb
diff --git a/pkgs/by-name/co/cogl/package.nix b/pkgs/by-name/co/cogl/package.nix
index 91ebf4a7aaa5..68065a6f6b0d 100644
--- a/pkgs/by-name/co/cogl/package.nix
+++ b/pkgs/by-name/co/cogl/package.nix
@@ -7,6 +7,7 @@
   glib,
   gdk-pixbuf,
   xorg,
+  libxdamage,
   libxcomposite,
   libintl,
   pangoSupport ? true,
@@ -91,7 +92,7 @@ stdenv.mkDerivation rec {
     xorg.libXrandr
     xorg.libXfixes
     libxcomposite
-    xorg.libXdamage
+    libxdamage
   ]
   ++ lib.optionals gstreamerSupport [
     gst_all_1.gstreamer
diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 0e994dd2a415..e437b5d6ae3d 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -10,6 +10,7 @@
   dbus,
   libGLU,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -232,7 +233,7 @@ buildFHSEnv {
       libx11
       libxcomposite
       libxcursor
-      xorg.libXdamage
+      libxdamage
       xorg.libXext
       xorg.libXfixes
       xorg.libXi
diff --git a/pkgs/by-name/de/deezer-enhanced/package.nix b/pkgs/by-name/de/deezer-enhanced/package.nix
index d09bee879e33..4e87ea1d8ff4 100644
--- a/pkgs/by-name/de/deezer-enhanced/package.nix
+++ b/pkgs/by-name/de/deezer-enhanced/package.nix
@@ -10,6 +10,7 @@
 
   ### Libs
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   libxcb,
@@ -52,7 +53,7 @@ stdenvNoCC.mkDerivation rec {
     ### Xorg libs
     libx11
     libxcomposite
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXrandr
@@ -95,7 +96,7 @@ stdenvNoCC.mkDerivation rec {
           ### Xorg libs
           libx11
           libxcomposite
-          xorg.libXdamage
+          libxdamage
           xorg.libXext
           xorg.libXfixes
           xorg.libXrandr
diff --git a/pkgs/by-name/e1/e16/package.nix b/pkgs/by-name/e1/e16/package.nix
index 4bcc8572065c..dea8e51f11a7 100644
--- a/pkgs/by-name/e1/e16/package.nix
+++ b/pkgs/by-name/e1/e16/package.nix
@@ -7,7 +7,7 @@
   imlib2,
   libsm,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXft,
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     imlib2
     libsm
     libxcomposite
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXft
diff --git a/pkgs/by-name/el/electron-fiddle/package.nix b/pkgs/by-name/el/electron-fiddle/package.nix
index 07be9704f2f8..c6c6c5ef48da 100644
--- a/pkgs/by-name/el/electron-fiddle/package.nix
+++ b/pkgs/by-name/el/electron-fiddle/package.nix
@@ -131,7 +131,7 @@ buildFHSEnv {
       pango
       libx11
       libxcomposite
-      xorg.libXdamage
+      libxdamage
       xorg.libXext
       xorg.libXfixes
       xorg.libXrandr
diff --git a/pkgs/by-name/ex/exodus/package.nix b/pkgs/by-name/ex/exodus/package.nix
index d653faa71dda..96ed79c0e087 100644
--- a/pkgs/by-name/ex/exodus/package.nix
+++ b/pkgs/by-name/ex/exodus/package.nix
@@ -13,6 +13,7 @@
   cairo,
   gdk-pixbuf,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -71,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
         libxcb
         libxcomposite
         libxcursor
-        xorg.libXdamage
+        libxdamage
         xorg.libXext
         xorg.libXfixes
         xorg.libXi
diff --git a/pkgs/by-name/fa/fastcompmgr/package.nix b/pkgs/by-name/fa/fastcompmgr/package.nix
index eed5459d84ea..a8e7e60a0634 100644
--- a/pkgs/by-name/fa/fastcompmgr/package.nix
+++ b/pkgs/by-name/fa/fastcompmgr/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   pkgs,
@@ -23,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxcomposite
-    xorg.libXdamage
+    libxdamage
     xorg.libXfixes
     xorg.libXrender
   ];
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index 4b4cf49f13a6..bcba882be00b 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -24,7 +24,7 @@
   libXScrnSaver,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -99,7 +99,7 @@ let
     libXScrnSaver
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
@@ -152,7 +152,7 @@ stdenv.mkDerivation {
     # for autopatchelf
     alsa-lib
     cups
-    libXdamage
+    libxdamage
     libXtst
     libdrm
     libgcrypt
diff --git a/pkgs/by-name/fi/find-cursor/package.nix b/pkgs/by-name/fi/find-cursor/package.nix
index 582475b313cd..ebc3b641fef0 100644
--- a/pkgs/by-name/fi/find-cursor/package.nix
+++ b/pkgs/by-name/fi/find-cursor/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXdamage,
+  libxdamage,
   libXrender,
   libxcomposite,
   libXext,
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     libx11
-    libXdamage
+    libxdamage
     libXrender
     libxcomposite
     libXext
diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index fc26bffbceb5..02f610487fd9 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -21,7 +21,7 @@
   zlib,
   libx11,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXdmcp,
   libXext,
   libXi,
@@ -119,7 +119,7 @@ stdenv.mkDerivation (finalAttrs: {
     icu
     libx11
     libxcursor
-    libXdamage
+    libxdamage
     libXdmcp
     libXext
     libXi
diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 7e9132c8994c..0bd7673025fe 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -9,6 +9,7 @@
   ninja,
   cmake,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -149,7 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
       # gamescope uses a custom wlroots branch
       libxcomposite
       libxcursor
-      xorg.libXdamage
+      libxdamage
       xorg.libXext
       xorg.libXi
       xorg.libXmu
diff --git a/pkgs/by-name/gi/github-desktop/package.nix b/pkgs/by-name/gi/github-desktop/package.nix
index f76a30656619..3ac3f6182756 100644
--- a/pkgs/by-name/gi/github-desktop/package.nix
+++ b/pkgs/by-name/gi/github-desktop/package.nix
@@ -10,7 +10,7 @@
   curl,
   nss,
   nspr,
-  xorg,
+  libxdamage,
   libx11,
   libdrm,
   alsa-lib,
@@ -54,7 +54,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   buildInputs = [
     gnome-keyring
-    xorg.libXdamage
+    libxdamage
     libx11
     libsecret
     git
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 558f7407ffd1..040f33644c97 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -30,7 +30,7 @@
   libXScrnSaver,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -126,7 +126,7 @@ let
       expat
       gdk-pixbuf
       dbus
-      libXdamage
+      libxdamage
       libXrandr
       atk
       pango
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 5b0163612651..d240a3c05999 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -29,7 +29,7 @@
   libxcb,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -134,7 +134,7 @@ let
     libxcb
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index 6cb123848294..2ff7c78de70a 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -18,7 +18,7 @@
   libdrm,
   libva,
   libglvnd,
-  libXdamage,
+  libxdamage,
   libXi,
   libXrandr,
   libXfixes,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     vulkan-headers
     libdrm
     libva
-    libXdamage
+    libxdamage
     libXi
     libXrandr
     libXfixes
diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 82c671322442..45c9ad705d7f 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -8,6 +8,7 @@
   icu,
   openssl,
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   libxcb,
@@ -159,7 +160,7 @@ buildDotnetModule (finalAttrs: {
     libz
 
     libxcomposite
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXrandr
diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
index 21b03836d0f8..f44170d6fd3e 100644
--- a/pkgs/by-name/he/hey-mail/package.nix
+++ b/pkgs/by-name/he/hey-mail/package.nix
@@ -31,6 +31,7 @@
   pango,
   cairo,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -70,7 +71,7 @@ let
     libx11
     libxcomposite
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index 2d72715dbd0b..301d679a47f3 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -54,7 +54,7 @@ buildFHSEnv {
       xorg.libXfixes
       xorg.libXrender
       libxcomposite
-      xorg.libXdamage
+      libxdamage
       xorg.libXtst
       libxcb
       xorg.libXScrnSaver
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index 75869c04bb44..3c4cbb4c23f8 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -14,7 +14,7 @@
   dbus,
   libXi,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXrandr,
   libxcomposite,
   libXext,
@@ -54,7 +54,7 @@ let
     dbus
     libXi
     libxcursor
-    libXdamage
+    libxdamage
     libXrandr
     libxcomposite
     libXext
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index 8c8519b3133a..8ef0a89696c1 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -18,7 +18,7 @@
   libsm,
   libx11,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXdmcp,
   libXext,
   libXfixes,
@@ -75,7 +75,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     libsm
     libx11
     libxcomposite
-    libXdamage
+    libxdamage
     libXdmcp
     libXext
     libXfixes
diff --git a/pkgs/by-name/ma/magpie/package.nix b/pkgs/by-name/ma/magpie/package.nix
index a63fd4dfff81..b34a4fd05d0a 100644
--- a/pkgs/by-name/ma/magpie/package.nix
+++ b/pkgs/by-name/ma/magpie/package.nix
@@ -20,7 +20,7 @@
   xkeyboard_config,
   libxcvt,
   libxkbfile,
-  libXdamage,
+  libxdamage,
   libxkbcommon,
   libXtst,
   libinput,
@@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     libwacom
     libxkbcommon
     libxkbfile
-    libXdamage
+    libxdamage
     colord
     lcms2
     pango
diff --git a/pkgs/by-name/ma/mailspring/linux.nix b/pkgs/by-name/ma/mailspring/linux.nix
index 23d5dc066f4d..96b25cec1b21 100644
--- a/pkgs/by-name/ma/mailspring/linux.nix
+++ b/pkgs/by-name/ma/mailspring/linux.nix
@@ -19,6 +19,7 @@
   openssl,
   udev,
   xorg,
+  libxdamage,
   libxshmfence,
   libxkbfile,
   libgbm,
@@ -49,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsecret
     nss
     libxkbfile
-    xorg.libXdamage
+    libxdamage
     xorg.libXScrnSaver
     xorg.libXtst
     libxshmfence
diff --git a/pkgs/by-name/ma/mathematica/generic.nix b/pkgs/by-name/ma/mathematica/generic.nix
index ea74ee34092f..280487093004 100644
--- a/pkgs/by-name/ma/mathematica/generic.nix
+++ b/pkgs/by-name/ma/mathematica/generic.nix
@@ -46,6 +46,7 @@
   xcbutilkeysyms,
   xkeyboard_config,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -127,7 +128,7 @@ stdenv.mkDerivation {
     xorg.libXScrnSaver
     libxcomposite
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/by-name/me/metacity/package.nix b/pkgs/by-name/me/metacity/package.nix
index 8a1e29f71efb..436c33fe669c 100644
--- a/pkgs/by-name/me/metacity/package.nix
+++ b/pkgs/by-name/me/metacity/package.nix
@@ -8,6 +8,7 @@
   gsettings-desktop-schemas,
   gtk3,
   xorg,
+  libxdamage,
   libx11,
   libcanberra-gtk3,
   libgtop,
@@ -36,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     xorg.libXres
     xorg.libXpresent
-    xorg.libXdamage
+    libxdamage
     libx11
     glib
     gsettings-desktop-schemas
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index ce561857812e..d2a50f22e3bb 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -29,7 +29,7 @@
   libxcb,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -126,7 +126,7 @@ let
     libxcb
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index 9c3754ae7847..05e4e39d0e37 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -9,6 +9,7 @@
   runtimeShell,
   gtk3,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -99,7 +100,7 @@ let
     xorg.libXScrnSaver
     libxcomposite
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/by-name/mu/muffin/package.nix b/pkgs/by-name/mu/muffin/package.nix
index 3222e693173f..326a3e3b333d 100644
--- a/pkgs/by-name/mu/muffin/package.nix
+++ b/pkgs/by-name/mu/muffin/package.nix
@@ -22,7 +22,7 @@
   libstartup_notification,
   libwacom,
   libxcvt,
-  libXdamage,
+  libxdamage,
   libxkbcommon,
   libXtst,
   mesa-gl-headers,
@@ -92,7 +92,7 @@ stdenv.mkDerivation rec {
     libstartup_notification
     libwacom
     libxcvt
-    libXdamage
+    libxdamage
     libxkbcommon
     pipewire
     udev
diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 92105b2d659c..1a6b959338df 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -21,6 +21,7 @@
   libGL,
   wayland,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -58,7 +59,7 @@ let
     xorg.libXScrnSaver
     libxcomposite
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index a69859cd4abf..10151e25ccd9 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -22,6 +22,7 @@
   nss,
   pango,
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   libxcb,
@@ -64,7 +65,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcb
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXrandr
diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index 84d30e9176df..c0f67f0676f5 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -22,7 +22,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -164,7 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/mu/mutter46/package.nix b/pkgs/by-name/mu/mutter46/package.nix
index 70c20492cd0f..ec5c15169dc8 100644
--- a/pkgs/by-name/mu/mutter46/package.nix
+++ b/pkgs/by-name/mu/mutter46/package.nix
@@ -19,7 +19,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -154,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index e90622d5c894..32c3878fa982 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -9,6 +9,7 @@
   nss,
   cairo,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -96,7 +97,7 @@ let
       libglvnd
       libx11
       libxcomposite
-      xorg.libXdamage
+      libxdamage
       xorg.libXrandr
       xorg.libXfixes
       libxcursor
diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index a9c326e91ef3..19c0e456f218 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -83,7 +84,7 @@ let
     libxcb
     libxcomposite
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/by-name/nx/nx-libs/package.nix b/pkgs/by-name/nx/nx-libs/package.nix
index 13d08658ae2e..f779a551ab43 100644
--- a/pkgs/by-name/nx/nx-libs/package.nix
+++ b/pkgs/by-name/nx/nx-libs/package.nix
@@ -12,6 +12,7 @@
   pkg-config,
   which,
   xorg,
+  libxdamage,
   libxcomposite,
   font-util,
   xkbcomp,
@@ -53,7 +54,7 @@ stdenv.mkDerivation rec {
     libxml2
     font-util
     libxcomposite
-    xorg.libXdamage
+    libxdamage
     xorg.libXdmcp
     xorg.libXext
     xorg.libXfont2
diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index 9419395dbbd2..b5ab05d7d5ce 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -36,6 +36,7 @@
   wrapGAppsHook3,
   xkeyboard_config,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -114,7 +115,7 @@ let
       libxcb
       libxcomposite
       libxcursor
-      xorg.libXdamage
+      libxdamage
       xorg.libXext
       xorg.libXfixes
       xorg.libXi
diff --git a/pkgs/by-name/pc/pcloud/package.nix b/pkgs/by-name/pc/pcloud/package.nix
index 0f0f637c8f12..62199f8631e3 100644
--- a/pkgs/by-name/pc/pcloud/package.nix
+++ b/pkgs/by-name/pc/pcloud/package.nix
@@ -32,7 +32,7 @@
   gsettings-desktop-schemas,
   gtk3,
   libdbusmenu-gtk2,
-  libXdamage,
+  libxdamage,
   nss,
   udev,
 }:
@@ -73,7 +73,7 @@ stdenv.mkDerivation {
     fuse
     gtk3
     libdbusmenu-gtk2
-    libXdamage
+    libxdamage
     nss
     udev
   ];
diff --git a/pkgs/by-name/pe/pencil/package.nix b/pkgs/by-name/pe/pencil/package.nix
index 41048c3cedb7..6d72cb7467d8 100644
--- a/pkgs/by-name/pe/pencil/package.nix
+++ b/pkgs/by-name/pe/pencil/package.nix
@@ -24,6 +24,7 @@
   nss,
   pango,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -56,7 +57,7 @@ let
     xorg.libXScrnSaver
     libxcomposite
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
index a85a1484e0ea..64e038f13cc8 100644
--- a/pkgs/by-name/pi/pixinsight/package.nix
+++ b/pkgs/by-name/pi/pixinsight/package.nix
@@ -28,6 +28,7 @@
   libxkbcommon,
   libxcb,
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   xrandr,
@@ -155,7 +156,7 @@ let
         libxkbcommon
         libxcb
         libx11
-        xorg.libXdamage
+        libxdamage
         xrandr
         xorg.libXtst
         libxcomposite
diff --git a/pkgs/by-name/pl/planetary_annihilation/package.nix b/pkgs/by-name/pl/planetary_annihilation/package.nix
index 6026df849ffd..a9b0a733afdb 100644
--- a/pkgs/by-name/pl/planetary_annihilation/package.nix
+++ b/pkgs/by-name/pl/planetary_annihilation/package.nix
@@ -19,6 +19,7 @@
   curl,
   systemd,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -53,7 +54,7 @@ stdenv.mkDerivation rec {
     patchelf --set-interpreter "$(cat $NIX_CC/nix-support/dynamic-linker)" --set-rpath "${
       lib.makeLibraryPath [
         stdenv.cc.cc
-        xorg.libXdamage
+        libxdamage
         xorg.libXfixes
         gtk2
         glib
diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index a127774b1c3e..07ea79e2a2d6 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -30,6 +30,7 @@
   wrapGAppsHook3,
   xdg-utils,
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   libxcb,
@@ -83,7 +84,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcb
     libxcomposite
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXrandr
diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 74a89c4de199..845923e2898c 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -21,6 +21,7 @@
   writeShellScript,
   xkeyboard_config,
   xorg,
+  libxdamage,
   libxcomposite,
   xrandr,
   libxshmfence,
@@ -69,7 +70,7 @@ let
       nss
       stdenv.cc.cc
       libxcomposite
-      xorg.libXdamage
+      libxdamage
       xorg.libXinerama
       xorg.libXrandr
       xorg.libXrender
diff --git a/pkgs/by-name/pl/plex-htpc/package.nix b/pkgs/by-name/pl/plex-htpc/package.nix
index 8a4f856881d2..7f0fd07966eb 100644
--- a/pkgs/by-name/pl/plex-htpc/package.nix
+++ b/pkgs/by-name/pl/plex-htpc/package.nix
@@ -21,6 +21,7 @@
   writeShellScript,
   xkeyboard_config,
   xorg,
+  libxdamage,
   libxcomposite,
   xrandr,
   libxshmfence,
@@ -69,7 +70,7 @@ let
       nss
       stdenv.cc.cc
       libxcomposite
-      xorg.libXdamage
+      libxdamage
       xorg.libXinerama
       xorg.libXrandr
       xorg.libXrender
diff --git a/pkgs/by-name/po/polar-bookshelf/package.nix b/pkgs/by-name/po/polar-bookshelf/package.nix
index d500b2ba5b45..687b770cb3d3 100644
--- a/pkgs/by-name/po/polar-bookshelf/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf/package.nix
@@ -18,7 +18,7 @@
   libxcb,
   libXi,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXrandr,
   libxcomposite,
   libXext,
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
     libxcb
     libXi
     libxcursor
-    libXdamage
+    libxdamage
     libXrandr
     libxcomposite
     libXext
diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index a58cae2371d8..0af4af2b7a86 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -22,7 +22,7 @@
   libXScrnSaver,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     libXScrnSaver
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
index 492a628b410e..b8e300e0a2cb 100644
--- a/pkgs/by-name/po/positron-bin/package.nix
+++ b/pkgs/by-name/po/positron-bin/package.nix
@@ -18,7 +18,7 @@
   patchelf,
   openssl,
   stdenv,
-  xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   libxkbfile,
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
     openssl
     libx11
     libxcomposite
-    xorg.libXdamage
+    libxdamage
     libxkbfile
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 042d4c9384cd..a1936fc905ec 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -20,7 +20,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -128,7 +128,7 @@ stdenv.mkDerivation {
           libx11
           libxcomposite
           libxcursor
-          libXdamage
+          libxdamage
           libXext
           libXfixes
           libXi
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index 21c62a86c6ac..de682963a859 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -28,7 +28,7 @@
   libXScrnSaver,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     cups
     libdrm
     libuuid
-    libXdamage
+    libxdamage
     libx11
     libXScrnSaver
     libXtst
@@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libuuid
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/pu/pulsar/package.nix b/pkgs/by-name/pu/pulsar/package.nix
index 75da1d8f1358..6c813bda3941 100644
--- a/pkgs/by-name/pu/pulsar/package.nix
+++ b/pkgs/by-name/pu/pulsar/package.nix
@@ -19,6 +19,7 @@
   nss,
   nspr,
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   libxshmfence,
@@ -70,7 +71,7 @@ let
     libx11
     libxcb
     libxcomposite
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXrandr
diff --git a/pkgs/by-name/qq/qq/package.nix b/pkgs/by-name/qq/qq/package.nix
index 5677c6e288c4..8f8e29ad5ae4 100644
--- a/pkgs/by-name/qq/qq/package.nix
+++ b/pkgs/by-name/qq/qq/package.nix
@@ -17,7 +17,7 @@
   libpulseaudio,
   libGL,
   nss,
-  xorg,
+  libxdamage,
   systemd,
   stdenv,
   undmg,
@@ -113,7 +113,7 @@ else
       libgbm
       nss
       vips
-      xorg.libXdamage
+      libxdamage
     ];
 
     dontWrapGApps = true;
diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
index 1545805e8934..f08091b1a91c 100644
--- a/pkgs/by-name/qq/qqmusic/package.nix
+++ b/pkgs/by-name/qq/qqmusic/package.nix
@@ -28,6 +28,7 @@
   pciutils,
   udev,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -77,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb
     libxcomposite
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/by-name/re/react-native-debugger/package.nix b/pkgs/by-name/re/react-native-debugger/package.nix
index 03d5f96a786b..7332a2eef328 100644
--- a/pkgs/by-name/re/react-native-debugger/package.nix
+++ b/pkgs/by-name/re/react-native-debugger/package.nix
@@ -5,6 +5,7 @@
   unzip,
   cairo,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -62,7 +63,7 @@ let
     libxcb
     xorg.libXext
     xorg.libXi
-    xorg.libXdamage
+    libxdamage
     xorg.libXrandr
     libxcomposite
     xorg.libXfixes
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
index 0ee8e3b6c69c..12d54f15713c 100644
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ b/pkgs/by-name/ro/roam-research/linux.nix
@@ -16,7 +16,7 @@
   libXScrnSaver,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -50,7 +50,7 @@ let
     gtk3
     libx11
     libxcomposite
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/sa/saleae-logic-2/package.nix b/pkgs/by-name/sa/saleae-logic-2/package.nix
index 90f7b0b7d898..ba0e341a7fb3 100644
--- a/pkgs/by-name/sa/saleae-logic-2/package.nix
+++ b/pkgs/by-name/sa/saleae-logic-2/package.nix
@@ -45,7 +45,7 @@ appimageTools.wrapType2 {
       libxcb
       libxcomposite
       libxcursor
-      xorg.libXdamage
+      libxdamage
       xorg.libXext
       xorg.libXfixes
       xorg.libXi
diff --git a/pkgs/by-name/si/sidequest/package.nix b/pkgs/by-name/si/sidequest/package.nix
index bf202f1725a1..abe988e901ae 100644
--- a/pkgs/by-name/si/sidequest/package.nix
+++ b/pkgs/by-name/si/sidequest/package.nix
@@ -21,6 +21,7 @@
   nspr,
   libdrm,
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   libxkbfile,
@@ -100,7 +101,7 @@ let
             libx11
             libxcb
             libxcomposite
-            xorg.libXdamage
+            libxdamage
             xorg.libXext
             xorg.libXfixes
             xorg.libXrandr
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index c389bb55542b..37cb4074f945 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -27,7 +27,7 @@
   libxcb,
   libXi,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXrandr,
   libxcomposite,
   libXext,
@@ -172,7 +172,7 @@ stdenv.mkDerivation rec {
     libXScrnSaver
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/sk/skippy-xd/package.nix b/pkgs/by-name/sk/skippy-xd/package.nix
index 0ee88e9bcf35..a8c15adfe669 100644
--- a/pkgs/by-name/sk/skippy-xd/package.nix
+++ b/pkgs/by-name/sk/skippy-xd/package.nix
@@ -6,7 +6,7 @@
   libx11,
   libXft,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXext,
   libXinerama,
   libjpeg,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXft
     libxcomposite
-    libXdamage
+    libxdamage
     libXext
     libXinerama
     libjpeg
diff --git a/pkgs/by-name/sl/slack/linux.nix b/pkgs/by-name/sl/slack/linux.nix
index 931e33a19c22..086fa9a11b93 100644
--- a/pkgs/by-name/sl/slack/linux.nix
+++ b/pkgs/by-name/sl/slack/linux.nix
@@ -41,6 +41,7 @@
   wayland,
   xdg-utils,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -92,7 +93,7 @@ stdenv.mkDerivation rec {
       xorg.libXScrnSaver
       libxcomposite
       libxcursor
-      xorg.libXdamage
+      libxdamage
       xorg.libXext
       xorg.libXfixes
       xorg.libXi
diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index 0d149876c03a..87a3ab6d77fc 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -23,7 +23,7 @@
   libXScrnSaver,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     gcc-unwrapped
     gtk3
     libdrm
-    libXdamage
+    libxdamage
     libx11
     libXScrnSaver
     libXtst
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libxshmfence
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index b190341e7985..dc8f57190f94 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -92,7 +93,7 @@ let
     libxcb
     libxcomposite
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/by-name/st/staruml/package.nix b/pkgs/by-name/st/staruml/package.nix
index bf5feece56c2..782a8eda3967 100644
--- a/pkgs/by-name/st/staruml/package.nix
+++ b/pkgs/by-name/st/staruml/package.nix
@@ -9,6 +9,7 @@
   glib,
   systemd,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -80,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
         lib.makeLibraryPath [
           glib
           gtk3
-          xorg.libXdamage
+          libxdamage
           libx11
           libxcb
           libxcomposite
diff --git a/pkgs/by-name/st/stm32cubemx/package.nix b/pkgs/by-name/st/stm32cubemx/package.nix
index ae520f5891d0..24ff0450a45b 100644
--- a/pkgs/by-name/st/stm32cubemx/package.nix
+++ b/pkgs/by-name/st/stm32cubemx/package.nix
@@ -133,7 +133,7 @@ buildFHSEnv {
       libx11
       libxcb
       libxcomposite
-      xorg.libXdamage
+      libxdamage
       xorg.libXext
       xorg.libXfixes
       xorg.libXrandr
diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
index e383f552a9d3..adff58456f0b 100644
--- a/pkgs/by-name/ta/tana/package.nix
+++ b/pkgs/by-name/ta/tana/package.nix
@@ -2,7 +2,7 @@
   libx11,
   libxcb,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXrandr,
@@ -48,7 +48,7 @@ let
     libx11
     libxcb
     libxcomposite
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libxkbcommon
diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index ace1b94c0fb3..5dc4b15235b4 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -27,6 +27,7 @@
   udev,
   libGL,
   xorg,
+  libxdamage,
   libx11,
   libxshmfence,
 }:
@@ -63,7 +64,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     pipewire
     libx11
     xorg.libXScrnSaver
-    xorg.libXdamage
+    libxdamage
     xorg.libXfixes
     libxshmfence
     xorg.libXtst
diff --git a/pkgs/by-name/te/tetrd/package.nix b/pkgs/by-name/te/tetrd/package.nix
index e7694d7ec5f4..02b844062b45 100644
--- a/pkgs/by-name/te/tetrd/package.nix
+++ b/pkgs/by-name/te/tetrd/package.nix
@@ -10,6 +10,7 @@
   libvpx,
   libxslt,
   xorg,
+  libxdamage,
   minizip,
   nss,
   re2,
@@ -46,7 +47,7 @@ stdenv.mkDerivation rec {
     libvpx
     libxslt
     xorg.libXScrnSaver
-    xorg.libXdamage
+    libxdamage
     xorg.libXtst
     minizip
     nss
diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index bc6126f35a32..912e96b4192b 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -29,7 +29,7 @@
   libx11,
   libxcb,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXrandr,
@@ -65,7 +65,7 @@ let
     libx11
     libxcb
     libxcomposite
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXrandr
diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index b09d5d76cd26..0b1efd94fe28 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  libxdamage,
   libx11,
   libsm,
   libice,
@@ -160,7 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
       libpciaccess
       libGLU
       xorg.libXrandr
-      xorg.libXdamage
+      libxdamage
     ]
     ++ xorg.xorgserver.buildInputs
   );
diff --git a/pkgs/by-name/ti/tint2/package.nix b/pkgs/by-name/ti/tint2/package.nix
index 5a3b4177d2bb..d29a57b9ea33 100644
--- a/pkgs/by-name/ti/tint2/package.nix
+++ b/pkgs/by-name/ti/tint2/package.nix
@@ -14,7 +14,7 @@
   libXinerama,
   libXrender,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libx11,
   libXrandr,
   librsvg,
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     libXinerama
     libXrender
     libxcomposite
-    libXdamage
+    libxdamage
     libx11
     libXrandr
     librsvg
diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index c05504d222a6..759aa5323e11 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -23,7 +23,7 @@
   libGL,
   bash,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXfixes,
   libXtst,
   nss,
@@ -93,7 +93,7 @@ buildFHSEnv {
     procps
     cairo
     libxcomposite
-    libXdamage
+    libxdamage
     libXfixes
     libXtst
     nss
diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
index bb7701bd3567..d2ba800386cf 100644
--- a/pkgs/by-name/ty/typora/package.nix
+++ b/pkgs/by-name/ty/typora/package.nix
@@ -90,7 +90,7 @@ let
         libxcursor
         xorg.libXrandr
         libxcomposite
-        xorg.libXdamage
+        libxdamage
         xorg.libXext
         xorg.libXfixes
         libxcb
diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index 77bc858bafcd..f27ea46c654e 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
         pango
         libxcomposite
         xorg.libXext
-        xorg.libXdamage
+        libxdamage
         xorg.libXfixes
         libxcb
         libxshmfence
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index 843b4319146f..bfd17e982d63 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -27,7 +27,7 @@
   libxcb,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
     libxcb
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index 5b725c6d45e4..0a62cee5dc06 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -56,6 +56,7 @@
   wavpack,
   wayland,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -144,7 +145,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 25d7cb5f257e..7bf2dc81d4f3 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -16,7 +16,7 @@
   libxcursor,
   libXScrnSaver,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXtst,
   libXrandr,
   alsa-lib,
@@ -118,7 +118,7 @@ stdenv.mkDerivation rec {
     libXfixes
     libXScrnSaver
     libxcomposite
-    libXdamage
+    libxdamage
     libXtst
     libXrandr
     atk
diff --git a/pkgs/by-name/vk/vk-messenger/package.nix b/pkgs/by-name/vk/vk-messenger/package.nix
index 78db87335f8a..bcb4c86de7aa 100644
--- a/pkgs/by-name/vk/vk-messenger/package.nix
+++ b/pkgs/by-name/vk/vk-messenger/package.nix
@@ -6,6 +6,7 @@
   undmg,
   autoPatchelfHook,
   xorg,
+  libxdamage,
   libxkbfile,
   gtk3,
   nss,
@@ -63,7 +64,7 @@ let
       wrapGAppsHook3
     ];
     buildInputs = [
-      xorg.libXdamage
+      libxdamage
       xorg.libXtst
       xorg.libXScrnSaver
       libxkbfile
diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 5d0608c990fe..513208f91afb 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -20,6 +20,7 @@
   libGL,
   numactl,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libxau,
@@ -114,7 +115,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxau
     libxcomposite
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXdmcp
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index 6513226bfc29..9f54e9da8888 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -13,7 +13,7 @@
   cairo,
   libx11,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXrandr,
@@ -82,7 +82,7 @@ let
       cairo
       libx11
       libxcomposite
-      libXdamage
+      libxdamage
       libXext
       libXfixes
       libXrandr
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index cbce518000d7..a4cdcc586a23 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -36,7 +36,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXext,
   libXfixes,
   libXi,
@@ -102,7 +102,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcomposite
     libxcursor
-    libXdamage
+    libxdamage
     libXext
     libXfixes
     libXi
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index dac26a964aff..9eb31ba632ea 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -7,6 +7,7 @@
   nss,
   nspr,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -93,7 +94,7 @@ let
     xorg.libXfixes
     xorg.libXScrnSaver
     libxcomposite
-    xorg.libXdamage
+    libxdamage
     xorg.libXtst
     xorg.libXrandr
     libnotify
diff --git a/pkgs/by-name/we/wemeet/package.nix b/pkgs/by-name/we/wemeet/package.nix
index 74f25763e111..72eaff017816 100644
--- a/pkgs/by-name/we/wemeet/package.nix
+++ b/pkgs/by-name/we/wemeet/package.nix
@@ -7,6 +7,7 @@
   makeWrapper,
   nss,
   xorg,
+  libxdamage,
   libx11,
   libsm,
   libice,
@@ -71,7 +72,7 @@ let
       libsForQt5.qtwayland
       opencv4WithoutCuda
       pipewire
-      xorg.libXdamage
+      libxdamage
       xorg.libXrandr
       libx11
     ];
@@ -276,7 +277,7 @@ stdenv.mkDerivation {
         "--set QT_STYLE_OVERRIDE fusion"
         "--set IBUS_USE_PORTAL 1"
         "--set XKB_CONFIG_ROOT ${xkeyboard_config}/share/X11/xkb"
-        "--prefix LD_LIBRARY_PATH : $out/app/wemeet/lib:$out/translations:${xorg.libXext}/lib:${xorg.libXdamage}/lib:${opencv4WithoutCuda}/lib:${xorg.libXrandr}/lib"
+        "--prefix LD_LIBRARY_PATH : $out/app/wemeet/lib:$out/translations:${xorg.libXext}/lib:${libxdamage}/lib:${opencv4WithoutCuda}/lib:${xorg.libXrandr}/lib"
         "--prefix PATH : $out/app/wemeet/bin"
         "--prefix QT_PLUGIN_PATH : $out/app/wemeet/plugins"
       ];
diff --git a/pkgs/by-name/wp/wpsoffice-cn/package.nix b/pkgs/by-name/wp/wpsoffice-cn/package.nix
index e2e05298aaa6..c7445ca9b768 100644
--- a/pkgs/by-name/wp/wpsoffice-cn/package.nix
+++ b/pkgs/by-name/wp/wpsoffice-cn/package.nix
@@ -23,6 +23,7 @@
   libmysqlclient,
   libsForQt5,
   xorg,
+  libxdamage,
   # wpsoffice runtime dependencies
   cups,
   dbus,
@@ -145,7 +146,7 @@ else
       libusb1
       unixODBC
       libsForQt5.qtbase
-      xorg.libXdamage
+      libxdamage
       xorg.libXtst
       xorg.libXv
     ];
diff --git a/pkgs/by-name/wp/wpsoffice/package.nix b/pkgs/by-name/wp/wpsoffice/package.nix
index 5f1243d51d7b..9a42f5efbc73 100644
--- a/pkgs/by-name/wp/wpsoffice/package.nix
+++ b/pkgs/by-name/wp/wpsoffice/package.nix
@@ -13,6 +13,7 @@
   udev,
   gtk3,
   xorg,
+  libxdamage,
   cups,
   pango,
   runCommandLocal,
@@ -74,7 +75,7 @@ stdenv.mkDerivation rec {
     udev
     gtk3
     libsForQt5.qt5.qtbase
-    xorg.libXdamage
+    libxdamage
     xorg.libXtst
     xorg.libXv
   ];
diff --git a/pkgs/by-name/x1/x11vnc/package.nix b/pkgs/by-name/x1/x11vnc/package.nix
index 0b9e54457fb2..b2c43fde1698 100644
--- a/pkgs/by-name/x1/x11vnc/package.nix
+++ b/pkgs/by-name/x1/x11vnc/package.nix
@@ -6,6 +6,7 @@
   zlib,
   libjpeg,
   xorg,
+  libxdamage,
   libx11,
   xorgproto,
   xdpyinfo,
@@ -36,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXfixes
     xorgproto
     openssl
-    xorg.libXdamage
+    libxdamage
     zlib
     libx11
     libjpeg
diff --git a/pkgs/by-name/xf/xfdashboard/package.nix b/pkgs/by-name/xf/xfdashboard/package.nix
index cdb8f0ebb940..333c4851cbc4 100644
--- a/pkgs/by-name/xf/xfdashboard/package.nix
+++ b/pkgs/by-name/xf/xfdashboard/package.nix
@@ -11,7 +11,7 @@
   gettext,
   libxcomposite,
   libXinerama,
-  libXdamage,
+  libxdamage,
   libx11,
   libwnck,
   libxfce4ui,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libx11
     libxcomposite
-    libXdamage
+    libxdamage
     libXinerama
     libwnck
     libxfce4ui
diff --git a/pkgs/by-name/xf/xfwm4/package.nix b/pkgs/by-name/xf/xfwm4/package.nix
index ed8e2fa7632b..e3b1342253bd 100644
--- a/pkgs/by-name/xf/xfwm4/package.nix
+++ b/pkgs/by-name/xf/xfwm4/package.nix
@@ -10,7 +10,7 @@
   dbus-glib,
   libepoxy,
   gtk3,
-  libXdamage,
+  libxdamage,
   libstartup_notification,
   libxfce4ui,
   libxfce4util,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     dbus-glib
     libepoxy
     gtk3
-    libXdamage
+    libxdamage
     libstartup_notification
     libxfce4ui
     libxfce4util
diff --git a/pkgs/by-name/xm/xmind/package.nix b/pkgs/by-name/xm/xmind/package.nix
index 67b94a0f1450..28aecb16af23 100644
--- a/pkgs/by-name/xm/xmind/package.nix
+++ b/pkgs/by-name/xm/xmind/package.nix
@@ -18,6 +18,7 @@
   alsa-lib,
   expat,
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   libxkbfile,
@@ -47,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXext
     libxcb
     libxcomposite
-    xorg.libXdamage
+    libxdamage
     xorg.libXfixes
     xorg.libXrandr
     libxkbfile
diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index b263d39408de..877a95dcaea6 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -13,7 +13,7 @@
   makeShellWrapper,
   libx11,
   libXext,
-  libXdamage,
+  libxdamage,
   libXfixes,
   libxcb,
   libxcomposite,
@@ -73,7 +73,7 @@ stdenvNoCC.mkDerivation rec {
     libx11
     libx11
     libXext
-    libXdamage
+    libxdamage
     libXfixes
     libxcb
     libxcomposite
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 95c874360b9d..ee0f2550eb3e 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -42,6 +42,7 @@
   xauth,
   xdg-utils,
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   xorgproto,
@@ -134,7 +135,7 @@ effectiveBuildPythonApplication rec {
   buildInputs = [
     libx11
     libxcomposite
-    xorg.libXdamage
+    libxdamage
     xorg.libXfixes
     xorg.libXi
     libxkbfile
diff --git a/pkgs/by-name/xu/xunlei-uos/package.nix b/pkgs/by-name/xu/xunlei-uos/package.nix
index 02cc121439c3..bc1e494635d3 100644
--- a/pkgs/by-name/xu/xunlei-uos/package.nix
+++ b/pkgs/by-name/xu/xunlei-uos/package.nix
@@ -12,7 +12,7 @@
   alsa-lib,
   dbus-glib,
   libXtst,
-  libXdamage,
+  libxdamage,
   libXScrnSaver,
 }:
 
@@ -47,7 +47,7 @@ let
       alsa-lib
       dbus-glib
       libXtst
-      libXdamage
+      libxdamage
       libXScrnSaver
     ];
 
diff --git a/pkgs/by-name/xw/xwinmosaic/package.nix b/pkgs/by-name/xw/xwinmosaic/package.nix
index 75ffc31d4bd5..78a4f7d68435 100644
--- a/pkgs/by-name/xw/xwinmosaic/package.nix
+++ b/pkgs/by-name/xw/xwinmosaic/package.nix
@@ -6,7 +6,7 @@
   gtk2,
   cmake,
   pkg-config,
-  libXdamage,
+  libxdamage,
 }:
 
 stdenv.mkDerivation rec {
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     gtk2
-    libXdamage
+    libxdamage
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index bacb3ccf1f9a..817d263851a5 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -198,7 +198,7 @@ let
       pkgs.wayland
       pkgs.libx11
       pkgs.libxcomposite
-      pkgs.xorg.libXdamage
+      pkgs.libxdamage
       pkgs.xorg.libXext
       pkgs.xorg.libXfixes
       pkgs.xorg.libXrandr
diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
index 3e5137ccacac..a9351befb0e5 100644
--- a/pkgs/by-name/zo/zotero-beta/package.nix
+++ b/pkgs/by-name/zo/zotero-beta/package.nix
@@ -13,6 +13,7 @@
   gtk3,
   libGL,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -51,7 +52,7 @@ stdenv.mkDerivation rec {
       libx11
       libxcomposite
       libxcursor
-      xorg.libXdamage
+      libxdamage
       xorg.libXext
       xorg.libXfixes
       xorg.libXi
diff --git a/pkgs/by-name/zo/zotero/linux.nix b/pkgs/by-name/zo/zotero/linux.nix
index bc8564a5fcb2..a6f38dca4c5c 100644
--- a/pkgs/by-name/zo/zotero/linux.nix
+++ b/pkgs/by-name/zo/zotero/linux.nix
@@ -16,6 +16,7 @@
   libGL,
   libva,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -58,7 +59,7 @@ stdenv.mkDerivation rec {
         libx11
         libxcomposite
         libxcursor
-        xorg.libXdamage
+        libxdamage
         xorg.libXext
         xorg.libXfixes
         xorg.libXi
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index ccec0589bba0..d7cf6bcc6393 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -54,6 +54,7 @@
   wayland-scanner,
   writeText,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -140,7 +141,7 @@ stdenv.mkDerivation rec {
     wayland
     xorg.libXScrnSaver
     libxcomposite
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/desktops/lumina/lumina/default.nix b/pkgs/desktops/lumina/lumina/default.nix
index 2e78440a3dfa..5bb08c9e5555 100644
--- a/pkgs/desktops/lumina/lumina/default.nix
+++ b/pkgs/desktops/lumina/lumina/default.nix
@@ -13,6 +13,7 @@
   qttools,
   qtx11extras,
   xorg,
+  libxdamage,
   libxcursor,
   libxcb,
   xscreensaver,
@@ -46,7 +47,7 @@ mkDerivation rec {
     qtsvg
     qtx11extras
     libxcursor
-    xorg.libXdamage
+    libxdamage
     libxcb
     xorg.xcbutilimage
     xorg.xcbutilwm
diff --git a/pkgs/desktops/lxqt/lxqt-panel/default.nix b/pkgs/desktops/lxqt/lxqt-panel/default.nix
index 77b627c97e3a..b09b1a7df3e7 100644
--- a/pkgs/desktops/lxqt/lxqt-panel/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-panel/default.nix
@@ -9,7 +9,7 @@
   kguiaddons,
   kwindowsystem,
   layer-shell-qt,
-  libXdamage,
+  libxdamage,
   libXdmcp,
   libXtst,
   libdbusmenu,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     kguiaddons
     kwindowsystem
     layer-shell-qt
-    libXdamage
+    libxdamage
     libXdmcp
     libXtst
     libdbusmenu
diff --git a/pkgs/desktops/mate/marco/default.nix b/pkgs/desktops/mate/marco/default.nix
index fdfe06118510..1751ce912bda 100644
--- a/pkgs/desktops/mate/marco/default.nix
+++ b/pkgs/desktops/mate/marco/default.nix
@@ -8,7 +8,7 @@
   libxml2,
   libcanberra-gtk3,
   libgtop,
-  libXdamage,
+  libxdamage,
   libXpresent,
   libXres,
   libstartup_notification,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libcanberra-gtk3
     libgtop
-    libXdamage
+    libxdamage
     libXpresent
     libXres
     libstartup_notification
diff --git a/pkgs/development/compilers/jetbrains-jdk/17.nix b/pkgs/development/compilers/jetbrains-jdk/17.nix
index c255f8080ee1..9d45a40eebd5 100644
--- a/pkgs/development/compilers/jetbrains-jdk/17.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/17.nix
@@ -12,7 +12,7 @@
   debugBuild ? false,
   withJcef ? true,
 
-  libXdamage,
+  libxdamage,
   libXxf86vm,
   libXrandr,
   libXi,
@@ -121,7 +121,7 @@ openjdk17.overrideAttrs (oldAttrs: rec {
     # Build the set of output library directories to rpath against
     LIBDIRS="${
       lib.makeLibraryPath [
-        libXdamage
+        libxdamage
         libXxf86vm
         libXrandr
         libXi
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 9111b1eac09b..c20f7019f67a 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -11,7 +11,7 @@
   debugBuild ? false,
   withJcef ? true,
 
-  libXdamage,
+  libxdamage,
   libXxf86vm,
   libXrandr,
   libXi,
@@ -135,7 +135,7 @@ jdk.overrideAttrs (oldAttrs: rec {
     # Build the set of output library directories to rpath against
     LIBDIRS="${
       lib.makeLibraryPath [
-        libXdamage
+        libxdamage
         libXxf86vm
         libXrandr
         libXi
diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
index 3fc6e43ba559..2bc5004691aa 100644
--- a/pkgs/development/compilers/jetbrains-jdk/jcef.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
@@ -21,7 +21,7 @@
   nspr,
   libGL,
   libx11,
-  libXdamage,
+  libxdamage,
   boost,
   thrift,
   cef-binary,
@@ -113,7 +113,7 @@ stdenv.mkDerivation rec {
     boost
     libGL
     libx11
-    libXdamage
+    libxdamage
     nss
     nspr
     thrift20
diff --git a/pkgs/development/cuda-modules/packages/nsight_systems.nix b/pkgs/development/cuda-modules/packages/nsight_systems.nix
index 14ea01875927..f0b2b19dd980 100644
--- a/pkgs/development/cuda-modules/packages/nsight_systems.nix
+++ b/pkgs/development/cuda-modules/packages/nsight_systems.nix
@@ -15,6 +15,7 @@
   ucx,
   wayland,
   xorg,
+  libxdamage,
   libxcursor,
 }:
 let
@@ -121,7 +122,7 @@ buildRedist (
       ucx
       wayland
       libxcursor
-      xorg.libXdamage
+      libxdamage
       xorg.libXrandr
       xorg.libXtst
     ]
diff --git a/pkgs/development/interpreters/python/conda/default.nix b/pkgs/development/interpreters/python/conda/default.nix
index 93c97092eb51..e32d7e935487 100644
--- a/pkgs/development/interpreters/python/conda/default.nix
+++ b/pkgs/development/interpreters/python/conda/default.nix
@@ -15,7 +15,7 @@
       libice
       libx11
       libxau
-      xorg.libXdamage
+      libxdamage
       xorg.libXi
       xorg.libXrender
       xorg.libXrandr
diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index 1089c7e8a9cc..a4198fc8676c 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -48,6 +48,7 @@
   libjack2,
   enableX11 ? stdenv.hostPlatform.isLinux,
   xorg,
+  libxdamage,
   ncurses,
   enableWayland ? stdenv.hostPlatform.isLinux,
   wayland,
@@ -160,7 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals enableX11 [
     xorg.libXext
     xorg.libXfixes
-    xorg.libXdamage
+    libxdamage
     xorg.libXtst
     xorg.libXi
   ]
diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
index e7ab3bd6fcee..9b6d0230f8b3 100644
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ b/pkgs/development/libraries/gtk/2.x.nix
@@ -14,7 +14,7 @@
   gobject-introspection,
   libxcomposite,
   libxcursor,
-  libXdamage,
+  libxdamage,
   libXi,
   libXinerama,
   libXrandr,
@@ -98,7 +98,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional xineramaSupport libXinerama
   ++ lib.optional cupsSupport cups
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    libXdamage
+    libxdamage
   ];
 
   preConfigure = lib.optionalString (
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index 84a4e2134c15..c63f4c96447b 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -30,6 +30,7 @@
   compileSchemas ? stdenv.hostPlatform.emulatorAvailable buildPackages,
   fribidi,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libsm,
@@ -170,7 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libxcomposite
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXfixes
     xorg.libXi
     xorg.libXrandr
diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index 6a77f39ec9a3..ee4f7f15a0cf 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -25,6 +25,7 @@
   fribidi,
   harfbuzz,
   xorg,
+  libxdamage,
   libxcursor,
   libsm,
   libice,
@@ -147,7 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libsm
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/development/libraries/intel-oneapi/base.nix b/pkgs/development/libraries/intel-oneapi/base.nix
index 1d78cfca6073..3a99d05f531c 100644
--- a/pkgs/development/libraries/intel-oneapi/base.nix
+++ b/pkgs/development/libraries/intel-oneapi/base.nix
@@ -11,6 +11,7 @@
   libdrm,
   elfutils,
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   libxcb,
@@ -94,7 +95,7 @@ intel-oneapi.mkIntelOneApi (finalAttrs: {
       xorg.libXext
       libxcb
       libxcomposite
-      xorg.libXdamage
+      libxdamage
       xorg.libXfixes
       xorg.libXrandr
       nss
@@ -141,7 +142,7 @@ intel-oneapi.mkIntelOneApi (finalAttrs: {
       xorg.libXext
       libxcb
       libxcomposite
-      xorg.libXdamage
+      libxdamage
       xorg.libXfixes
       xorg.libXrandr
       glib
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 12dbd99a86f9..0ebad4ddc488 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -20,7 +20,7 @@
   pkgsBuildTarget,
   pkgsBuildBuild,
 
-  xorg,
+  libxdamage,
   libxcomposite,
   xrandr,
   libxkbfile,
@@ -388,7 +388,7 @@ qtModule (
       libpciaccess
       libXtst
       libxcomposite
-      xorg.libXdamage
+      libxdamage
       libdrm
       libxkbfile
 
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 2e4f748ca0cd..f1afffa4d2b4 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -16,6 +16,7 @@
   which,
   nodejs,
   xorg,
+  libxdamage,
   libxcomposite,
   xrandr,
   libxkbfile,
@@ -265,7 +266,7 @@ qtModule {
     libpciaccess
     libXtst
     libxcomposite
-    xorg.libXdamage
+    libxdamage
     libdrm
     libxkbfile
     libxshmfence
diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index c7e8f17607fc..028533e0b829 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -42,7 +42,7 @@ deployAndroidPackage {
     ++ (with pkgs; [
       libx11
       xorg.libXext
-      xorg.libXdamage
+      libxdamage
       xorg.libXfixes
       libxcb
       libxcomposite
diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index 00adefb8573c..06eae97e55de 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -25,6 +25,7 @@
   nss,
   nspr,
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   libxkbfile,
@@ -108,7 +109,7 @@ let
     libx11
     libxcb
     libxcomposite
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXrandr
diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
index 65c019b22c98..a687c9765234 100644
--- a/pkgs/development/tools/nwjs/default.nix
+++ b/pkgs/development/tools/nwjs/default.nix
@@ -35,6 +35,7 @@
   systemd,
   udev,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -72,7 +73,7 @@ let
       xorg.libXScrnSaver
       libxcomposite
       libxcursor
-      xorg.libXdamage
+      libxdamage
       xorg.libXext
       xorg.libXfixes
       xorg.libXi
diff --git a/pkgs/development/tools/replay-io/default.nix b/pkgs/development/tools/replay-io/default.nix
index fcb0be5a3a08..96603815f3fb 100644
--- a/pkgs/development/tools/replay-io/default.nix
+++ b/pkgs/development/tools/replay-io/default.nix
@@ -8,7 +8,7 @@
   libcxx,
   libx11,
   libXt,
-  libXdamage,
+  libxdamage,
   glib,
   gtk3,
   dbus-glib,
@@ -63,7 +63,7 @@ rec {
       glib
       gtk3
       libx11
-      libXdamage
+      libxdamage
       libXt
     ];
     installPhase = ''
diff --git a/pkgs/development/web/playwright/chromium-headless-shell.nix b/pkgs/development/web/playwright/chromium-headless-shell.nix
index 4ce6db72ac55..e7659275e8fa 100644
--- a/pkgs/development/web/playwright/chromium-headless-shell.nix
+++ b/pkgs/development/web/playwright/chromium-headless-shell.nix
@@ -12,7 +12,7 @@
   at-spi2-atk,
   glib,
   libxcomposite,
-  libXdamage,
+  libxdamage,
   libXfixes,
   libXrandr,
   libgbm,
@@ -46,7 +46,7 @@ let
       at-spi2-atk
       glib
       libxcomposite
-      libXdamage
+      libxdamage
       libXfixes
       libXrandr
       libgbm
diff --git a/pkgs/development/web/playwright/chromium.nix b/pkgs/development/web/playwright/chromium.nix
index ea8bed0c7fe2..6adcb2779f89 100644
--- a/pkgs/development/web/playwright/chromium.nix
+++ b/pkgs/development/web/playwright/chromium.nix
@@ -32,6 +32,7 @@
   systemd,
   vulkan-loader,
   xorg,
+  libxdamage,
   libxcomposite,
   libx11,
   libxcb,
@@ -85,7 +86,7 @@ let
       systemd
       libx11
       libxcomposite
-      xorg.libXdamage
+      libxdamage
       xorg.libXext
       xorg.libXfixes
       xorg.libXrandr
diff --git a/pkgs/kde/gear/krfb/default.nix b/pkgs/kde/gear/krfb/default.nix
index d2be34808082..a52efeb15511 100644
--- a/pkgs/kde/gear/krfb/default.nix
+++ b/pkgs/kde/gear/krfb/default.nix
@@ -4,7 +4,7 @@
   qtbase,
   libvncserver,
   pipewire,
-  xorg,
+  libxdamage,
 }:
 mkKdeDerivation {
   pname = "krfb";
@@ -17,6 +17,6 @@ mkKdeDerivation {
   extraBuildInputs = [
     libvncserver
     pipewire
-    xorg.libXdamage
+    libxdamage
   ];
 }
diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index a71b109503b9..170d5cacaaed 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -39,7 +39,7 @@
   wayland-protocols,
   wayland-scanner,
   xdamageSupport ? x11Support,
-  libXdamage ? null,
+  libxdamage ? null,
   doubleBufferSupport ? x11Support,
   imlib2Support ? x11Support,
   imlib2 ? null,
@@ -75,7 +75,7 @@ assert docsSupport -> pandoc != null && python3 != null;
 
 assert ncursesSupport -> ncurses != null;
 
-assert xdamageSupport -> x11Support && libXdamage != null;
+assert xdamageSupport -> x11Support && libxdamage != null;
 assert imlib2Support -> x11Support && imlib2 != null;
 assert luaSupport -> lua != null;
 assert luaImlib2Support -> luaSupport && imlib2Support && toluapp != null;
@@ -148,7 +148,7 @@ stdenv.mkDerivation (finalAttrs: {
     wayland
     wayland-protocols
   ]
-  ++ lib.optional xdamageSupport libXdamage
+  ++ lib.optional xdamageSupport libxdamage
   ++ lib.optional imlib2Support imlib2
   ++ lib.optional luaSupport lua
   ++ lib.optional luaImlib2Support imlib2
diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
index 33903d237f0a..666f17db39e1 100644
--- a/pkgs/tools/admin/turbovnc/default.nix
+++ b/pkgs/tools/admin/turbovnc/default.nix
@@ -26,6 +26,7 @@
   xkbcomp,
   xkeyboard_config,
   xorg,
+  libxdamage,
   libx11,
   libsm,
   xtrans,
@@ -86,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     libfontenc # for -DTVNC_SYSTEMX11=1
     libsm
     libx11
-    xorg.libXdamage # for -DTVNC_SYSTEMX11=1
+    libxdamage # for -DTVNC_SYSTEMX11=1
     xorg.libXdmcp # for -DTVNC_SYSTEMX11=1
     xorg.libXext
     xorg.libXfont2 # for -DTVNC_SYSTEMX11=1
diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index f0f9d6fe66ad..ec621257a2bd 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -23,6 +23,7 @@
   pango,
   systemd,
   xorg,
+  libxdamage,
   libxcursor,
   libxcomposite,
   libx11,
@@ -74,7 +75,7 @@ stdenv.mkDerivation rec {
     xorg.libXScrnSaver
     libxcomposite
     libxcursor
-    xorg.libXdamage
+    libxdamage
     xorg.libXext
     xorg.libXfixes
     xorg.libXi
