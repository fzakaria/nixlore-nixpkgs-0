From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] treewide: rename all references to xorg.libXcomposite to libxcomposite
Date: Sat, 10 Jan 2026 21:52:22 +0000
Message-ID: <478832.patch.eb21f36e9029@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/eb21f36e9029b4ea4c727e8489b89302ccfa2aef
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/android-studio/common.nix          | 4 ++--
 pkgs/applications/editors/vscode/generic.nix                 | 3 ++-
 pkgs/applications/emulators/wine/base.nix                    | 2 +-
 .../misc/cubocore-packages/corestuff/default.nix             | 4 ++--
 pkgs/applications/misc/googleearth-pro/default.nix           | 4 ++--
 pkgs/applications/misc/subsurface/default.nix                | 4 ++--
 pkgs/applications/networking/dropbox/default.nix             | 2 +-
 .../networking/instant-messengers/discord/linux.nix          | 4 ++--
 .../networking/instant-messengers/franz/generic.nix          | 3 ++-
 .../instant-messengers/telegram/telegram-desktop/tg_owt.nix  | 4 ++--
 pkgs/applications/version-management/p4v/linux.nix           | 4 ++--
 pkgs/applications/video/streamlink-twitch-gui/bin.nix        | 3 ++-
 pkgs/build-support/appimage/default.nix                      | 2 +-
 pkgs/by-name/_1/_1password-gui/linux.nix                     | 4 ++--
 pkgs/by-name/ai/airtame/package.nix                          | 3 ++-
 pkgs/by-name/ai/airwin2rack/package.nix                      | 3 ++-
 pkgs/by-name/ap/appgate-sdp/package.nix                      | 3 ++-
 pkgs/by-name/ar/arcan/package.nix                            | 4 ++--
 pkgs/by-name/av/avocode/package.nix                          | 3 ++-
 pkgs/by-name/az/azuredatastudio/package.nix                  | 3 ++-
 pkgs/by-name/be/beekeeper-studio/package.nix                 | 3 ++-
 pkgs/by-name/bl/bloodhound/package.nix                       | 3 ++-
 pkgs/by-name/bo/bottles/package.nix                          | 2 +-
 pkgs/by-name/br/brave/make-brave.nix                         | 4 ++--
 pkgs/by-name/bu/burpsuite/package.nix                        | 2 +-
 pkgs/by-name/ce/cef-binary/package.nix                       | 3 ++-
 pkgs/by-name/ce/celestegame/package.nix                      | 2 +-
 pkgs/by-name/ci/cinnamon-session/package.nix                 | 3 ++-
 pkgs/by-name/ci/ciscoPacketTracer8/package.nix               | 3 ++-
 pkgs/by-name/cl/clutter/package.nix                          | 4 ++--
 pkgs/by-name/co/cogl/package.nix                             | 3 ++-
 pkgs/by-name/ct/ctagdrc/package.nix                          | 4 ++--
 pkgs/by-name/da/davinci-resolve/package.nix                  | 3 ++-
 pkgs/by-name/de/deezer-enhanced/package.nix                  | 5 +++--
 pkgs/by-name/e1/e16/package.nix                              | 4 ++--
 pkgs/by-name/el/electron-fiddle/package.nix                  | 2 +-
 pkgs/by-name/ex/exodus/package.nix                           | 3 ++-
 pkgs/by-name/fa/fastcompmgr/package.nix                      | 3 ++-
 pkgs/by-name/fe/feishu/package.nix                           | 4 ++--
 pkgs/by-name/fi/find-cursor/package.nix                      | 4 ++--
 pkgs/by-name/ga/gamescope/package.nix                        | 3 ++-
 pkgs/by-name/gi/gitkraken/package.nix                        | 4 ++--
 pkgs/by-name/gl/glava/package.nix                            | 4 ++--
 pkgs/by-name/go/google-chrome/package.nix                    | 4 ++--
 pkgs/by-name/gp/gpu-screen-recorder/package.nix              | 4 ++--
 pkgs/by-name/gr/grayjay/package.nix                          | 3 ++-
 pkgs/by-name/he/helio-workstation/package.nix                | 3 ++-
 pkgs/by-name/he/helm/package.nix                             | 3 ++-
 pkgs/by-name/he/hey-mail/package.nix                         | 3 ++-
 pkgs/by-name/ho/houdini/package.nix                          | 2 +-
 pkgs/by-name/hy/hyper/package.nix                            | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                            | 4 ++--
 pkgs/by-name/ke/keeweb/package.nix                           | 4 ++--
 pkgs/by-name/li/libaosd/package.nix                          | 4 ++--
 pkgs/by-name/lu/lutris/package.nix                           | 2 +-
 pkgs/by-name/ma/maim/package.nix                             | 4 ++--
 pkgs/by-name/ma/mathematica/generic.nix                      | 3 ++-
 pkgs/by-name/mi/microsoft-edge/package.nix                   | 4 ++--
 pkgs/by-name/mo/mongodb-compass/package.nix                  | 3 ++-
 pkgs/by-name/mu/mullvad-vpn/package.nix                      | 3 ++-
 pkgs/by-name/mu/multiviewer-for-f1/package.nix               | 3 ++-
 pkgs/by-name/mu/mutter/package.nix                           | 4 ++--
 pkgs/by-name/mu/mutter46/package.nix                         | 4 ++--
 pkgs/by-name/ne/neuron/package.nix                           | 3 ++-
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix           | 3 ++-
 pkgs/by-name/no/nordpass/package.nix                         | 3 ++-
 pkgs/by-name/nx/nx-libs/package.nix                          | 3 ++-
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix        | 3 ++-
 pkgs/by-name/pe/pencil/package.nix                           | 3 ++-
 pkgs/by-name/pi/pixinsight/package.nix                       | 3 ++-
 pkgs/by-name/pl/planetary_annihilation/package.nix           | 3 ++-
 pkgs/by-name/pl/plasticity/package.nix                       | 3 ++-
 pkgs/by-name/pl/plex-desktop/package.nix                     | 3 ++-
 pkgs/by-name/pl/plex-htpc/package.nix                        | 3 ++-
 pkgs/by-name/pl/pluginval/package.nix                        | 4 ++--
 pkgs/by-name/po/polar-bookshelf/package.nix                  | 4 ++--
 pkgs/by-name/po/polar-bookshelf1/package.nix                 | 4 ++--
 pkgs/by-name/po/positron-bin/package.nix                     | 3 ++-
 pkgs/by-name/po/postman/linux.nix                            | 4 ++--
 pkgs/by-name/pr/premid/package.nix                           | 4 ++--
 pkgs/by-name/pr/prl-tools/package.nix                        | 3 ++-
 pkgs/by-name/pu/pulsar/package.nix                           | 3 ++-
 pkgs/by-name/qd/qdelay/package.nix                           | 4 ++--
 pkgs/by-name/qq/qqmusic/package.nix                          | 3 ++-
 pkgs/by-name/ra/ragnarwm/package.nix                         | 4 ++--
 pkgs/by-name/re/react-native-debugger/package.nix            | 3 ++-
 pkgs/by-name/ro/roam-research/linux.nix                      | 4 ++--
 pkgs/by-name/sa/saleae-logic-2/package.nix                   | 2 +-
 pkgs/by-name/sc/scrot/package.nix                            | 4 ++--
 pkgs/by-name/sg/sg-323/package.nix                           | 4 ++--
 pkgs/by-name/si/sidequest/package.nix                        | 3 ++-
 pkgs/by-name/si/signal-desktop-bin/generic.nix               | 4 ++--
 pkgs/by-name/sk/skippy-xd/package.nix                        | 4 ++--
 pkgs/by-name/sl/slack/linux.nix                              | 3 ++-
 pkgs/by-name/sn/snapmaker-luban/package.nix                  | 4 ++--
 pkgs/by-name/so/socalabs-papu/package.nix                    | 4 ++--
 pkgs/by-name/so/socalabs-rp2a03/package.nix                  | 4 ++--
 pkgs/by-name/so/socalabs-sid/package.nix                     | 3 ++-
 pkgs/by-name/so/socalabs-sn76489/package.nix                 | 4 ++--
 pkgs/by-name/so/socalabs-voc/package.nix                     | 4 ++--
 pkgs/by-name/sp/spotify/linux.nix                            | 3 ++-
 pkgs/by-name/st/staruml/package.nix                          | 3 ++-
 pkgs/by-name/st/stm32cubemx/package.nix                      | 2 +-
 pkgs/by-name/ta/tana/package.nix                             | 4 ++--
 pkgs/by-name/ti/tidal-hifi/package.nix                       | 4 ++--
 pkgs/by-name/ti/tint2/package.nix                            | 4 ++--
 pkgs/by-name/to/todesk/package.nix                           | 4 ++--
 pkgs/by-name/ty/typora/package.nix                           | 2 +-
 pkgs/by-name/un/unityhub/package.nix                         | 2 +-
 pkgs/by-name/up/upwork/package.nix                           | 4 ++--
 pkgs/by-name/vi/viber/package.nix                            | 3 ++-
 pkgs/by-name/vi/vivaldi/package.nix                          | 4 ++--
 pkgs/by-name/vm/vmware-workstation/package.nix               | 3 ++-
 pkgs/by-name/wa/waveterm/package.nix                         | 4 ++--
 pkgs/by-name/we/webex/package.nix                            | 4 ++--
 pkgs/by-name/we/wechat-uos/package.nix                       | 3 ++-
 pkgs/by-name/we/weylus/package.nix                           | 3 ++-
 pkgs/by-name/xf/xfdashboard/package.nix                      | 4 ++--
 pkgs/by-name/xm/xmind/package.nix                            | 3 ++-
 pkgs/by-name/xp/xpipe/package.nix                            | 4 ++--
 pkgs/by-name/xp/xpra/package.nix                             | 3 ++-
 pkgs/by-name/xs/xsecurelock/package.nix                      | 4 ++--
 pkgs/by-name/zo/zoom-us/package.nix                          | 2 +-
 pkgs/by-name/zo/zotero-beta/package.nix                      | 3 ++-
 pkgs/by-name/zo/zotero/linux.nix                             | 3 ++-
 pkgs/desktops/enlightenment/efl/default.nix                  | 3 ++-
 pkgs/development/interpreters/python/conda/default.nix       | 2 +-
 pkgs/development/libraries/gtk/2.x.nix                       | 4 ++--
 pkgs/development/libraries/gtk/3.x.nix                       | 3 ++-
 pkgs/development/libraries/intel-oneapi/base.nix             | 5 +++--
 pkgs/development/libraries/qt-5/modules/qtbase.nix           | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtwebengine.nix      | 3 ++-
 pkgs/development/libraries/qt-6/modules/qtbase/default.nix   | 4 ++--
 .../libraries/qt-6/modules/qtwebengine/default.nix           | 3 ++-
 pkgs/development/mobile/androidenv/emulator.nix              | 2 +-
 pkgs/development/tools/electron/binary/generic.nix           | 3 ++-
 pkgs/development/tools/nwjs/default.nix                      | 3 ++-
 pkgs/development/web/playwright/chromium-headless-shell.nix  | 4 ++--
 pkgs/development/web/playwright/chromium.nix                 | 3 ++-
 pkgs/tools/security/keybase/gui.nix                          | 3 ++-
 140 files changed, 266 insertions(+), 201 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 3a62bf3484d3..f4ca3d1e4013 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -44,7 +44,7 @@
   xcbutilimage,
   xcbutilcursor,
   libxkbfile,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -179,7 +179,7 @@ let
             libice
             libsm
             libxkbfile
-            libXcomposite
+            libxcomposite
             libXcursor
             libXdamage
             libXfixes
diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index 0b7aa59f0e63..381ae127e8d6 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -17,6 +17,7 @@
   nss,
   nspr,
   xorg,
+  libxcomposite,
   libx11,
   libxkbfile,
   libxcb,
@@ -116,7 +117,7 @@ stdenv.mkDerivation (
             expat
             libxkbcommon
             libx11
-            xorg.libXcomposite
+            libxcomposite
             xorg.libXdamage
             libxcb
             xorg.libXext
diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index aca60de5e5c3..0841003e8382 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -166,7 +166,7 @@ stdenv.mkDerivation (
           with pkgs;
           [
             libx11
-            xorg.libXcomposite
+            libxcomposite
             xorg.libXcursor
             xorg.libXext
             xorg.libXfixes
diff --git a/pkgs/applications/misc/cubocore-packages/corestuff/default.nix b/pkgs/applications/misc/cubocore-packages/corestuff/default.nix
index 895e0b7463d1..dfb4d4f4868d 100644
--- a/pkgs/applications/misc/cubocore-packages/corestuff/default.nix
+++ b/pkgs/applications/misc/cubocore-packages/corestuff/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitLab,
   kdePackages,
-  xorg,
+  libxcomposite,
   cmake,
   ninja,
   libcprime,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     kdePackages.qtbase
     kdePackages.kglobalaccel
-    xorg.libXcomposite
+    libxcomposite
     libcprime
     libcsys
   ];
diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
index be495cb338ea..a54257cc18e3 100644
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ b/pkgs/applications/misc/googleearth-pro/default.nix
@@ -9,7 +9,7 @@
   libGLU,
   libsm,
 
-  libXcomposite,
+  libxcomposite,
   libXi,
   libXrender,
   libx11,
@@ -65,7 +65,7 @@ mkDerivation rec {
     libGLU
     libsm
     libx11
-    libXcomposite
+    libxcomposite
     libXi
     libXrender
     libproxy
diff --git a/pkgs/applications/misc/subsurface/default.nix b/pkgs/applications/misc/subsurface/default.nix
index a2014e91f357..7922e5fd0eb6 100644
--- a/pkgs/applications/misc/subsurface/default.nix
+++ b/pkgs/applications/misc/subsurface/default.nix
@@ -24,7 +24,7 @@
   qtsvg,
   qttools,
   qtpositioning,
-  libXcomposite,
+  libxcomposite,
   bluez,
   writeScript,
 }:
@@ -89,7 +89,7 @@ let
     buildInputs = [
       qtbase
       qtlocation
-      libXcomposite
+      libxcomposite
     ];
 
     dontWrapQtApps = true;
diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 22e804e4edae..ce6c6f2fda23 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -59,7 +59,7 @@ buildFHSEnv {
       libice
       libsm
       libx11
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXdamage
       xorg.libXext
       xorg.libXfixes
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index 1ffa22e29157..96b1f3517638 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -34,7 +34,7 @@
   libva,
   libx11,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -154,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
       libglvnd
       libnotify
       libx11
-      libXcomposite
+      libxcomposite
       libunity
       libuuid
       libva
diff --git a/pkgs/applications/networking/instant-messengers/franz/generic.nix b/pkgs/applications/networking/instant-messengers/franz/generic.nix
index 2da69a595b94..492045c81906 100644
--- a/pkgs/applications/networking/instant-messengers/franz/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/franz/generic.nix
@@ -6,6 +6,7 @@
   autoPatchelfHook,
   dpkg,
   xorg,
+  libxcomposite,
   libx11,
   atk,
   glib,
@@ -73,7 +74,7 @@ stdenv.mkDerivation (
       xorg.libXcursor
       xorg.libXdamage
       xorg.libXrandr
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXext
       xorg.libXfixes
       xorg.libXrender
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index ce1f5800080f..def62439a348 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -15,7 +15,7 @@
   libvpx,
   libx11,
   libXtst,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXext,
   libXrender,
@@ -82,7 +82,7 @@ stdenv.mkDerivation {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libXtst
-    libXcomposite
+    libxcomposite
     libXdamage
     libXext
     libXrender
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index d158e68ccb9f..ebdd018d64ad 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -6,7 +6,7 @@
   fontconfig,
   gccForLibs,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -48,7 +48,7 @@ let
       fontconfig
       gccForLibs
       libx11
-      libXcomposite
+      libxcomposite
       libXcursor
       libXdamage
       libXext
diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
index 094d6250cf79..e5db25f4a5f2 100644
--- a/pkgs/applications/video/streamlink-twitch-gui/bin.nix
+++ b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
@@ -25,6 +25,7 @@
   nss,
   nspr,
   xorg,
+  libxcomposite,
   libx11,
   libxcb,
   streamlink,
@@ -76,7 +77,7 @@ stdenv.mkDerivation rec {
     libuuid
     libx11
     libxcb
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 8779c09358f0..a2bbf2477d6e 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -139,7 +139,7 @@ rec {
     multiPkgs =
       pkgs: with pkgs; [
         desktop-file-utils
-        xorg.libXcomposite
+        libxcomposite
         xorg.libXtst
         xorg.libXrandr
         xorg.libXext
diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
index dc1ec0ab6edf..a8d336addfa6 100644
--- a/pkgs/by-name/_1/_1password-gui/linux.nix
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -19,7 +19,7 @@
   glib,
   gtk3,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXext,
   libXfixes,
@@ -83,7 +83,7 @@ stdenv.mkDerivation {
           glib
           gtk3
           libx11
-          libXcomposite
+          libxcomposite
           libXdamage
           libXext
           libXfixes
diff --git a/pkgs/by-name/ai/airtame/package.nix b/pkgs/by-name/ai/airtame/package.nix
index a71b5a6f1b6f..704a85c5c838 100644
--- a/pkgs/by-name/ai/airtame/package.nix
+++ b/pkgs/by-name/ai/airtame/package.nix
@@ -24,6 +24,7 @@
   vulkan-loader,
   curlWithGnuTls,
   xorg,
+  libxcomposite,
   lib,
   libnotify,
   libappindicator-gtk3,
@@ -35,7 +36,7 @@ let
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXrandr
   ];
 
diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index ef7055dc4fdd..0c8e284816ca 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   alsa-lib,
   xorg,
+  libxcomposite,
   libx11,
   freetype,
   libGLU,
@@ -100,7 +101,7 @@ stdenv.mkDerivation {
   buildInputs = [
     alsa-lib
     libx11
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXext
     xorg.libXinerama
diff --git a/pkgs/by-name/ap/appgate-sdp/package.nix b/pkgs/by-name/ap/appgate-sdp/package.nix
index 403d1fab4200..12574b537f1b 100644
--- a/pkgs/by-name/ap/appgate-sdp/package.nix
+++ b/pkgs/by-name/ap/appgate-sdp/package.nix
@@ -37,6 +37,7 @@
   systemd,
   xdg-utils,
   xorg,
+  libxcomposite,
   libx11,
   libxshmfence,
   libxkbfile,
@@ -74,7 +75,7 @@ let
     systemd
     libx11
     xorg.libXScrnSaver
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
index 9db796681626..403e07a8c44a 100644
--- a/pkgs/by-name/ar/arcan/package.nix
+++ b/pkgs/by-name/ar/arcan/package.nix
@@ -15,7 +15,7 @@
   libGL,
   libx11,
   libxau,
-  libXcomposite,
+  libxcomposite,
   libXdmcp,
   libXfixes,
   libdrm,
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libx11
     libxau
-    libXcomposite
+    libxcomposite
     libXdmcp
     libXfixes
     libdrm
diff --git a/pkgs/by-name/av/avocode/package.nix b/pkgs/by-name/av/avocode/package.nix
index 20713bf4c39c..2e9fae6a8329 100644
--- a/pkgs/by-name/av/avocode/package.nix
+++ b/pkgs/by-name/av/avocode/package.nix
@@ -22,6 +22,7 @@
   udev,
   adwaita-icon-theme,
   xorg,
+  libxcomposite,
   libx11,
   libxshmfence,
   libxcb,
@@ -71,7 +72,7 @@ stdenv.mkDerivation rec {
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXrandr
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXext
     xorg.libXfixes
     xorg.libXrender
diff --git a/pkgs/by-name/az/azuredatastudio/package.nix b/pkgs/by-name/az/azuredatastudio/package.nix
index 4ee4330f2a64..acd6f8c5d7ad 100644
--- a/pkgs/by-name/az/azuredatastudio/package.nix
+++ b/pkgs/by-name/az/azuredatastudio/package.nix
@@ -30,6 +30,7 @@
   systemd,
   wrapGAppsHook3,
   xorg,
+  libxcomposite,
   libx11,
   libxshmfence,
   libxkbfile,
@@ -170,7 +171,7 @@ stdenv.mkDerivation rec {
       libdrm
       libx11
       libxcb
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXdamage
       xorg.libXext
       xorg.libXfixes
diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index 130826712c29..774a61959e25 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -21,6 +21,7 @@
   nss,
   nspr,
   xorg,
+  libxcomposite,
   libx11,
   libxcb,
   alsa-lib,
@@ -68,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     (lib.getLib stdenv.cc.cc)
     libx11
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/bl/bloodhound/package.nix b/pkgs/by-name/bl/bloodhound/package.nix
index 17b555fba1fd..054637f28abc 100644
--- a/pkgs/by-name/bl/bloodhound/package.nix
+++ b/pkgs/by-name/bl/bloodhound/package.nix
@@ -34,6 +34,7 @@
   unzip,
   xdg-utils,
   xorg,
+  libxcomposite,
   libx11,
   libxkbfile,
 }:
@@ -77,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
     udev
     libx11
     xorg.libXScrnSaver
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index b994ac7f3470..d41aefe8f77d 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -33,7 +33,7 @@ let
             libx11
             libxaw
             libxcb
-            xorg.libXcomposite
+            libxcomposite
             xorg.libXcursor
             xorg.libXdmcp
             xorg.libXext
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 9eb7cd79f5cf..4baa380e8d88 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -23,7 +23,7 @@
   qt6,
   libx11,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -114,7 +114,7 @@ let
     libGL
     libxkbcommon
     libXScrnSaver
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index b5809f817ef1..de1574bfdc8f 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -78,7 +78,7 @@ buildFHSEnv {
       pango
       libx11
       libxcb
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXdamage
       xorg.libXext
       xorg.libXfixes
diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index 6d2c65b75b2d..83e03baa9da3 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -22,6 +22,7 @@
   udev,
   systemdLibs,
   xorg,
+  libxcomposite,
   libx11,
   libxshmfence,
   libxcb,
@@ -60,7 +61,7 @@ let
     systemdLibs
     libxcb
     libx11
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/ce/celestegame/package.nix b/pkgs/by-name/ce/celestegame/package.nix
index 38232ada3b1f..46b026c9e14c 100644
--- a/pkgs/by-name/ce/celestegame/package.nix
+++ b/pkgs/by-name/ce/celestegame/package.nix
@@ -133,7 +133,7 @@ buildFHSEnv {
       pipewire
       vulkan-loader
       libx11
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXdamage
       xorg.libXfixes
       xorg.libXext
diff --git a/pkgs/by-name/ci/cinnamon-session/package.nix b/pkgs/by-name/ci/cinnamon-session/package.nix
index f0ff48c356ce..71a63c8f0170 100644
--- a/pkgs/by-name/ci/cinnamon-session/package.nix
+++ b/pkgs/by-name/ci/cinnamon-session/package.nix
@@ -18,6 +18,7 @@
   wrapGAppsHook3,
   xapp,
   xorg,
+  libxcomposite,
   libxau,
   libx11,
   xtrans,
@@ -56,7 +57,7 @@ stdenv.mkDerivation rec {
     xorg.libXext
     xapp
     libxau
-    xorg.libXcomposite
+    libxcomposite
 
     systemd
 
diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
index 731dc00cf435..5c4678d1f41f 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
@@ -21,6 +21,7 @@
   nss,
   wayland,
   xorg,
+  libxcomposite,
   libx11,
   libsm,
   libice,
@@ -85,7 +86,7 @@ let
       libsm
       libx11
       xorg.libXScrnSaver
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXcursor
       xorg.libXdamage
       xorg.libXext
diff --git a/pkgs/by-name/cl/clutter/package.nix b/pkgs/by-name/cl/clutter/package.nix
index 85605a791551..a6eb4a7bb363 100644
--- a/pkgs/by-name/cl/clutter/package.nix
+++ b/pkgs/by-name/cl/clutter/package.nix
@@ -9,7 +9,7 @@
   libXext,
   libXfixes,
   libXdamage,
-  libXcomposite,
+  libxcomposite,
   libXi,
   libxcb,
   cogl,
@@ -60,7 +60,7 @@ stdenv.mkDerivation {
     libXext
     libXfixes
     libXdamage
-    libXcomposite
+    libxcomposite
     libXi
     libxcb
     libinput
diff --git a/pkgs/by-name/co/cogl/package.nix b/pkgs/by-name/co/cogl/package.nix
index e3d1975ac146..91ebf4a7aaa5 100644
--- a/pkgs/by-name/co/cogl/package.nix
+++ b/pkgs/by-name/co/cogl/package.nix
@@ -7,6 +7,7 @@
   glib,
   gdk-pixbuf,
   xorg,
+  libxcomposite,
   libintl,
   pangoSupport ? true,
   pango,
@@ -89,7 +90,7 @@ stdenv.mkDerivation rec {
     libGL
     xorg.libXrandr
     xorg.libXfixes
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXdamage
   ]
   ++ lib.optionals gstreamerSupport [
diff --git a/pkgs/by-name/ct/ctagdrc/package.nix b/pkgs/by-name/ct/ctagdrc/package.nix
index 2a09cc2e6f5b..4d308b84cfb1 100644
--- a/pkgs/by-name/ct/ctagdrc/package.nix
+++ b/pkgs/by-name/ct/ctagdrc/package.nix
@@ -8,7 +8,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdmcp,
   libXext,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     freetype
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdmcp
     libXext
diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index d595de0dc267..76c3a9f55367 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -10,6 +10,7 @@
   dbus,
   libGLU,
   xorg,
+  libxcomposite,
   libx11,
   libsm,
   libice,
@@ -228,7 +229,7 @@ buildFHSEnv {
       libice
       libsm
       libx11
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXcursor
       xorg.libXdamage
       xorg.libXext
diff --git a/pkgs/by-name/de/deezer-enhanced/package.nix b/pkgs/by-name/de/deezer-enhanced/package.nix
index 8cec9ce4b412..d09bee879e33 100644
--- a/pkgs/by-name/de/deezer-enhanced/package.nix
+++ b/pkgs/by-name/de/deezer-enhanced/package.nix
@@ -10,6 +10,7 @@
 
   ### Libs
   xorg,
+  libxcomposite,
   libx11,
   libxcb,
   libxkbcommon,
@@ -50,7 +51,7 @@ stdenvNoCC.mkDerivation rec {
 
     ### Xorg libs
     libx11
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
@@ -93,7 +94,7 @@ stdenvNoCC.mkDerivation rec {
         lib.makeLibraryPath [
           ### Xorg libs
           libx11
-          xorg.libXcomposite
+          libxcomposite
           xorg.libXdamage
           xorg.libXext
           xorg.libXfixes
diff --git a/pkgs/by-name/e1/e16/package.nix b/pkgs/by-name/e1/e16/package.nix
index 1657e3f23923..4bcc8572065c 100644
--- a/pkgs/by-name/e1/e16/package.nix
+++ b/pkgs/by-name/e1/e16/package.nix
@@ -6,7 +6,7 @@
   freetype,
   imlib2,
   libsm,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXext,
   libXfixes,
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     freetype
     imlib2
     libsm
-    libXcomposite
+    libxcomposite
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/el/electron-fiddle/package.nix b/pkgs/by-name/el/electron-fiddle/package.nix
index 102f55ccb3cf..dc145050eb90 100644
--- a/pkgs/by-name/el/electron-fiddle/package.nix
+++ b/pkgs/by-name/el/electron-fiddle/package.nix
@@ -130,7 +130,7 @@ buildFHSEnv {
       nss
       pango
       libx11
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXdamage
       xorg.libXext
       xorg.libXfixes
diff --git a/pkgs/by-name/ex/exodus/package.nix b/pkgs/by-name/ex/exodus/package.nix
index 9ca6639046b2..3da87d7a21d8 100644
--- a/pkgs/by-name/ex/exodus/package.nix
+++ b/pkgs/by-name/ex/exodus/package.nix
@@ -13,6 +13,7 @@
   cairo,
   gdk-pixbuf,
   xorg,
+  libxcomposite,
   libx11,
   libxshmfence,
   libxcb,
@@ -67,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
         gdk-pixbuf
         libx11
         libxcb
-        xorg.libXcomposite
+        libxcomposite
         xorg.libXcursor
         xorg.libXdamage
         xorg.libXext
diff --git a/pkgs/by-name/fa/fastcompmgr/package.nix b/pkgs/by-name/fa/fastcompmgr/package.nix
index 1ce7856e5a7e..eed5459d84ea 100644
--- a/pkgs/by-name/fa/fastcompmgr/package.nix
+++ b/pkgs/by-name/fa/fastcompmgr/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  libxcomposite,
   libx11,
   pkgs,
   lib,
@@ -21,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXdamage
     xorg.libXfixes
     xorg.libXrender
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index c6c422c00027..5cc842f2d2ca 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -22,7 +22,7 @@
   libGL,
   libx11,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -97,7 +97,7 @@ let
     libGL
     libx11
     libXScrnSaver
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/fi/find-cursor/package.nix b/pkgs/by-name/fi/find-cursor/package.nix
index 67584ea997f7..582475b313cd 100644
--- a/pkgs/by-name/fi/find-cursor/package.nix
+++ b/pkgs/by-name/fi/find-cursor/package.nix
@@ -5,7 +5,7 @@
   libx11,
   libXdamage,
   libXrender,
-  libXcomposite,
+  libxcomposite,
   libXext,
   installShellFiles,
   git,
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     libx11
     libXdamage
     libXrender
-    libXcomposite
+    libxcomposite
     libXext
   ];
   preInstall = "mkdir -p $out/share/man/man1";
diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index d01293cc25a1..9d2b64f40aba 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -9,6 +9,7 @@
   ninja,
   cmake,
   xorg,
+  libxcomposite,
   libx11,
   xwininfo,
   xprop,
@@ -145,7 +146,7 @@ stdenv.mkDerivation (finalAttrs: {
     wlroots.buildInputs
     ++ [
       # gamescope uses a custom wlroots branch
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXcursor
       xorg.libXdamage
       xorg.libXext
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index da40f0391925..891f4f141601 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -28,7 +28,7 @@
   libGL,
   libx11,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -133,7 +133,7 @@ let
       cairo
       freetype
       fontconfig
-      libXcomposite
+      libxcomposite
       libXfixes
       libXrender
       gtk3
diff --git a/pkgs/by-name/gl/glava/package.nix b/pkgs/by-name/gl/glava/package.nix
index 3f7f21d6e171..26680d9faf20 100644
--- a/pkgs/by-name/gl/glava/package.nix
+++ b/pkgs/by-name/gl/glava/package.nix
@@ -10,7 +10,7 @@
   libXrandr,
   libXrender,
   libpulseaudio,
-  libXcomposite,
+  libxcomposite,
   enableGlfw ? false,
   glfw,
   runtimeShell,
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     libXrandr
     libXrender
     libpulseaudio
-    libXcomposite
+    libxcomposite
   ]
   ++ optional enableGlfw glfw;
 
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index da587531ca50..a1127734cceb 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -27,7 +27,7 @@
   libkrb5,
   libx11,
   libxcb,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -132,7 +132,7 @@ let
     libpng
     libx11
     libxcb
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index 202d0b94cf1e..6cb123848294 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -7,7 +7,7 @@
   ninja,
   addDriverRunpath,
   pkg-config,
-  libXcomposite,
+  libxcomposite,
   libpulseaudio,
   dbus,
   ffmpeg,
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libXcomposite
+    libxcomposite
     libpulseaudio
     dbus
     ffmpeg
diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index 2221b317b303..82c671322442 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -8,6 +8,7 @@
   icu,
   openssl,
   xorg,
+  libxcomposite,
   libx11,
   libxcb,
   gtk3,
@@ -157,7 +158,7 @@ buildDotnetModule (finalAttrs: {
   runtimeDeps = [
     libz
 
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/he/helio-workstation/package.nix b/pkgs/by-name/he/helio-workstation/package.nix
index b9945eca4a49..0ee78036b677 100644
--- a/pkgs/by-name/he/helio-workstation/package.nix
+++ b/pkgs/by-name/he/helio-workstation/package.nix
@@ -5,6 +5,7 @@
   alsa-lib,
   freetype,
   xorg,
+  libxcomposite,
   libx11,
   curl,
   libGL,
@@ -34,7 +35,7 @@ stdenv.mkDerivation rec {
     xorg.libXinerama
     xorg.libXrandr
     xorg.libXcursor
-    xorg.libXcomposite
+    libxcomposite
     curl
     libGL
     libjack2
diff --git a/pkgs/by-name/he/helm/package.nix b/pkgs/by-name/he/helm/package.nix
index 1b2a0dd0c4b6..ca20a5191160 100644
--- a/pkgs/by-name/he/helm/package.nix
+++ b/pkgs/by-name/he/helm/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   xorg,
+  libxcomposite,
   libx11,
   freetype,
   alsa-lib,
@@ -28,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXext
     xorg.libXinerama
diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
index c5f4f84322a2..0e3ec508f738 100644
--- a/pkgs/by-name/he/hey-mail/package.nix
+++ b/pkgs/by-name/he/hey-mail/package.nix
@@ -31,6 +31,7 @@
   pango,
   cairo,
   xorg,
+  libxcomposite,
   libx11,
   libxcb,
   ffmpeg,
@@ -66,7 +67,7 @@ let
     cairo
     libxcb
     libx11
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index 8bca90c37499..6781dedf7a03 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -53,7 +53,7 @@ buildFHSEnv {
       xorg.libXcursor
       xorg.libXfixes
       xorg.libXrender
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXdamage
       xorg.libXtst
       libxcb
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index 1c4be651ac36..6d96eeb02156 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -16,7 +16,7 @@
   libXcursor,
   libXdamage,
   libXrandr,
-  libXcomposite,
+  libxcomposite,
   libXext,
   libXfixes,
   libXrender,
@@ -56,7 +56,7 @@ let
     libXcursor
     libXdamage
     libXrandr
-    libXcomposite
+    libxcomposite
     libXext
     libXfixes
     libxcb
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index 038e62027219..8c8519b3133a 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -17,7 +17,7 @@
   libice,
   libsm,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXdmcp,
   libXext,
@@ -74,7 +74,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     libice
     libsm
     libx11
-    libXcomposite
+    libxcomposite
     libXdamage
     libXdmcp
     libXext
diff --git a/pkgs/by-name/ke/keeweb/package.nix b/pkgs/by-name/ke/keeweb/package.nix
index c621e7523443..e33bbbbe447c 100644
--- a/pkgs/by-name/ke/keeweb/package.nix
+++ b/pkgs/by-name/ke/keeweb/package.nix
@@ -20,7 +20,7 @@
   libappindicator,
   xdotool,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXext,
   libXrandr,
   libXScrnSaver,
@@ -56,7 +56,7 @@ let
     nss
     udev
     libx11
-    libXcomposite
+    libxcomposite
     libXext
     libXrandr
     libXScrnSaver
diff --git a/pkgs/by-name/li/libaosd/package.nix b/pkgs/by-name/li/libaosd/package.nix
index e24c388f01bf..8e3eab722f89 100644
--- a/pkgs/by-name/li/libaosd/package.nix
+++ b/pkgs/by-name/li/libaosd/package.nix
@@ -6,7 +6,7 @@
   cairo,
   pango,
   libx11,
-  libXcomposite,
+  libxcomposite,
   autoconf,
   automake,
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     cairo
     pango
     libx11
-    libXcomposite
+    libxcomposite
   ];
   enableParallelBuilding = true;
 
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 6ddfbeaca67a..2f3cb3b85bf8 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -41,7 +41,7 @@ let
       libxaw
       xorg.libXi
       xorg.libXcursor
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXfixes
       xorg.libXtst
       xorg.libXScrnSaver
diff --git a/pkgs/by-name/ma/maim/package.nix b/pkgs/by-name/ma/maim/package.nix
index 7ee140db3357..bbbf7b8952e9 100644
--- a/pkgs/by-name/ma/maim/package.nix
+++ b/pkgs/by-name/ma/maim/package.nix
@@ -15,7 +15,7 @@
   libXext,
   libXfixes,
   libXrandr,
-  libXcomposite,
+  libxcomposite,
   slop,
   icu,
 }:
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     libXext
     libXfixes
     libXrandr
-    libXcomposite
+    libxcomposite
     slop
     icu
   ];
diff --git a/pkgs/by-name/ma/mathematica/generic.nix b/pkgs/by-name/ma/mathematica/generic.nix
index 7f38e11986b0..a14eff8b3df5 100644
--- a/pkgs/by-name/ma/mathematica/generic.nix
+++ b/pkgs/by-name/ma/mathematica/generic.nix
@@ -46,6 +46,7 @@
   xcbutilkeysyms,
   xkeyboard_config,
   xorg,
+  libxcomposite,
   libx11,
   libsm,
   libice,
@@ -123,7 +124,7 @@ stdenv.mkDerivation {
     libsm
     libx11
     xorg.libXScrnSaver
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index ee4c016d5162..2fbd7b73f754 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -27,7 +27,7 @@
   libkrb5,
   libx11,
   libxcb,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -124,7 +124,7 @@ let
     libpng
     libx11
     libxcb
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index 3e671403c342..48ce473c8ad7 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -9,6 +9,7 @@
   runtimeShell,
   gtk3,
   xorg,
+  libxcomposite,
   libx11,
   libxshmfence,
   libxkbfile,
@@ -95,7 +96,7 @@ let
     systemd
     libx11
     xorg.libXScrnSaver
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index b74daca853cf..448e5e5c3090 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -21,6 +21,7 @@
   libGL,
   wayland,
   xorg,
+  libxcomposite,
   libx11,
   libxshmfence,
   libxcb,
@@ -54,7 +55,7 @@ let
     libgbm
     libx11
     xorg.libXScrnSaver
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index 984a1edcdc8e..a69859cd4abf 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -22,6 +22,7 @@
   nss,
   pango,
   xorg,
+  libxcomposite,
   libx11,
   libxcb,
   writeScript,
@@ -61,7 +62,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     nss
     pango
     libx11
-    xorg.libXcomposite
+    libxcomposite
     libxcb
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index 1d5438edc8ba..a3a019042bc5 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -20,7 +20,7 @@
   libxcvt,
   libGL,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -162,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
     # X11 client
     gtk4
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/mu/mutter46/package.nix b/pkgs/by-name/mu/mutter46/package.nix
index 3db8f0623afd..0b55004923f0 100644
--- a/pkgs/by-name/mu/mutter46/package.nix
+++ b/pkgs/by-name/mu/mutter46/package.nix
@@ -17,7 +17,7 @@
   libxcvt,
   libice,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -152,7 +152,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk4
     libice
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/ne/neuron/package.nix b/pkgs/by-name/ne/neuron/package.nix
index 512b626a33a3..ff0424025286 100644
--- a/pkgs/by-name/ne/neuron/package.nix
+++ b/pkgs/by-name/ne/neuron/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   readline,
   xorg,
+  libxcomposite,
   libx11,
   mpi,
   cmake,
@@ -44,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = optionals useIv [
     libx11.dev
-    xorg.libXcomposite.dev
+    libxcomposite.dev
     xorg.libXext.dev
   ];
 
diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index e72a56de7ba0..b7bb58090985 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -9,6 +9,7 @@
   nss,
   cairo,
   xorg,
+  libxcomposite,
   libx11,
   libxkbcommon,
   alsa-lib,
@@ -93,7 +94,7 @@ let
       libGL
       libglvnd
       libx11
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXdamage
       xorg.libXrandr
       xorg.libXfixes
diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index 80d19cd52a4a..a801a6fa3c6b 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxcomposite,
   libx11,
   libsm,
   libice,
@@ -79,7 +80,7 @@ let
     libsm
     libx11
     libxcb
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/by-name/nx/nx-libs/package.nix b/pkgs/by-name/nx/nx-libs/package.nix
index 055582a9682e..13d08658ae2e 100644
--- a/pkgs/by-name/nx/nx-libs/package.nix
+++ b/pkgs/by-name/nx/nx-libs/package.nix
@@ -12,6 +12,7 @@
   pkg-config,
   which,
   xorg,
+  libxcomposite,
   font-util,
   xkbcomp,
   pixman,
@@ -51,7 +52,7 @@ stdenv.mkDerivation rec {
     libpng
     libxml2
     font-util
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXdamage
     xorg.libXdmcp
     xorg.libXext
diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index ad20020c43c7..8c559000f22d 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -36,6 +36,7 @@
   wrapGAppsHook3,
   xkeyboard_config,
   xorg,
+  libxcomposite,
   libx11,
   libxcb,
 }:
@@ -110,7 +111,7 @@ let
       qt5.qtwayland
       libx11
       libxcb
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXcursor
       xorg.libXdamage
       xorg.libXext
diff --git a/pkgs/by-name/pe/pencil/package.nix b/pkgs/by-name/pe/pencil/package.nix
index c1d7e332eedd..84fcaf52d7e5 100644
--- a/pkgs/by-name/pe/pencil/package.nix
+++ b/pkgs/by-name/pe/pencil/package.nix
@@ -24,6 +24,7 @@
   nss,
   pango,
   xorg,
+  libxcomposite,
   libx11,
   libxcb,
   systemd,
@@ -52,7 +53,7 @@ let
     libx11
     libxcb
     xorg.libXScrnSaver
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
index 1c7f25314eca..a85a1484e0ea 100644
--- a/pkgs/by-name/pi/pixinsight/package.nix
+++ b/pkgs/by-name/pi/pixinsight/package.nix
@@ -28,6 +28,7 @@
   libxkbcommon,
   libxcb,
   xorg,
+  libxcomposite,
   libx11,
   xrandr,
   libxkbfile,
@@ -157,7 +158,7 @@ let
         xorg.libXdamage
         xrandr
         xorg.libXtst
-        xorg.libXcomposite
+        libxcomposite
         xorg.libXext
         xorg.libXfixes
         xorg.libXrandr
diff --git a/pkgs/by-name/pl/planetary_annihilation/package.nix b/pkgs/by-name/pl/planetary_annihilation/package.nix
index 6b8530dacdf9..15f9e01f7fb2 100644
--- a/pkgs/by-name/pl/planetary_annihilation/package.nix
+++ b/pkgs/by-name/pl/planetary_annihilation/package.nix
@@ -19,6 +19,7 @@
   curl,
   systemd,
   xorg,
+  libxcomposite,
   libx11,
   requireFile,
 }:
@@ -61,7 +62,7 @@ stdenv.mkDerivation rec {
         pango
         udev
         libx11
-        xorg.libXcomposite
+        libxcomposite
         alsa-lib
         atk
         nspr
diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index ab07b99be78b..a127774b1c3e 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -30,6 +30,7 @@
   wrapGAppsHook3,
   xdg-utils,
   xorg,
+  libxcomposite,
   libx11,
   libxcb,
 }:
@@ -81,7 +82,7 @@ stdenv.mkDerivation rec {
     vulkan-loader # may help with nvidia users
     libx11
     libxcb
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index cfd2aed08924..74a89c4de199 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -21,6 +21,7 @@
   writeShellScript,
   xkeyboard_config,
   xorg,
+  libxcomposite,
   xrandr,
   libxshmfence,
 }:
@@ -67,7 +68,7 @@ let
       minizip
       nss
       stdenv.cc.cc
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXdamage
       xorg.libXinerama
       xorg.libXrandr
diff --git a/pkgs/by-name/pl/plex-htpc/package.nix b/pkgs/by-name/pl/plex-htpc/package.nix
index 4de9bff770ea..8a4f856881d2 100644
--- a/pkgs/by-name/pl/plex-htpc/package.nix
+++ b/pkgs/by-name/pl/plex-htpc/package.nix
@@ -21,6 +21,7 @@
   writeShellScript,
   xkeyboard_config,
   xorg,
+  libxcomposite,
   xrandr,
   libxshmfence,
 }:
@@ -67,7 +68,7 @@ let
       minizip
       nss
       stdenv.cc.cc
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXdamage
       xorg.libXinerama
       xorg.libXrandr
diff --git a/pkgs/by-name/pl/pluginval/package.nix b/pkgs/by-name/pl/pluginval/package.nix
index 0151308a8a78..ee4654d74ce8 100644
--- a/pkgs/by-name/pl/pluginval/package.nix
+++ b/pkgs/by-name/pl/pluginval/package.nix
@@ -8,7 +8,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdmcp,
   libXext,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     freetype
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdmcp
     libXext
diff --git a/pkgs/by-name/po/polar-bookshelf/package.nix b/pkgs/by-name/po/polar-bookshelf/package.nix
index 8796298f91f2..67a01093f683 100644
--- a/pkgs/by-name/po/polar-bookshelf/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf/package.nix
@@ -20,7 +20,7 @@
   libXcursor,
   libXdamage,
   libXrandr,
-  libXcomposite,
+  libxcomposite,
   libXext,
   libXfixes,
   libXrender,
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
     libXcursor
     libXdamage
     libXrandr
-    libXcomposite
+    libxcomposite
     libXext
     libXfixes
     libXrender
diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index c3e2ea5bda34..5c60dfce51ba 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -20,7 +20,7 @@
   gtk3,
   libx11,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
     gtk3
     libx11
     libXScrnSaver
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/po/positron-bin/package.nix b/pkgs/by-name/po/positron-bin/package.nix
index 8c7ca47655a3..492a628b410e 100644
--- a/pkgs/by-name/po/positron-bin/package.nix
+++ b/pkgs/by-name/po/positron-bin/package.nix
@@ -19,6 +19,7 @@
   openssl,
   stdenv,
   xorg,
+  libxcomposite,
   libx11,
   libxkbfile,
 }:
@@ -60,7 +61,7 @@ stdenv.mkDerivation {
     stdenv.cc.cc
     openssl
     libx11
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXdamage
     libxkbfile
   ]
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index accfad694de6..5a16acec2702 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -18,7 +18,7 @@
   glib,
   gtk3,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -126,7 +126,7 @@ stdenv.mkDerivation {
           libsecret
           libuuid
           libx11
-          libXcomposite
+          libxcomposite
           libXcursor
           libXdamage
           libXext
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index 48fdafb2d92f..c5c4bb444bac 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -26,7 +26,7 @@
   libuuid,
   libx11,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -102,7 +102,7 @@ stdenv.mkDerivation rec {
     gtk3
     libnotify
     libx11
-    libXcomposite
+    libxcomposite
     libuuid
     libXcursor
     libXdamage
diff --git a/pkgs/by-name/pr/prl-tools/package.nix b/pkgs/by-name/pr/prl-tools/package.nix
index 60c5ad6fe9ad..d6c7171bf5b2 100644
--- a/pkgs/by-name/pr/prl-tools/package.nix
+++ b/pkgs/by-name/pr/prl-tools/package.nix
@@ -20,6 +20,7 @@
   util-linux,
   wayland,
   xorg,
+  libxcomposite,
   libx11,
 }:
 
@@ -68,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     fuse
     glib
     libx11
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXext
     xorg.libXrandr
     xorg.libXi
diff --git a/pkgs/by-name/pu/pulsar/package.nix b/pkgs/by-name/pu/pulsar/package.nix
index c824cde467f4..75da1d8f1358 100644
--- a/pkgs/by-name/pu/pulsar/package.nix
+++ b/pkgs/by-name/pu/pulsar/package.nix
@@ -19,6 +19,7 @@
   nss,
   nspr,
   xorg,
+  libxcomposite,
   libx11,
   libxshmfence,
   libxkbfile,
@@ -68,7 +69,7 @@ let
     libdrm
     libx11
     libxcb
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/by-name/qd/qdelay/package.nix b/pkgs/by-name/qd/qdelay/package.nix
index 50832ee61690..b1201457e1e1 100644
--- a/pkgs/by-name/qd/qdelay/package.nix
+++ b/pkgs/by-name/qd/qdelay/package.nix
@@ -8,7 +8,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdmcp,
   libXext,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.isLinux [
     alsa-lib
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdmcp
     libXext
diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
index 9eec7ba2ba44..cee37790fd72 100644
--- a/pkgs/by-name/qq/qqmusic/package.nix
+++ b/pkgs/by-name/qq/qqmusic/package.nix
@@ -28,6 +28,7 @@
   pciutils,
   udev,
   xorg,
+  libxcomposite,
   libx11,
   libxcb,
 }:
@@ -73,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     udev
     libx11
     libxcb
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/by-name/ra/ragnarwm/package.nix b/pkgs/by-name/ra/ragnarwm/package.nix
index 9952dab49948..d2db66f4d2a1 100644
--- a/pkgs/by-name/ra/ragnarwm/package.nix
+++ b/pkgs/by-name/ra/ragnarwm/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libXft,
   libXcursor,
-  libXcomposite,
+  libxcomposite,
   conf ? null,
   nixosTests,
 }:
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXft
     libXcursor
-    libXcomposite
+    libxcomposite
   ];
 
   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc" ];
diff --git a/pkgs/by-name/re/react-native-debugger/package.nix b/pkgs/by-name/re/react-native-debugger/package.nix
index 754bf73f891e..a94955a6ea41 100644
--- a/pkgs/by-name/re/react-native-debugger/package.nix
+++ b/pkgs/by-name/re/react-native-debugger/package.nix
@@ -5,6 +5,7 @@
   unzip,
   cairo,
   xorg,
+  libxcomposite,
   libx11,
   libxcb,
   gdk-pixbuf,
@@ -62,7 +63,7 @@ let
     xorg.libXi
     xorg.libXdamage
     xorg.libXrandr
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXfixes
     xorg.libXrender
     xorg.libXScrnSaver
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
index ed0d42ff893f..e2aa268bbee8 100644
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ b/pkgs/by-name/ro/roam-research/linux.nix
@@ -14,7 +14,7 @@
   gtk3,
   libx11,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -49,7 +49,7 @@ let
     glib
     gtk3
     libx11
-    libXcomposite
+    libxcomposite
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/sa/saleae-logic-2/package.nix b/pkgs/by-name/sa/saleae-logic-2/package.nix
index 6c82b1094d6e..ac76a1b98570 100644
--- a/pkgs/by-name/sa/saleae-logic-2/package.nix
+++ b/pkgs/by-name/sa/saleae-logic-2/package.nix
@@ -43,7 +43,7 @@ appimageTools.wrapType2 {
       glib
       libx11
       libxcb
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXcursor
       xorg.libXdamage
       xorg.libXext
diff --git a/pkgs/by-name/sc/scrot/package.nix b/pkgs/by-name/sc/scrot/package.nix
index 4e217d52544b..c4b74b7eea46 100644
--- a/pkgs/by-name/sc/scrot/package.nix
+++ b/pkgs/by-name/sc/scrot/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libXext,
   libXfixes,
-  libXcomposite,
+  libxcomposite,
   libXinerama,
   pkg-config,
   libbsd,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     libx11
     libXext
     libXfixes
-    libXcomposite
+    libxcomposite
     libXinerama
     libbsd
   ];
diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
index 977df2ef1d71..0b4c693c2d1e 100644
--- a/pkgs/by-name/sg/sg-323/package.nix
+++ b/pkgs/by-name/sg/sg-323/package.nix
@@ -8,7 +8,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdmcp,
   libXext,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.isLinux [
     alsa-lib
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdmcp
     libXext
diff --git a/pkgs/by-name/si/sidequest/package.nix b/pkgs/by-name/si/sidequest/package.nix
index dc4d9720fed9..bf202f1725a1 100644
--- a/pkgs/by-name/si/sidequest/package.nix
+++ b/pkgs/by-name/si/sidequest/package.nix
@@ -21,6 +21,7 @@
   nspr,
   libdrm,
   xorg,
+  libxcomposite,
   libx11,
   libxkbfile,
   libxcb,
@@ -98,7 +99,7 @@ let
             libdrm
             libx11
             libxcb
-            xorg.libXcomposite
+            libxcomposite
             xorg.libXdamage
             xorg.libXext
             xorg.libXfixes
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index a3c04001ef5f..4c48699e56a5 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -29,7 +29,7 @@
   libXcursor,
   libXdamage,
   libXrandr,
-  libXcomposite,
+  libxcomposite,
   libXext,
   libXfixes,
   libXrender,
@@ -170,7 +170,7 @@ stdenv.mkDerivation rec {
     gtk3
     libx11
     libXScrnSaver
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/sk/skippy-xd/package.nix b/pkgs/by-name/sk/skippy-xd/package.nix
index f7d9efa4cfe3..0ee88e9bcf35 100644
--- a/pkgs/by-name/sk/skippy-xd/package.nix
+++ b/pkgs/by-name/sk/skippy-xd/package.nix
@@ -5,7 +5,7 @@
   xorgproto,
   libx11,
   libXft,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXext,
   libXinerama,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorgproto
     libx11
     libXft
-    libXcomposite
+    libxcomposite
     libXdamage
     libXext
     libXinerama
diff --git a/pkgs/by-name/sl/slack/linux.nix b/pkgs/by-name/sl/slack/linux.nix
index 541a46de750d..39da6c6fe875 100644
--- a/pkgs/by-name/sl/slack/linux.nix
+++ b/pkgs/by-name/sl/slack/linux.nix
@@ -41,6 +41,7 @@
   wayland,
   xdg-utils,
   xorg,
+  libxcomposite,
   libx11,
   libxshmfence,
   libxkbfile,
@@ -88,7 +89,7 @@ stdenv.mkDerivation rec {
       wayland
       libx11
       xorg.libXScrnSaver
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXcursor
       xorg.libXdamage
       xorg.libXext
diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index e72fe819b296..66427c8c5a84 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -21,7 +21,7 @@
   libgbm,
   libx11,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
     glib
     gtk3
     libx11
-    libXcomposite
+    libxcomposite
     libxshmfence
     libXcursor
     libXdamage
diff --git a/pkgs/by-name/so/socalabs-papu/package.nix b/pkgs/by-name/so/socalabs-papu/package.nix
index 13d092d0bf7c..07bbd60bed69 100644
--- a/pkgs/by-name/so/socalabs-papu/package.nix
+++ b/pkgs/by-name/so/socalabs-papu/package.nix
@@ -8,7 +8,7 @@
   copyDesktopItems,
   makeDesktopItem,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXinerama,
   libXrandr,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     alsa-lib
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/so/socalabs-rp2a03/package.nix b/pkgs/by-name/so/socalabs-rp2a03/package.nix
index e5d05ca45960..18582b4d6753 100644
--- a/pkgs/by-name/so/socalabs-rp2a03/package.nix
+++ b/pkgs/by-name/so/socalabs-rp2a03/package.nix
@@ -8,7 +8,7 @@
   copyDesktopItems,
   makeDesktopItem,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXinerama,
   libXrandr,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     alsa-lib
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/so/socalabs-sid/package.nix b/pkgs/by-name/so/socalabs-sid/package.nix
index 3ad5289860ab..a7aa250231d4 100644
--- a/pkgs/by-name/so/socalabs-sid/package.nix
+++ b/pkgs/by-name/so/socalabs-sid/package.nix
@@ -8,6 +8,7 @@
   copyDesktopItems,
   makeDesktopItem,
   xorg,
+  libxcomposite,
   libx11,
   xvfb,
   freetype,
@@ -74,7 +75,7 @@ stdenv.mkDerivation {
   buildInputs = [
     alsa-lib
     libx11
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXinerama
     xorg.libXrandr
diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
index c77f4e3c456d..d1efa19b2d3a 100644
--- a/pkgs/by-name/so/socalabs-sn76489/package.nix
+++ b/pkgs/by-name/so/socalabs-sn76489/package.nix
@@ -8,7 +8,7 @@
   copyDesktopItems,
   makeDesktopItem,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXinerama,
   libXrandr,
@@ -75,7 +75,7 @@ stdenv.mkDerivation {
   buildInputs = [
     alsa-lib
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
index 7f39bd08ae9a..40731e445944 100644
--- a/pkgs/by-name/so/socalabs-voc/package.nix
+++ b/pkgs/by-name/so/socalabs-voc/package.nix
@@ -8,7 +8,7 @@
   copyDesktopItems,
   makeDesktopItem,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXinerama,
   libXrandr,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     alsa-lib
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index dbe2ab6b1816..915762f07662 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxcomposite,
   libx11,
   libsm,
   libice,
@@ -88,7 +89,7 @@ let
     libsm
     libx11
     libxcb
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/by-name/st/staruml/package.nix b/pkgs/by-name/st/staruml/package.nix
index 2388dc8b45d8..28fc37386036 100644
--- a/pkgs/by-name/st/staruml/package.nix
+++ b/pkgs/by-name/st/staruml/package.nix
@@ -9,6 +9,7 @@
   glib,
   systemd,
   xorg,
+  libxcomposite,
   libx11,
   libxshmfence,
   libxcb,
@@ -81,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
           xorg.libXdamage
           libx11
           libxcb
-          xorg.libXcomposite
+          libxcomposite
           xorg.libXcursor
           xorg.libXext
           xorg.libXfixes
diff --git a/pkgs/by-name/st/stm32cubemx/package.nix b/pkgs/by-name/st/stm32cubemx/package.nix
index c4b920204cb9..ae520f5891d0 100644
--- a/pkgs/by-name/st/stm32cubemx/package.nix
+++ b/pkgs/by-name/st/stm32cubemx/package.nix
@@ -132,7 +132,7 @@ buildFHSEnv {
       pango
       libx11
       libxcb
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXdamage
       xorg.libXext
       xorg.libXfixes
diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
index 53ed7ca6705b..e383f552a9d3 100644
--- a/pkgs/by-name/ta/tana/package.nix
+++ b/pkgs/by-name/ta/tana/package.nix
@@ -1,7 +1,7 @@
 {
   libx11,
   libxcb,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXext,
   libXfixes,
@@ -47,7 +47,7 @@ let
     libdrm
     libx11
     libxcb
-    libXcomposite
+    libxcomposite
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index 2b15f9f67627..bc6126f35a32 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -28,7 +28,7 @@
   nspr,
   libx11,
   libxcb,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXext,
   libXfixes,
@@ -64,7 +64,7 @@ let
     nspr
     libx11
     libxcb
-    libXcomposite
+    libxcomposite
     libXdamage
     libXext
     libXfixes
diff --git a/pkgs/by-name/ti/tint2/package.nix b/pkgs/by-name/ti/tint2/package.nix
index 8298582e3797..5a3b4177d2bb 100644
--- a/pkgs/by-name/ti/tint2/package.nix
+++ b/pkgs/by-name/ti/tint2/package.nix
@@ -13,7 +13,7 @@
   gtk3,
   libXinerama,
   libXrender,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libx11,
   libXrandr,
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     gtk3
     libXinerama
     libXrender
-    libXcomposite
+    libxcomposite
     libXdamage
     libx11
     libXrandr
diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index 26d30fdd118d..c05504d222a6 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -22,7 +22,7 @@
   libXi,
   libGL,
   bash,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXfixes,
   libXtst,
@@ -92,7 +92,7 @@ buildFHSEnv {
     libGL
     procps
     cairo
-    libXcomposite
+    libxcomposite
     libXdamage
     libXfixes
     libXtst
diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
index 96bb7bb3dfd1..2586ae466e64 100644
--- a/pkgs/by-name/ty/typora/package.nix
+++ b/pkgs/by-name/ty/typora/package.nix
@@ -89,7 +89,7 @@ let
         libx11
         xorg.libXcursor
         xorg.libXrandr
-        xorg.libXcomposite
+        libxcomposite
         xorg.libXdamage
         xorg.libXext
         xorg.libXfixes
diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index d5c55cf381b0..8bc475025a1d 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
         dbus
         at-spi2-core
         pango
-        xorg.libXcomposite
+        libxcomposite
         xorg.libXext
         xorg.libXdamage
         xorg.libXfixes
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index c6f0ed9457b9..8653295496d9 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -25,7 +25,7 @@
   libuuid,
   libx11,
   libxcb,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
     libuuid
     libx11
     libxcb
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index 96299e9aa204..6ab1766df9cc 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -56,6 +56,7 @@
   wavpack,
   wayland,
   xorg,
+  libxcomposite,
   libx11,
   libsm,
   libice,
@@ -140,7 +141,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libsm
     libx11
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXext
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index cc8f70ff7eb5..b20be5ccc32e 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -15,7 +15,7 @@
   libXi,
   libXcursor,
   libXScrnSaver,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXtst,
   libXrandr,
@@ -117,7 +117,7 @@ stdenv.mkDerivation rec {
     libXcursor
     libXfixes
     libXScrnSaver
-    libXcomposite
+    libxcomposite
     libXdamage
     libXtst
     libXrandr
diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 1bc9bc9e5432..2e290a56ffd9 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -20,6 +20,7 @@
   libGL,
   numactl,
   xorg,
+  libxcomposite,
   libxau,
   libx11,
   kmod,
@@ -110,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     numactl
     libx11
     libxau
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXdmcp
diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index 2185a9b71fe3..6513226bfc29 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -12,7 +12,7 @@
   pango,
   cairo,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXext,
   libXfixes,
@@ -81,7 +81,7 @@ let
       pango
       cairo
       libx11
-      libXcomposite
+      libxcomposite
       libXdamage
       libXext
       libXfixes
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index ad744ca8ca95..ef6e11936711 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -34,7 +34,7 @@
   pango,
   zlib,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXext,
@@ -100,7 +100,7 @@ stdenv.mkDerivation rec {
     libxkbcommon
     libxcrypt-legacy
     libx11
-    libXcomposite
+    libxcomposite
     libXcursor
     libXdamage
     libXext
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index 960f9c7050d0..7c5da28bddef 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -7,6 +7,7 @@
   nss,
   nspr,
   xorg,
+  libxcomposite,
   libx11,
   libsm,
   libice,
@@ -90,7 +91,7 @@ let
     xorg.libXcursor
     xorg.libXfixes
     xorg.libXScrnSaver
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXdamage
     xorg.libXtst
     xorg.libXrandr
diff --git a/pkgs/by-name/we/weylus/package.nix b/pkgs/by-name/we/weylus/package.nix
index 252b48e911af..b4cb37780cfe 100644
--- a/pkgs/by-name/we/weylus/package.nix
+++ b/pkgs/by-name/we/weylus/package.nix
@@ -10,6 +10,7 @@
   libva,
   gst_all_1,
   xorg,
+  libxcomposite,
   libdrm,
   pkg-config,
   pango,
@@ -50,7 +51,7 @@ rustPlatform.buildRustPackage {
     xorg.libXfixes
     xorg.libXtst
     xorg.libXrandr
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXi
     xorg.libXv
     pango
diff --git a/pkgs/by-name/xf/xfdashboard/package.nix b/pkgs/by-name/xf/xfdashboard/package.nix
index 0ffd6e353ce2..cdb8f0ebb940 100644
--- a/pkgs/by-name/xf/xfdashboard/package.nix
+++ b/pkgs/by-name/xf/xfdashboard/package.nix
@@ -9,7 +9,7 @@
   wrapGAppsHook3,
   clutter,
   gettext,
-  libXcomposite,
+  libxcomposite,
   libXinerama,
   libXdamage,
   libx11,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk3
     libx11
-    libXcomposite
+    libxcomposite
     libXdamage
     libXinerama
     libwnck
diff --git a/pkgs/by-name/xm/xmind/package.nix b/pkgs/by-name/xm/xmind/package.nix
index f8ec8c257220..67b94a0f1450 100644
--- a/pkgs/by-name/xm/xmind/package.nix
+++ b/pkgs/by-name/xm/xmind/package.nix
@@ -18,6 +18,7 @@
   alsa-lib,
   expat,
   xorg,
+  libxcomposite,
   libx11,
   libxkbfile,
   libxcb,
@@ -45,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     xorg.libXext
     libxcb
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXdamage
     xorg.libXfixes
     xorg.libXrandr
diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index 493cf8643969..27c24a0b9909 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -16,7 +16,7 @@
   libXdamage,
   libXfixes,
   libxcb,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXi,
   libXrender,
@@ -76,7 +76,7 @@ stdenvNoCC.mkDerivation rec {
     libXdamage
     libXfixes
     libxcb
-    libXcomposite
+    libxcomposite
     libXcursor
     libXi
     libXrender
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index 5fb2c61cb0d5..95c874360b9d 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -42,6 +42,7 @@
   xauth,
   xdg-utils,
   xorg,
+  libxcomposite,
   libx11,
   xorgproto,
   libxkbfile,
@@ -132,7 +133,7 @@ effectiveBuildPythonApplication rec {
 
   buildInputs = [
     libx11
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXdamage
     xorg.libXfixes
     xorg.libXi
diff --git a/pkgs/by-name/xs/xsecurelock/package.nix b/pkgs/by-name/xs/xsecurelock/package.nix
index 0f46f1075629..3a7b82a9cc65 100644
--- a/pkgs/by-name/xs/xsecurelock/package.nix
+++ b/pkgs/by-name/xs/xsecurelock/package.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
   pkg-config,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXft,
   libXmu,
   libXrandr,
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXcomposite
+    libxcomposite
     libXft
     libXmu
     libXrandr
diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index a0b96749b790..bacb3ccf1f9a 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -197,7 +197,7 @@ let
       pkgs.util-linux
       pkgs.wayland
       pkgs.libx11
-      pkgs.xorg.libXcomposite
+      pkgs.libxcomposite
       pkgs.xorg.libXdamage
       pkgs.xorg.libXext
       pkgs.xorg.libXfixes
diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
index cb7b34bfb5bc..7b3ed8f6473b 100644
--- a/pkgs/by-name/zo/zotero-beta/package.nix
+++ b/pkgs/by-name/zo/zotero-beta/package.nix
@@ -13,6 +13,7 @@
   gtk3,
   libGL,
   xorg,
+  libxcomposite,
   libx11,
   libxcb,
   libgbm,
@@ -47,7 +48,7 @@ stdenv.mkDerivation rec {
       gtk3
       libGL
       libx11
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXcursor
       xorg.libXdamage
       xorg.libXext
diff --git a/pkgs/by-name/zo/zotero/linux.nix b/pkgs/by-name/zo/zotero/linux.nix
index 557515b1c384..3d7fcc66f158 100644
--- a/pkgs/by-name/zo/zotero/linux.nix
+++ b/pkgs/by-name/zo/zotero/linux.nix
@@ -16,6 +16,7 @@
   libGL,
   libva,
   xorg,
+  libxcomposite,
   libx11,
   libxcb,
   libgbm,
@@ -54,7 +55,7 @@ stdenv.mkDerivation rec {
         libGL
         libva
         libx11
-        xorg.libXcomposite
+        libxcomposite
         xorg.libXcursor
         xorg.libXdamage
         xorg.libXext
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index 85b5682dbcd8..cacf7f8190cf 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -54,6 +54,7 @@
   wayland-scanner,
   writeText,
   xorg,
+  libxcomposite,
   libx11,
   xorgproto,
   libxcb,
@@ -137,7 +138,7 @@ stdenv.mkDerivation rec {
     util-linux
     wayland
     xorg.libXScrnSaver
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/development/interpreters/python/conda/default.nix b/pkgs/development/interpreters/python/conda/default.nix
index 502afd9b8821..80621eee2bd7 100644
--- a/pkgs/development/interpreters/python/conda/default.nix
+++ b/pkgs/development/interpreters/python/conda/default.nix
@@ -19,7 +19,7 @@
       xorg.libXi
       xorg.libXrender
       xorg.libXrandr
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXcursor
       xorg.libXtst
       xorg.libXScrnSaver
diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
index c8c62632c9ef..af187922aff9 100644
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ b/pkgs/development/libraries/gtk/2.x.nix
@@ -12,7 +12,7 @@
   gettext,
   glib,
   gobject-introspection,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXdamage,
   libXi,
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     pango
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin) [
-    libXcomposite
+    libxcomposite
     libXcursor
     libXi
     libXrandr
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index 74cc8593a638..8aaddbcc940c 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -30,6 +30,7 @@
   compileSchemas ? stdenv.hostPlatform.emulatorAvailable buildPackages,
   fribidi,
   xorg,
+  libxcomposite,
   libsm,
   libice,
   libepoxy,
@@ -166,7 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals x11Support [
     libice
     libsm
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXfixes
diff --git a/pkgs/development/libraries/intel-oneapi/base.nix b/pkgs/development/libraries/intel-oneapi/base.nix
index 8f3a6c2787d1..1d78cfca6073 100644
--- a/pkgs/development/libraries/intel-oneapi/base.nix
+++ b/pkgs/development/libraries/intel-oneapi/base.nix
@@ -11,6 +11,7 @@
   libdrm,
   elfutils,
   xorg,
+  libxcomposite,
   libx11,
   libxcb,
   glib,
@@ -92,7 +93,7 @@ intel-oneapi.mkIntelOneApi (finalAttrs: {
       xorg.libXxf86vm
       xorg.libXext
       libxcb
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXdamage
       xorg.libXfixes
       xorg.libXrandr
@@ -139,7 +140,7 @@ intel-oneapi.mkIntelOneApi (finalAttrs: {
       libx11
       xorg.libXext
       libxcb
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXdamage
       xorg.libXfixes
       xorg.libXrandr
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index c6eb608423ae..679691d23975 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -27,7 +27,7 @@
   icu,
   libdrm,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXcursor,
   libXext,
   libXi,
@@ -125,7 +125,7 @@ stdenv.mkDerivation (
 
           # X11 libs
           libx11
-          libXcomposite
+          libxcomposite
           libXext
           libXi
           libXrender
diff --git a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
index 1efc6d31a029..b6023b700ec5 100644
--- a/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtwebengine.nix
@@ -21,6 +21,7 @@
   pkgsBuildBuild,
 
   xorg,
+  libxcomposite,
   xrandr,
   libxkbfile,
   libpciaccess,
@@ -386,7 +387,7 @@ qtModule (
       libXrandr
       libpciaccess
       libXtst
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXdamage
       libdrm
       libxkbfile
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 86caed73e1a9..badb62f20fe2 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -40,7 +40,7 @@
   harfbuzz,
   icu,
   libx11,
-  libXcomposite,
+  libxcomposite,
   libXext,
   libXi,
   libXrender,
@@ -145,7 +145,7 @@ stdenv.mkDerivation rec {
     freetype
     # X11 libs
     libx11
-    libXcomposite
+    libxcomposite
     libXext
     libXi
     libXrender
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index 71c9893734bc..ca0531cc8839 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -16,6 +16,7 @@
   which,
   nodejs,
   xorg,
+  libxcomposite,
   xrandr,
   libxkbfile,
   libpciaccess,
@@ -263,7 +264,7 @@ qtModule {
     libXrandr
     libpciaccess
     libXtst
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXdamage
     libdrm
     libxkbfile
diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index 0844d9f61902..d5c327f8efd0 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -45,7 +45,7 @@ deployAndroidPackage {
       xorg.libXdamage
       xorg.libXfixes
       libxcb
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXcursor
       xorg.libXi
       xorg.libXrender
diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index 64220b9e25bc..00adefb8573c 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -25,6 +25,7 @@
   nss,
   nspr,
   xorg,
+  libxcomposite,
   libx11,
   libxkbfile,
   libxcb,
@@ -106,7 +107,7 @@ let
     nspr
     libx11
     libxcb
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXdamage
     xorg.libXext
     xorg.libXfixes
diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
index 6674064d6c27..558e4db06af7 100644
--- a/pkgs/development/tools/nwjs/default.nix
+++ b/pkgs/development/tools/nwjs/default.nix
@@ -35,6 +35,7 @@
   systemd,
   udev,
   xorg,
+  libxcomposite,
   libx11,
   libxshmfence,
 }:
@@ -68,7 +69,7 @@ let
       pango
       libx11
       xorg.libXScrnSaver
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXcursor
       xorg.libXdamage
       xorg.libXext
diff --git a/pkgs/development/web/playwright/chromium-headless-shell.nix b/pkgs/development/web/playwright/chromium-headless-shell.nix
index 5c76ef66c874..4ce6db72ac55 100644
--- a/pkgs/development/web/playwright/chromium-headless-shell.nix
+++ b/pkgs/development/web/playwright/chromium-headless-shell.nix
@@ -11,7 +11,7 @@
   alsa-lib,
   at-spi2-atk,
   glib,
-  libXcomposite,
+  libxcomposite,
   libXdamage,
   libXfixes,
   libXrandr,
@@ -45,7 +45,7 @@ let
       alsa-lib
       at-spi2-atk
       glib
-      libXcomposite
+      libxcomposite
       libXdamage
       libXfixes
       libXrandr
diff --git a/pkgs/development/web/playwright/chromium.nix b/pkgs/development/web/playwright/chromium.nix
index 3439214ada02..ea8bed0c7fe2 100644
--- a/pkgs/development/web/playwright/chromium.nix
+++ b/pkgs/development/web/playwright/chromium.nix
@@ -32,6 +32,7 @@
   systemd,
   vulkan-loader,
   xorg,
+  libxcomposite,
   libx11,
   libxcb,
   ...
@@ -83,7 +84,7 @@ let
       stdenv.cc.cc.lib
       systemd
       libx11
-      xorg.libXcomposite
+      libxcomposite
       xorg.libXdamage
       xorg.libXext
       xorg.libXfixes
diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index 0314402bae63..d493612377bf 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -23,6 +23,7 @@
   pango,
   systemd,
   xorg,
+  libxcomposite,
   libx11,
   libxcb,
   autoPatchelfHook,
@@ -70,7 +71,7 @@ stdenv.mkDerivation rec {
     systemd
     libx11
     xorg.libXScrnSaver
-    xorg.libXcomposite
+    libxcomposite
     xorg.libXcursor
     xorg.libXdamage
     xorg.libXext
