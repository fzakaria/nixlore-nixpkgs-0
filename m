From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] treewide: rename all references to xorg.libXfixes to libxfixes
Date: Sat, 10 Jan 2026 21:52:27 +0000
Message-ID: <478832.patch.7ff30a8995bd@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/7ff30a8995bdffe8e1978d9cfe508af22f05ee19
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/android-studio/common.nix         | 4 ++--
 pkgs/applications/editors/vscode/generic.nix                | 3 ++-
 pkgs/applications/emulators/wine/base.nix                   | 2 +-
 pkgs/applications/misc/copyq/default.nix                    | 4 ++--
 pkgs/applications/misc/parsec/bin.nix                       | 4 ++--
 pkgs/applications/networking/dropbox/default.nix            | 2 +-
 .../networking/instant-messengers/discord/linux.nix         | 4 ++--
 .../networking/instant-messengers/franz/generic.nix         | 3 ++-
 .../networking/remote/citrix-workspace/generic.nix          | 3 ++-
 pkgs/applications/networking/remote/teamviewer/default.nix  | 4 ++--
 pkgs/applications/science/math/wolfram-engine/default.nix   | 3 ++-
 pkgs/applications/video/kodi/unwrapped.nix                  | 4 ++--
 pkgs/applications/video/simplescreenrecorder/default.nix    | 4 ++--
 pkgs/applications/video/streamlink-twitch-gui/bin.nix       | 3 ++-
 pkgs/applications/virtualization/virtualbox/default.nix     | 4 ++--
 .../virtualization/virtualbox/guest-additions/default.nix   | 5 +++--
 pkgs/build-support/appimage/default.nix                     | 2 +-
 pkgs/by-name/_1/_1password-gui/linux.nix                    | 4 ++--
 pkgs/by-name/_4/_4d-minesweeper/package.nix                 | 4 ++--
 pkgs/by-name/ac/activate-linux/package.nix                  | 3 ++-
 pkgs/by-name/ai/airtame/package.nix                         | 3 ++-
 pkgs/by-name/an/anarch/package.nix                          | 3 ++-
 pkgs/by-name/an/anvil-editor/package.nix                    | 4 ++--
 pkgs/by-name/an/anydesk/package.nix                         | 3 ++-
 pkgs/by-name/ap/apotris/package.nix                         | 4 ++--
 pkgs/by-name/ap/appgate-sdp/package.nix                     | 3 ++-
 pkgs/by-name/ar/arcan/package.nix                           | 4 ++--
 pkgs/by-name/av/avocode/package.nix                         | 3 ++-
 pkgs/by-name/az/azuredatastudio/package.nix                 | 3 ++-
 pkgs/by-name/be/beekeeper-studio/package.nix                | 3 ++-
 pkgs/by-name/bl/bloodhound/package.nix                      | 3 ++-
 pkgs/by-name/br/brave/make-brave.nix                        | 4 ++--
 pkgs/by-name/bu/burpsuite/package.nix                       | 2 +-
 pkgs/by-name/ce/cef-binary/package.nix                      | 3 ++-
 pkgs/by-name/ce/celeste64/package.nix                       | 3 ++-
 pkgs/by-name/ce/celestegame/package.nix                     | 2 +-
 pkgs/by-name/ci/ciscoPacketTracer8/package.nix              | 3 ++-
 pkgs/by-name/cl/clipnotify/package.nix                      | 4 ++--
 pkgs/by-name/cl/clutter/package.nix                         | 4 ++--
 pkgs/by-name/co/cogl/package.nix                            | 3 ++-
 pkgs/by-name/da/davinci-resolve/package.nix                 | 3 ++-
 pkgs/by-name/de/deezer-enhanced/package.nix                 | 5 +++--
 pkgs/by-name/e1/e16/package.nix                             | 4 ++--
 pkgs/by-name/el/electron-fiddle/package.nix                 | 2 +-
 pkgs/by-name/ev/everspace/package.nix                       | 3 ++-
 pkgs/by-name/ex/exodus/package.nix                          | 3 ++-
 pkgs/by-name/fa/fastcompmgr/package.nix                     | 3 ++-
 pkgs/by-name/fe/feishu/package.nix                          | 4 ++--
 pkgs/by-name/gi/gitkraken/package.nix                       | 4 ++--
 pkgs/by-name/gm/gmsh/package.nix                            | 3 ++-
 pkgs/by-name/go/google-chrome/package.nix                   | 4 ++--
 pkgs/by-name/go/gotraceui/package.nix                       | 4 ++--
 pkgs/by-name/gp/gpu-screen-recorder/package.nix             | 4 ++--
 pkgs/by-name/gr/grail/package.nix                           | 3 ++-
 pkgs/by-name/gr/grayjay/package.nix                         | 3 ++-
 pkgs/by-name/he/herbstluftwm/package.nix                    | 4 ++--
 pkgs/by-name/he/hey-mail/package.nix                        | 3 ++-
 pkgs/by-name/hi/highlight-pointer/package.nix               | 3 ++-
 pkgs/by-name/ho/houdini/package.nix                         | 2 +-
 pkgs/by-name/ho/hover/package.nix                           | 3 ++-
 pkgs/by-name/hu/hubstaff/package.nix                        | 4 ++--
 pkgs/by-name/hy/hyper/package.nix                           | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                           | 4 ++--
 pkgs/by-name/is/isle-portable/package.nix                   | 3 ++-
 pkgs/by-name/le/legends-of-equestria/package.nix            | 3 ++-
 pkgs/by-name/lo/lorien/package.nix                          | 4 ++--
 pkgs/by-name/lu/lutris/package.nix                          | 2 +-
 pkgs/by-name/ma/maim/package.nix                            | 4 ++--
 pkgs/by-name/ma/material-maker/package.nix                  | 4 ++--
 pkgs/by-name/ma/mathematica/generic.nix                     | 3 ++-
 pkgs/by-name/mi/microsoft-edge/package.nix                  | 4 ++--
 pkgs/by-name/mo/mongodb-compass/package.nix                 | 3 ++-
 pkgs/by-name/mo/mousetweaks/package.nix                     | 3 ++-
 pkgs/by-name/mu/mullvad-vpn/package.nix                     | 3 ++-
 pkgs/by-name/mu/multiviewer-for-f1/package.nix              | 3 ++-
 pkgs/by-name/mu/mutter/package.nix                          | 4 ++--
 pkgs/by-name/mu/mutter46/package.nix                        | 4 ++--
 pkgs/by-name/ne/nextcloud-talk-desktop/package.nix          | 3 ++-
 pkgs/by-name/no/nordpass/package.nix                        | 3 ++-
 pkgs/by-name/oh/oh-my-git/package.nix                       | 4 ++--
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix       | 3 ++-
 pkgs/by-name/op/openboard/package.nix                       | 4 ++--
 pkgs/by-name/pe/pencil/package.nix                          | 3 ++-
 pkgs/by-name/pi/pixinsight/package.nix                      | 3 ++-
 pkgs/by-name/pl/planetary_annihilation/package.nix          | 3 ++-
 pkgs/by-name/pl/plank/package.nix                           | 4 ++--
 pkgs/by-name/pl/plasticity/package.nix                      | 3 ++-
 pkgs/by-name/po/polar-bookshelf/package.nix                 | 4 ++--
 pkgs/by-name/po/polar-bookshelf1/package.nix                | 4 ++--
 pkgs/by-name/po/postman/linux.nix                           | 4 ++--
 pkgs/by-name/pr/premid/package.nix                          | 4 ++--
 pkgs/by-name/pu/pulsar/package.nix                          | 3 ++-
 pkgs/by-name/qq/qqmusic/package.nix                         | 3 ++-
 pkgs/by-name/ra/rapidraw/package.nix                        | 3 ++-
 pkgs/by-name/re/react-native-debugger/package.nix           | 3 ++-
 pkgs/by-name/ro/roam-research/linux.nix                     | 4 ++--
 pkgs/by-name/sa/saleae-logic-2/package.nix                  | 2 +-
 pkgs/by-name/sa/saleae-logic/package.nix                    | 4 ++--
 pkgs/by-name/sc/sc-controller/package.nix                   | 4 ++--
 pkgs/by-name/sc/scrot/package.nix                           | 4 ++--
 pkgs/by-name/sd/sdl3/package.nix                            | 4 ++--
 pkgs/by-name/se/segger-jlink/qt4-bundled.nix                | 3 ++-
 pkgs/by-name/se/segger-ozone/package.nix                    | 4 ++--
 pkgs/by-name/si/sidequest/package.nix                       | 3 ++-
 pkgs/by-name/si/signal-desktop-bin/generic.nix              | 4 ++--
 pkgs/by-name/sl/slack/linux.nix                             | 3 ++-
 pkgs/by-name/sn/snapmaker-luban/package.nix                 | 4 ++--
 pkgs/by-name/so/sointu/package.nix                          | 4 ++--
 pkgs/by-name/sp/spice-vdagent/package.nix                   | 4 ++--
 pkgs/by-name/sp/spice/package.nix                           | 4 ++--
 pkgs/by-name/sp/spotify/linux.nix                           | 3 ++-
 pkgs/by-name/st/stardust-xr-server/package.nix              | 4 ++--
 pkgs/by-name/st/staruml/package.nix                         | 3 ++-
 pkgs/by-name/st/stm32cubemx/package.nix                     | 2 +-
 pkgs/by-name/su/sumo/package.nix                            | 3 ++-
 pkgs/by-name/su/sunshine/package.nix                        | 3 ++-
 pkgs/by-name/ta/tana/package.nix                            | 4 ++--
 pkgs/by-name/te/teamspeak6-client/package.nix               | 3 ++-
 pkgs/by-name/ti/tidal-hifi/package.nix                      | 4 ++--
 pkgs/by-name/to/todesk/package.nix                          | 4 ++--
 pkgs/by-name/tr/transito/package.nix                        | 4 ++--
 pkgs/by-name/ty/typora/package.nix                          | 2 +-
 pkgs/by-name/un/unclutter-xfixes/package.nix                | 4 ++--
 pkgs/by-name/un/unityhub/package.nix                        | 2 +-
 pkgs/by-name/up/upwork/package.nix                          | 4 ++--
 pkgs/by-name/vi/viber/package.nix                           | 3 ++-
 pkgs/by-name/vi/vinegar/package.nix                         | 4 ++--
 pkgs/by-name/vi/vivaldi/package.nix                         | 4 ++--
 pkgs/by-name/vm/vmware-workstation/package.nix              | 3 ++-
 pkgs/by-name/vo/volctl/package.nix                          | 6 +++---
 pkgs/by-name/wa/warpd/package.nix                           | 4 ++--
 pkgs/by-name/wa/waveterm/package.nix                        | 4 ++--
 pkgs/by-name/we/webex/package.nix                           | 4 ++--
 pkgs/by-name/we/wechat-uos/package.nix                      | 3 ++-
 pkgs/by-name/we/weylus/package.nix                          | 3 ++-
 pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix       | 4 ++--
 pkgs/by-name/x1/x11vnc/package.nix                          | 3 ++-
 pkgs/by-name/xb/xbanish/package.nix                         | 4 ++--
 pkgs/by-name/xf/xfce4-screenshooter/package.nix             | 4 ++--
 pkgs/by-name/xm/xmind/package.nix                           | 3 ++-
 pkgs/by-name/xp/xpipe/package.nix                           | 4 ++--
 pkgs/by-name/xp/xpointerbarrier/package.nix                 | 4 ++--
 pkgs/by-name/xp/xpra/package.nix                            | 3 ++-
 pkgs/by-name/xr/xrdp/package.nix                            | 3 ++-
 pkgs/by-name/xw/xwayland/package.nix                        | 4 ++--
 pkgs/by-name/zo/zoom-us/package.nix                         | 2 +-
 pkgs/by-name/zo/zotero-beta/package.nix                     | 3 ++-
 pkgs/by-name/zo/zotero/linux.nix                            | 3 ++-
 pkgs/desktops/enlightenment/efl/default.nix                 | 3 ++-
 pkgs/development/compilers/flutter/engine/package.nix       | 3 ++-
 pkgs/development/libraries/allegro/5.nix                    | 4 ++--
 pkgs/development/libraries/fltk/1.4.nix                     | 4 ++--
 pkgs/development/libraries/fltk/default.nix                 | 4 ++--
 pkgs/development/libraries/fox/fox-1.6.nix                  | 4 ++--
 pkgs/development/libraries/gstreamer/good/default.nix       | 3 ++-
 pkgs/development/libraries/gtk/3.x.nix                      | 3 ++-
 pkgs/development/libraries/intel-oneapi/base.nix            | 5 +++--
 pkgs/development/libraries/libva/1.nix                      | 4 ++--
 pkgs/development/libraries/libva/default.nix                | 4 ++--
 pkgs/development/libraries/libva/utils.nix                  | 4 ++--
 pkgs/development/libraries/mesa/darwin.nix                  | 4 ++--
 pkgs/development/libraries/mesa/default.nix                 | 3 ++-
 pkgs/development/libraries/pipewire/default.nix             | 4 ++--
 pkgs/development/libraries/vtk/generic.nix                  | 4 ++--
 pkgs/development/mobile/androidenv/emulator.nix             | 2 +-
 pkgs/development/python-modules/mss/default.nix             | 3 ++-
 pkgs/development/tools/electron/binary/generic.nix          | 3 ++-
 pkgs/development/tools/godot/3/default.nix                  | 4 ++--
 pkgs/development/tools/godot/common.nix                     | 4 ++--
 pkgs/development/tools/nwjs/default.nix                     | 3 ++-
 pkgs/development/web/playwright/chromium-headless-shell.nix | 4 ++--
 pkgs/development/web/playwright/chromium.nix                | 3 ++-
 pkgs/os-specific/linux/conky/default.nix                    | 2 +-
 pkgs/tools/security/keybase/gui.nix                         | 3 ++-
 pkgs/tools/typesetting/tex/texlive/bin.nix                  | 3 ++-
 175 files changed, 339 insertions(+), 261 deletions(-)

diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 171e7014b01e..f33168fe7e49 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -48,7 +48,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -182,7 +182,7 @@ let
             libxcomposite
             libxcursor
             libxdamage
-            libXfixes
+            libxfixes
             libGL
             libdrm
             libpng
diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
index a49840a2ffc4..af29ef95f020 100644
--- a/pkgs/applications/editors/vscode/generic.nix
+++ b/pkgs/applications/editors/vscode/generic.nix
@@ -17,6 +17,7 @@
   nss,
   nspr,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcomposite,
@@ -123,7 +124,7 @@ stdenv.mkDerivation (
             libxdamage
             libxcb
             libxext
-            xorg.libXfixes
+            libxfixes
             xorg.libXrandr
             cairo
             pango
diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index 171ec7f80f77..6326d69d9c3a 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -169,7 +169,7 @@ stdenv.mkDerivation (
             libxcomposite
             libxcursor
             libxext
-            xorg.libXfixes
+            libxfixes
             xorg.libXi
             xorg.libXrandr
             xorg.libXrender
diff --git a/pkgs/applications/misc/copyq/default.nix b/pkgs/applications/misc/copyq/default.nix
index d0f69520f4cc..f68917b97981 100644
--- a/pkgs/applications/misc/copyq/default.nix
+++ b/pkgs/applications/misc/copyq/default.nix
@@ -9,7 +9,7 @@
   qtsvg,
   qttools,
   qtdeclarative,
-  libXfixes,
+  libxfixes,
   libXtst,
   qtwayland,
   wayland,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     qtsvg
     qttools
     qtdeclarative
-    libXfixes
+    libxfixes
     libXtst
     qtwayland
     wayland
diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
index 982d2e0764e2..8ff5df10ebd1 100644
--- a/pkgs/applications/misc/parsec/bin.nix
+++ b/pkgs/applications/misc/parsec/bin.nix
@@ -14,7 +14,7 @@
   libxcursor,
   libXi,
   libXrandr,
-  libXfixes,
+  libxfixes,
   libpulseaudio,
   libva,
   ffmpeg_7,
@@ -62,7 +62,7 @@ stdenvNoCC.mkDerivation {
     libxcursor
     libXi
     libXrandr
-    libXfixes
+    libxfixes
     vulkan-loader
   ];
 
diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index f82fc253ed63..a8a70bd1f780 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -62,7 +62,7 @@ buildFHSEnv {
       libxcomposite
       libxdamage
       libxext
-      xorg.libXfixes
+      libxfixes
       xorg.libXrender
       xorg.libXmu
       xorg.libXxf86vm
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index f8b86a985762..a692c232e595 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -38,7 +38,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -161,7 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxcursor
       libxdamage
       libxext
-      libXfixes
+      libxfixes
       libXi
       libXrandr
       libXrender
diff --git a/pkgs/applications/networking/instant-messengers/franz/generic.nix b/pkgs/applications/networking/instant-messengers/franz/generic.nix
index 17670b07d721..68464aa7c311 100644
--- a/pkgs/applications/networking/instant-messengers/franz/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/franz/generic.nix
@@ -6,6 +6,7 @@
   autoPatchelfHook,
   dpkg,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -79,7 +80,7 @@ stdenv.mkDerivation (
       xorg.libXrandr
       libxcomposite
       libxext
-      xorg.libXfixes
+      libxfixes
       xorg.libXrender
       libx11
       xorg.libXtst
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index c2e26dfce07e..92cf177c4bfe 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -66,6 +66,7 @@
   which,
   woff2,
   xorg,
+  libxfixes,
   libxext,
   libxaw,
   libx11,
@@ -222,7 +223,7 @@ stdenv.mkDerivation rec {
     libx11
     xorg.libXScrnSaver
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXinerama
     xorg.libXmu
     xorg.libXrender
diff --git a/pkgs/applications/networking/remote/teamviewer/default.nix b/pkgs/applications/networking/remote/teamviewer/default.nix
index c68d25c3e2f7..bf637a124b3c 100644
--- a/pkgs/applications/networking/remote/teamviewer/default.nix
+++ b/pkgs/applications/networking/remote/teamviewer/default.nix
@@ -15,7 +15,7 @@
   libxdamage,
   libXtst,
   libsm,
-  libXfixes,
+  libxfixes,
   coreutils,
   wrapQtAppsHook,
   icu63,
@@ -133,7 +133,7 @@ mkDerivation rec {
         libxdamage
         libXtst
         libsm
-        libXfixes
+        libxfixes
         dbus
         icu63
       ]
diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
index 8d955c5db816..f4482d962a1b 100644
--- a/pkgs/applications/science/math/wolfram-engine/default.nix
+++ b/pkgs/applications/science/math/wolfram-engine/default.nix
@@ -17,6 +17,7 @@
   unixODBC,
   xkeyboard_config,
   xorg,
+  libxfixes,
   libxext,
   libxcursor,
   libx11,
@@ -77,7 +78,7 @@ stdenv.mkDerivation rec {
     xorg.libXrender
     libxcb
     libxcursor
-    xorg.libXfixes
+    libxfixes
     xorg.libXrandr
     libice
     libsm
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 7c087892673c..70ceea4088c6 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -100,7 +100,7 @@
   libXinerama,
   libXrandr,
   libXtst,
-  libXfixes,
+  libxfixes,
   xdpyinfo,
   libxdmcp,
   dbusSupport ? true,
@@ -359,7 +359,7 @@ stdenv.mkDerivation (
       libXinerama
       libXrandr.dev
       libXtst
-      libXfixes
+      libxfixes
     ]
     ++ lib.optional dbusSupport dbus
     ++ lib.optional joystickSupport cwiid
diff --git a/pkgs/applications/video/simplescreenrecorder/default.nix b/pkgs/applications/video/simplescreenrecorder/default.nix
index 32770a0b4288..78f31b3cd5e1 100644
--- a/pkgs/applications/video/simplescreenrecorder/default.nix
+++ b/pkgs/applications/video/simplescreenrecorder/default.nix
@@ -9,7 +9,7 @@
   libxext,
   libXinerama,
   qtx11extras,
-  libXfixes,
+  libxfixes,
   libGLU,
   libGL,
   pkg-config,
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
     libjack2
     libx11
     libxext
-    libXfixes
+    libxfixes
     libXinerama
     libGLU
     libGL
diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
index a97647446fc4..43b7dc3c0845 100644
--- a/pkgs/applications/video/streamlink-twitch-gui/bin.nix
+++ b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
@@ -25,6 +25,7 @@
   nss,
   nspr,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -84,7 +85,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 3017864347ef..55f0230ab04b 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -14,7 +14,7 @@
   xorgproto,
   libxext,
   libxcursor,
-  libXfixes,
+  libxfixes,
   libXmu,
   SDL2,
   libcap,
@@ -208,7 +208,7 @@ stdenv.mkDerivation (finalAttrs: {
       s@"libdbus-1\.so\.3"@"${dbus.lib}/lib/libdbus-1.so.3"@g'
 
     grep 'libXfixes\.so\.3'     src include -rI --files-with-match | xargs sed -i -e '
-      s@"libXfixes\.so\.3"@"${libXfixes.out}/lib/libXfixes.so.3"@g'
+      s@"libXfixes\.so\.3"@"${libxfixes.out}/lib/libXfixes.so.3"@g'
 
     grep 'libasound\.so\.2'     src include -rI --files-with-match | xargs sed -i -e '
       s@"libasound\.so\.2"@"${alsa-lib.out}/lib/libasound.so.2"@g'
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index 295d4f0232c3..ede2143e4afd 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -6,6 +6,7 @@
   dbus,
   kmod,
   xorg,
+  libxfixes,
   libxext,
   libxcursor,
   zlib,
@@ -46,7 +47,7 @@ let
     }
     {
       name = "libXfixes.so";
-      pkg = xorg.libXfixes;
+      pkg = libxfixes;
     }
     {
       name = "libXrandr.so";
@@ -109,7 +110,7 @@ stdenv.mkDerivation {
             xorg.libXt
             libxext
             xorg.libXmu
-            xorg.libXfixes
+            libxfixes
             libxcursor
           ]
         } $i
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 915b92fe5c2c..4a1c3480f6d5 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -144,7 +144,7 @@ rec {
         xorg.libXrandr
         libxext
         libx11
-        xorg.libXfixes
+        libxfixes
         libGL
 
         gst_all_1.gstreamer
diff --git a/pkgs/by-name/_1/_1password-gui/linux.nix b/pkgs/by-name/_1/_1password-gui/linux.nix
index 41edeba5a869..919c5b50c172 100644
--- a/pkgs/by-name/_1/_1password-gui/linux.nix
+++ b/pkgs/by-name/_1/_1password-gui/linux.nix
@@ -22,7 +22,7 @@
   libxcomposite,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXrandr,
   libdrm,
   libxcb,
@@ -86,7 +86,7 @@ stdenv.mkDerivation {
           libxcomposite
           libxdamage
           libxext
-          libXfixes
+          libxfixes
           libXrandr
           libdrm
           libxcb
diff --git a/pkgs/by-name/_4/_4d-minesweeper/package.nix b/pkgs/by-name/_4/_4d-minesweeper/package.nix
index c6a09f56f360..78e88184713b 100644
--- a/pkgs/by-name/_4/_4d-minesweeper/package.nix
+++ b/pkgs/by-name/_4/_4d-minesweeper/package.nix
@@ -12,7 +12,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXinerama,
   libXrandr,
@@ -46,7 +46,7 @@ stdenv.mkDerivation {
     libx11
     libxcursor
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/ac/activate-linux/package.nix b/pkgs/by-name/ac/activate-linux/package.nix
index e079352b3c3e..f992d5bbf4fc 100644
--- a/pkgs/by-name/ac/activate-linux/package.nix
+++ b/pkgs/by-name/ac/activate-linux/package.nix
@@ -4,6 +4,7 @@
   lib,
   pkg-config,
   xorg,
+  libxfixes,
   libxext,
   libx11,
   xorgproto,
@@ -36,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
     libx11
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXinerama
     xorg.libXrandr
diff --git a/pkgs/by-name/ai/airtame/package.nix b/pkgs/by-name/ai/airtame/package.nix
index ecf85272ab47..14c9de7b1bd0 100644
--- a/pkgs/by-name/ai/airtame/package.nix
+++ b/pkgs/by-name/ai/airtame/package.nix
@@ -24,6 +24,7 @@
   vulkan-loader,
   curlWithGnuTls,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcomposite,
@@ -37,7 +38,7 @@ let
   xorgDeps = [
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     libxcomposite
     xorg.libXrandr
   ];
diff --git a/pkgs/by-name/an/anarch/package.nix b/pkgs/by-name/an/anarch/package.nix
index cc0242cf6fb0..405d4b6da8b2 100644
--- a/pkgs/by-name/an/anarch/package.nix
+++ b/pkgs/by-name/an/anarch/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitLab,
   SDL2,
   xorg,
+  libxfixes,
   libxext,
   libxcursor,
 }:
@@ -23,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     libxcursor
     xorg.libXrandr
-    xorg.libXfixes
+    libxfixes
     libxext
     xorg.libXi
     xorg.libXScrnSaver
diff --git a/pkgs/by-name/an/anvil-editor/package.nix b/pkgs/by-name/an/anvil-editor/package.nix
index ac821156a757..380ef06b22b9 100644
--- a/pkgs/by-name/an/anvil-editor/package.nix
+++ b/pkgs/by-name/an/anvil-editor/package.nix
@@ -11,7 +11,7 @@
   libxkbcommon,
   vulkan-headers,
   libGL,
-  xorg,
+  libxfixes,
   libxcursor,
   libx11,
   libxcb,
@@ -63,7 +63,7 @@ buildGoModule (finalAttrs: {
     libx11
     libxcb
     libxcursor
-    xorg.libXfixes
+    libxfixes
   ];
 
   # Got different result in utf8 char length?
diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index 7685eca4b0bc..310bc1e91203 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -18,6 +18,7 @@
   libGL,
   pango,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libx11,
@@ -75,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXmu
     xorg.libXrandr
diff --git a/pkgs/by-name/ap/apotris/package.nix b/pkgs/by-name/ap/apotris/package.nix
index 7da71c2e3aca..a35e02ea26da 100644
--- a/pkgs/by-name/ap/apotris/package.nix
+++ b/pkgs/by-name/ap/apotris/package.nix
@@ -17,7 +17,7 @@
   libopenmpt,
   libXrandr,
   libxext,
-  libXfixes,
+  libxfixes,
   libxcursor,
   libXi,
   libXScrnSaver,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     libXrandr
     libxext
-    libXfixes
+    libxfixes
     libxcursor
     libXi
     libXScrnSaver
diff --git a/pkgs/by-name/ap/appgate-sdp/package.nix b/pkgs/by-name/ap/appgate-sdp/package.nix
index d36f4dda56de..d4c534441b6e 100644
--- a/pkgs/by-name/ap/appgate-sdp/package.nix
+++ b/pkgs/by-name/ap/appgate-sdp/package.nix
@@ -37,6 +37,7 @@
   systemd,
   xdg-utils,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -82,7 +83,7 @@ let
     libxcursor
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
index 2199e1804114..ff6e695d7539 100644
--- a/pkgs/by-name/ar/arcan/package.nix
+++ b/pkgs/by-name/ar/arcan/package.nix
@@ -17,7 +17,7 @@
   libxau,
   libxcomposite,
   libxdmcp,
-  libXfixes,
+  libxfixes,
   libdrm,
   libffi,
   libjpeg,
@@ -85,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxau
     libxcomposite
     libxdmcp
-    libXfixes
+    libxfixes
     libdrm
     libffi
     libjpeg
diff --git a/pkgs/by-name/av/avocode/package.nix b/pkgs/by-name/av/avocode/package.nix
index bff15a4e3407..b1ca765c2549 100644
--- a/pkgs/by-name/av/avocode/package.nix
+++ b/pkgs/by-name/av/avocode/package.nix
@@ -22,6 +22,7 @@
   udev,
   adwaita-icon-theme,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -77,7 +78,7 @@ stdenv.mkDerivation rec {
     xorg.libXrandr
     libxcomposite
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXrender
     xorg.libXtst
     xorg.libXScrnSaver
diff --git a/pkgs/by-name/az/azuredatastudio/package.nix b/pkgs/by-name/az/azuredatastudio/package.nix
index dd9f1fb2fa0c..fe7180d9ecda 100644
--- a/pkgs/by-name/az/azuredatastudio/package.nix
+++ b/pkgs/by-name/az/azuredatastudio/package.nix
@@ -30,6 +30,7 @@
   systemd,
   wrapGAppsHook3,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcomposite,
@@ -176,7 +177,7 @@ stdenv.mkDerivation rec {
       libxcomposite
       libxdamage
       libxext
-      xorg.libXfixes
+      libxfixes
       xorg.libXrandr
       libxshmfence
       libxkbcommon
diff --git a/pkgs/by-name/be/beekeeper-studio/package.nix b/pkgs/by-name/be/beekeeper-studio/package.nix
index f60ac24f9b9c..0af5fc259c3f 100644
--- a/pkgs/by-name/be/beekeeper-studio/package.nix
+++ b/pkgs/by-name/be/beekeeper-studio/package.nix
@@ -21,6 +21,7 @@
   nss,
   nspr,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcomposite,
@@ -74,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXrandr
     libxcb
     libxkbcommon
diff --git a/pkgs/by-name/bl/bloodhound/package.nix b/pkgs/by-name/bl/bloodhound/package.nix
index e6a33be6fe7d..cdd3bc9203af 100644
--- a/pkgs/by-name/bl/bloodhound/package.nix
+++ b/pkgs/by-name/bl/bloodhound/package.nix
@@ -34,6 +34,7 @@
   unzip,
   xdg-utils,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -85,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index afa613a450e2..8d8285a3c745 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -27,7 +27,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -118,7 +118,7 @@ let
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/by-name/bu/burpsuite/package.nix b/pkgs/by-name/bu/burpsuite/package.nix
index eaa1f310b197..ab58924ae9e3 100644
--- a/pkgs/by-name/bu/burpsuite/package.nix
+++ b/pkgs/by-name/bu/burpsuite/package.nix
@@ -81,7 +81,7 @@ buildFHSEnv {
       libxcomposite
       libxdamage
       libxext
-      xorg.libXfixes
+      libxfixes
       xorg.libXrandr
     ];
 
diff --git a/pkgs/by-name/ce/cef-binary/package.nix b/pkgs/by-name/ce/cef-binary/package.nix
index 0b3385fcb391..c962123b81b2 100644
--- a/pkgs/by-name/ce/cef-binary/package.nix
+++ b/pkgs/by-name/ce/cef-binary/package.nix
@@ -22,6 +22,7 @@
   udev,
   systemdLibs,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcomposite,
@@ -66,7 +67,7 @@ let
     libxcomposite
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXrandr
     libxshmfence
   ];
diff --git a/pkgs/by-name/ce/celeste64/package.nix b/pkgs/by-name/ce/celeste64/package.nix
index 88d794e8bfbc..ce98f43c3efc 100644
--- a/pkgs/by-name/ce/celeste64/package.nix
+++ b/pkgs/by-name/ce/celeste64/package.nix
@@ -13,6 +13,7 @@
   wayland,
   libdecor,
   xorg,
+  libxfixes,
   libxext,
   libxcursor,
   libx11,
@@ -48,7 +49,7 @@ buildDotnetModule rec {
     libdrm
     libxkbcommon
     libx11
-    xorg.libXfixes
+    libxfixes
     libxext
     libxcursor
     xorg.libXi
diff --git a/pkgs/by-name/ce/celestegame/package.nix b/pkgs/by-name/ce/celestegame/package.nix
index 7c194d1cbf0c..a3a416520df9 100644
--- a/pkgs/by-name/ce/celestegame/package.nix
+++ b/pkgs/by-name/ce/celestegame/package.nix
@@ -135,7 +135,7 @@ buildFHSEnv {
       libx11
       libxcomposite
       libxdamage
-      xorg.libXfixes
+      libxfixes
       libxext
       libxcb
       libxcursor
diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
index af52e59f309e..ab46e16efaae 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
@@ -21,6 +21,7 @@
   nss,
   wayland,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -93,7 +94,7 @@ let
       libxcursor
       libxdamage
       libxext
-      xorg.libXfixes
+      libxfixes
       xorg.libXi
       xorg.libXrandr
       xorg.libXrender
diff --git a/pkgs/by-name/cl/clipnotify/package.nix b/pkgs/by-name/cl/clipnotify/package.nix
index fc837c1f224a..33f9bfbc8943 100644
--- a/pkgs/by-name/cl/clipnotify/package.nix
+++ b/pkgs/by-name/cl/clipnotify/package.nix
@@ -1,6 +1,6 @@
 {
   libx11,
-  libXfixes,
+  libxfixes,
   lib,
   stdenv,
   fetchFromGitHub,
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXfixes
+    libxfixes
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/cl/clutter/package.nix b/pkgs/by-name/cl/clutter/package.nix
index d1ec6082a63a..1fd2f097132c 100644
--- a/pkgs/by-name/cl/clutter/package.nix
+++ b/pkgs/by-name/cl/clutter/package.nix
@@ -7,7 +7,7 @@
   libGL,
   libx11,
   libxext,
-  libXfixes,
+  libxfixes,
   libxdamage,
   libxcomposite,
   libXi,
@@ -58,7 +58,7 @@ stdenv.mkDerivation {
     libGL
     libGLU
     libxext
-    libXfixes
+    libxfixes
     libxdamage
     libxcomposite
     libXi
diff --git a/pkgs/by-name/co/cogl/package.nix b/pkgs/by-name/co/cogl/package.nix
index 68065a6f6b0d..e35344684227 100644
--- a/pkgs/by-name/co/cogl/package.nix
+++ b/pkgs/by-name/co/cogl/package.nix
@@ -7,6 +7,7 @@
   glib,
   gdk-pixbuf,
   xorg,
+  libxfixes,
   libxdamage,
   libxcomposite,
   libintl,
@@ -90,7 +91,7 @@ stdenv.mkDerivation rec {
     mesa-gl-headers
     libGL
     xorg.libXrandr
-    xorg.libXfixes
+    libxfixes
     libxcomposite
     libxdamage
   ]
diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index 8daa967ad0d7..55efeff8e393 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -10,6 +10,7 @@
   dbus,
   libGLU,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -236,7 +237,7 @@ buildFHSEnv {
       libxcursor
       libxdamage
       libxext
-      xorg.libXfixes
+      libxfixes
       xorg.libXi
       xorg.libXinerama
       xorg.libXrandr
diff --git a/pkgs/by-name/de/deezer-enhanced/package.nix b/pkgs/by-name/de/deezer-enhanced/package.nix
index d54ab365662b..0515d38d004d 100644
--- a/pkgs/by-name/de/deezer-enhanced/package.nix
+++ b/pkgs/by-name/de/deezer-enhanced/package.nix
@@ -10,6 +10,7 @@
 
   ### Libs
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcomposite,
@@ -56,7 +57,7 @@ stdenvNoCC.mkDerivation rec {
     libxcomposite
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXrandr
     libxcb
 
@@ -99,7 +100,7 @@ stdenvNoCC.mkDerivation rec {
           libxcomposite
           libxdamage
           libxext
-          xorg.libXfixes
+          libxfixes
           xorg.libXrandr
           libxcb
 
diff --git a/pkgs/by-name/e1/e16/package.nix b/pkgs/by-name/e1/e16/package.nix
index 88487c58a83a..d7fdb16d2807 100644
--- a/pkgs/by-name/e1/e16/package.nix
+++ b/pkgs/by-name/e1/e16/package.nix
@@ -9,7 +9,7 @@
   libxcomposite,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXft,
   libXinerama,
   libXrandr,
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXft
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/el/electron-fiddle/package.nix b/pkgs/by-name/el/electron-fiddle/package.nix
index 0a3465bd727a..cbb5de1512c5 100644
--- a/pkgs/by-name/el/electron-fiddle/package.nix
+++ b/pkgs/by-name/el/electron-fiddle/package.nix
@@ -133,7 +133,7 @@ buildFHSEnv {
       libxcomposite
       libxdamage
       libxext
-      xorg.libXfixes
+      libxfixes
       xorg.libXrandr
       libxcb
 
diff --git a/pkgs/by-name/ev/everspace/package.nix b/pkgs/by-name/ev/everspace/package.nix
index 661d0626ad44..ac4124cb6971 100644
--- a/pkgs/by-name/ev/everspace/package.nix
+++ b/pkgs/by-name/ev/everspace/package.nix
@@ -18,6 +18,7 @@
 
   # Unreal Engine 4 Dependencies
   xorg,
+  libxfixes,
   libxext,
   libxcursor,
   libxau,
@@ -61,7 +62,7 @@ stdenv.mkDerivation rec {
     libxau
     libxcursor
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/by-name/ex/exodus/package.nix b/pkgs/by-name/ex/exodus/package.nix
index 4054e453b227..3ba89e3b7e51 100644
--- a/pkgs/by-name/ex/exodus/package.nix
+++ b/pkgs/by-name/ex/exodus/package.nix
@@ -13,6 +13,7 @@
   cairo,
   gdk-pixbuf,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -75,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
         libxcursor
         libxdamage
         libxext
-        xorg.libXfixes
+        libxfixes
         xorg.libXi
         xorg.libXrender
         libxshmfence
diff --git a/pkgs/by-name/fa/fastcompmgr/package.nix b/pkgs/by-name/fa/fastcompmgr/package.nix
index a8e7e60a0634..c517692ad599 100644
--- a/pkgs/by-name/fa/fastcompmgr/package.nix
+++ b/pkgs/by-name/fa/fastcompmgr/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  libxfixes,
   libxdamage,
   libxcomposite,
   libx11,
@@ -25,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxdamage
-    xorg.libXfixes
+    libxfixes
     xorg.libXrender
   ];
 
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index 97cf9b7243fa..e05827820a87 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -26,7 +26,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -101,7 +101,7 @@ let
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index 92b92c9bb953..db6e953e4c7a 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -32,7 +32,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -134,7 +134,7 @@ let
       freetype
       fontconfig
       libxcomposite
-      libXfixes
+      libxfixes
       libXrender
       gtk3
       libgnome-keyring
diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
index 9d92f7ad9524..21d0167d7aa2 100644
--- a/pkgs/by-name/gm/gmsh/package.nix
+++ b/pkgs/by-name/gm/gmsh/package.nix
@@ -15,6 +15,7 @@
   libGL,
   libGLU,
   xorg,
+  libxfixes,
   libxext,
   libxcursor,
   libx11,
@@ -60,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     xorg.libXrender
     libxcursor
-    xorg.libXfixes
+    libxfixes
     libxext
     xorg.libXft
     xorg.libXinerama
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 9461d09e4fa5..7dd490d9ba48 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -31,7 +31,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libxkbcommon,
   libXrandr,
@@ -136,7 +136,7 @@ let
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libxkbcommon
     libXrandr
diff --git a/pkgs/by-name/go/gotraceui/package.nix b/pkgs/by-name/go/gotraceui/package.nix
index 0143db6b9d49..10571d3ea43f 100644
--- a/pkgs/by-name/go/gotraceui/package.nix
+++ b/pkgs/by-name/go/gotraceui/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxcb,
   libxcursor,
-  libXfixes,
+  libxfixes,
   libxkbcommon,
   vulkan-headers,
   wayland,
@@ -45,7 +45,7 @@ buildGoModule rec {
     libx11
     libxcb
     libxcursor
-    libXfixes
+    libxfixes
     libGL
   ];
 
diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index 2ff7c78de70a..9e7f9c9f335a 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -21,7 +21,7 @@
   libxdamage,
   libXi,
   libXrandr,
-  libXfixes,
+  libxfixes,
   wrapperDir ? "/run/wrappers/bin",
   gitUpdater,
 }:
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libXi
     libXrandr
-    libXfixes
+    libxfixes
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/gr/grail/package.nix b/pkgs/by-name/gr/grail/package.nix
index 0cc73554767b..52accdcb94a3 100644
--- a/pkgs/by-name/gr/grail/package.nix
+++ b/pkgs/by-name/gr/grail/package.nix
@@ -5,6 +5,7 @@
   fetchurl,
   pkg-config,
   xorg,
+  libxfixes,
   libxext,
   libx11,
   python3,
@@ -30,7 +31,7 @@ stdenv.mkDerivation rec {
     xorg.libXtst
     libxext
     xorg.libXi
-    xorg.libXfixes
+    libxfixes
   ];
 
   configureFlags = lib.optional enableX11 "--with-x11";
diff --git a/pkgs/by-name/gr/grayjay/package.nix b/pkgs/by-name/gr/grayjay/package.nix
index ea615a21c04a..a494fd2e7ebe 100644
--- a/pkgs/by-name/gr/grayjay/package.nix
+++ b/pkgs/by-name/gr/grayjay/package.nix
@@ -8,6 +8,7 @@
   icu,
   openssl,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcomposite,
@@ -163,7 +164,7 @@ buildDotnetModule (finalAttrs: {
     libxcomposite
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXrandr
     libxcb
 
diff --git a/pkgs/by-name/he/herbstluftwm/package.nix b/pkgs/by-name/he/herbstluftwm/package.nix
index 06ba958e5368..831d65c55e77 100644
--- a/pkgs/by-name/he/herbstluftwm/package.nix
+++ b/pkgs/by-name/he/herbstluftwm/package.nix
@@ -12,7 +12,7 @@
   libXft,
   libXrender,
   libxdmcp,
-  libXfixes,
+  libxfixes,
   freetype,
   asciidoc,
   xdotool,
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     libXft
     libXrender
     libxdmcp
-    libXfixes
+    libxfixes
     freetype
   ];
 
diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
index 55b61191ae60..50d9a745173d 100644
--- a/pkgs/by-name/he/hey-mail/package.nix
+++ b/pkgs/by-name/he/hey-mail/package.nix
@@ -31,6 +31,7 @@
   pango,
   cairo,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -74,7 +75,7 @@ let
     libxcursor
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXrender
     xorg.libXtst
diff --git a/pkgs/by-name/hi/highlight-pointer/package.nix b/pkgs/by-name/hi/highlight-pointer/package.nix
index ecc70becbbd8..aa58ae952686 100644
--- a/pkgs/by-name/hi/highlight-pointer/package.nix
+++ b/pkgs/by-name/hi/highlight-pointer/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   libx11,
   xorg,
+  libxfixes,
   libxext,
 }:
 
@@ -22,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     xorg.libXi
-    xorg.libXfixes
+    libxfixes
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index d005f05b2d32..6021a67c3a8d 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -51,7 +51,7 @@ buildFHSEnv {
       libx11
       xorg.libXrender
       libxcursor
-      xorg.libXfixes
+      libxfixes
       xorg.libXrender
       libxcomposite
       libxdamage
diff --git a/pkgs/by-name/ho/hover/package.nix b/pkgs/by-name/ho/hover/package.nix
index 8f7a9940bbd2..caa3817daaa3 100644
--- a/pkgs/by-name/ho/hover/package.nix
+++ b/pkgs/by-name/ho/hover/package.nix
@@ -8,6 +8,7 @@
   fetchFromGitHub,
   roboto,
   xorg,
+  libxfixes,
   libxext,
   libxcursor,
   libx11,
@@ -32,7 +33,7 @@ let
     xorg.libXinerama.dev
     xorg.libXrandr.dev
     xorg.libXrender.dev
-    xorg.libXfixes.dev
+    libxfixes.dev
     xorg.libXxf86vm
     libglvnd.dev
     xorgproto
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index 2fbf2e9c23c7..5473f3aa723f 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -16,7 +16,7 @@
   libXinerama,
   libxcursor,
   cairo,
-  libXfixes,
+  libxfixes,
   libXScrnSaver,
   libnotify,
   glib,
@@ -50,7 +50,7 @@ let
     gtk3
     libappindicator-gtk3
     curl
-    libXfixes
+    libxfixes
     libXScrnSaver
     libxcursor
     cairo
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index 1e09c94dbec8..cb82cb1aefa8 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -18,7 +18,7 @@
   libXrandr,
   libxcomposite,
   libxext,
-  libXfixes,
+  libxfixes,
   libXrender,
   libx11,
   libXtst,
@@ -58,7 +58,7 @@ let
     libXrandr
     libxcomposite
     libxext
-    libXfixes
+    libxfixes
     libxcb
     libXrender
     libx11
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index 94e79e698358..ecc906d73298 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -21,7 +21,7 @@
   libxdamage,
   libxdmcp,
   libxext,
-  libXfixes,
+  libxfixes,
   libXft,
   libXinerama,
   libXpm,
@@ -78,7 +78,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     libxdamage
     libxdmcp
     libxext
-    libXfixes
+    libxfixes
     libXft
     libXinerama
     libXpm
diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
index 3771b4e60c39..b4131fe26f63 100644
--- a/pkgs/by-name/is/isle-portable/package.nix
+++ b/pkgs/by-name/is/isle-portable/package.nix
@@ -11,6 +11,7 @@
 
   # Build Inputs
   xorg,
+  libxfixes,
   libxext,
   libxcursor,
   libx11,
@@ -69,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     xorg.libXrandr
     xorg.libXrender
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXinerama
     libxcursor
diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
index 0908f39275a4..649bcf7ed41d 100644
--- a/pkgs/by-name/le/legends-of-equestria/package.nix
+++ b/pkgs/by-name/le/legends-of-equestria/package.nix
@@ -28,6 +28,7 @@
   libasyncns,
   pango,
   xorg,
+  libxfixes,
   libxext,
   libxdmcp,
   libxcursor,
@@ -79,7 +80,7 @@ let
     libxext
     libxcursor
     xorg.libXrender
-    xorg.libXfixes
+    libxfixes
     xorg.libXinerama
     xorg.libXi
     xorg.libXrandr
diff --git a/pkgs/by-name/lo/lorien/package.nix b/pkgs/by-name/lo/lorien/package.nix
index a1748f58acdc..05ce5a522b13 100644
--- a/pkgs/by-name/lo/lorien/package.nix
+++ b/pkgs/by-name/lo/lorien/package.nix
@@ -17,7 +17,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXinerama,
   libXrandr,
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcursor
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index d22dd226f066..aab89ce21e36 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -42,7 +42,7 @@ let
       xorg.libXi
       libxcursor
       libxcomposite
-      xorg.libXfixes
+      libxfixes
       xorg.libXtst
       xorg.libXScrnSaver
       libice
diff --git a/pkgs/by-name/ma/maim/package.nix b/pkgs/by-name/ma/maim/package.nix
index 7dc498b681b4..89ab5877d4aa 100644
--- a/pkgs/by-name/ma/maim/package.nix
+++ b/pkgs/by-name/ma/maim/package.nix
@@ -13,7 +13,7 @@
   glm,
   libx11,
   libxext,
-  libXfixes,
+  libxfixes,
   libXrandr,
   libxcomposite,
   slop,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     glm
     libx11
     libxext
-    libXfixes
+    libxfixes
     libXrandr
     libxcomposite
     slop
diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index 99ef05526b6d..829ada2140fd 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXinerama,
   libXrandr,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrender
     libx11
     libXi
-    libXfixes
+    libxfixes
   ];
 
   buildPhase = ''
diff --git a/pkgs/by-name/ma/mathematica/generic.nix b/pkgs/by-name/ma/mathematica/generic.nix
index 777deee063cf..47aded7c4ffd 100644
--- a/pkgs/by-name/ma/mathematica/generic.nix
+++ b/pkgs/by-name/ma/mathematica/generic.nix
@@ -46,6 +46,7 @@
   xcbutilkeysyms,
   xkeyboard_config,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -131,7 +132,7 @@ stdenv.mkDerivation {
     libxcursor
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXinerama
     xorg.libXmu
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 40da6e232446..6c05337a474a 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -31,7 +31,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libxkbcommon,
   libXrandr,
@@ -128,7 +128,7 @@ let
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libxkbcommon
     libXrandr
diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index 3cabe0028479..a4883ad18361 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -9,6 +9,7 @@
   runtimeShell,
   gtk3,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -103,7 +104,7 @@ let
     libxcursor
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/by-name/mo/mousetweaks/package.nix b/pkgs/by-name/mo/mousetweaks/package.nix
index bd0286882d00..9e495cecf499 100644
--- a/pkgs/by-name/mo/mousetweaks/package.nix
+++ b/pkgs/by-name/mo/mousetweaks/package.nix
@@ -9,6 +9,7 @@
   gsettings-desktop-schemas,
   wrapGAppsHook3,
   xorg,
+  libxfixes,
   libxcursor,
   libx11,
 }:
@@ -33,7 +34,7 @@ stdenv.mkDerivation rec {
     gsettings-desktop-schemas
     libx11
     xorg.libXtst
-    xorg.libXfixes
+    libxfixes
     libxcursor
   ];
 
diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 8287bf8aac63..97bef294e280 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -21,6 +21,7 @@
   libGL,
   wayland,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -62,7 +63,7 @@ let
     libxcursor
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/by-name/mu/multiviewer-for-f1/package.nix b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
index 43cb7e212ba1..c1f6c89ede73 100644
--- a/pkgs/by-name/mu/multiviewer-for-f1/package.nix
+++ b/pkgs/by-name/mu/multiviewer-for-f1/package.nix
@@ -22,6 +22,7 @@
   nss,
   pango,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcomposite,
@@ -68,7 +69,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     libxcb
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXrandr
   ];
 
diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index 87d36b3dd285..30ed743f113a 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -24,7 +24,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   xkeyboard_config,
   libxkbcommon,
@@ -166,7 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     xkeyboard_config
     libxkbcommon
diff --git a/pkgs/by-name/mu/mutter46/package.nix b/pkgs/by-name/mu/mutter46/package.nix
index 92fd8e1c1bca..b8819d074b94 100644
--- a/pkgs/by-name/mu/mutter46/package.nix
+++ b/pkgs/by-name/mu/mutter46/package.nix
@@ -21,7 +21,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXtst,
   libxkbfile,
@@ -156,7 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXtst
     libxkbfile
diff --git a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
index 32c3878fa982..23bdcc6826e6 100644
--- a/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
+++ b/pkgs/by-name/ne/nextcloud-talk-desktop/package.nix
@@ -9,6 +9,7 @@
   nss,
   cairo,
   xorg,
+  libxfixes,
   libxdamage,
   libxcursor,
   libxcomposite,
@@ -99,7 +100,7 @@ let
       libxcomposite
       libxdamage
       xorg.libXrandr
-      xorg.libXfixes
+      libxfixes
       libxcursor
     ];
 
diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index 285cf0e362df..607273359946 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -87,7 +88,7 @@ let
     libxcursor
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/by-name/oh/oh-my-git/package.nix b/pkgs/by-name/oh/oh-my-git/package.nix
index 0fb2f3066661..37de57f60459 100644
--- a/pkgs/by-name/oh/oh-my-git/package.nix
+++ b/pkgs/by-name/oh/oh-my-git/package.nix
@@ -14,7 +14,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXinerama,
   libXrandr,
@@ -51,7 +51,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcursor
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index 9cc4cd254729..293c97b010ec 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -36,6 +36,7 @@
   wrapGAppsHook3,
   xkeyboard_config,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -118,7 +119,7 @@ let
       libxcursor
       libxdamage
       libxext
-      xorg.libXfixes
+      libxfixes
       xorg.libXi
       xorg.libXrandr
       xorg.libXrender
diff --git a/pkgs/by-name/op/openboard/package.nix b/pkgs/by-name/op/openboard/package.nix
index b0746527cc50..658165725cae 100644
--- a/pkgs/by-name/op/openboard/package.nix
+++ b/pkgs/by-name/op/openboard/package.nix
@@ -23,7 +23,7 @@
   fdk_aac,
   libass,
   libxext,
-  libXfixes,
+  libxfixes,
 }:
 
 let
@@ -90,7 +90,7 @@ stdenv.mkDerivation (finalAttrs: {
     libass
     quazip
     libxext
-    libXfixes
+    libxfixes
   ];
 
   meta = {
diff --git a/pkgs/by-name/pe/pencil/package.nix b/pkgs/by-name/pe/pencil/package.nix
index 7729a8dc3779..113add677a0c 100644
--- a/pkgs/by-name/pe/pencil/package.nix
+++ b/pkgs/by-name/pe/pencil/package.nix
@@ -24,6 +24,7 @@
   nss,
   pango,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -60,7 +61,7 @@ let
     libxcursor
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/by-name/pi/pixinsight/package.nix b/pkgs/by-name/pi/pixinsight/package.nix
index 729417d25b32..df1b7abac99a 100644
--- a/pkgs/by-name/pi/pixinsight/package.nix
+++ b/pkgs/by-name/pi/pixinsight/package.nix
@@ -28,6 +28,7 @@
   libxkbcommon,
   libxcb,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcomposite,
@@ -162,7 +163,7 @@ let
         xorg.libXtst
         libxcomposite
         libxext
-        xorg.libXfixes
+        libxfixes
         xorg.libXrandr
         libxkbfile
       ];
diff --git a/pkgs/by-name/pl/planetary_annihilation/package.nix b/pkgs/by-name/pl/planetary_annihilation/package.nix
index 91c36ddd9c9e..b34be9a74ca3 100644
--- a/pkgs/by-name/pl/planetary_annihilation/package.nix
+++ b/pkgs/by-name/pl/planetary_annihilation/package.nix
@@ -19,6 +19,7 @@
   curl,
   systemd,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -56,7 +57,7 @@ stdenv.mkDerivation rec {
       lib.makeLibraryPath [
         stdenv.cc.cc
         libxdamage
-        xorg.libXfixes
+        libxfixes
         gtk2
         glib
         stdenv.cc.libc
diff --git a/pkgs/by-name/pl/plank/package.nix b/pkgs/by-name/pl/plank/package.nix
index 97dc149784ca..c2642442861c 100644
--- a/pkgs/by-name/pl/plank/package.nix
+++ b/pkgs/by-name/pl/plank/package.nix
@@ -11,7 +11,7 @@
   gtk3,
   libwnck,
   libx11,
-  libXfixes,
+  libxfixes,
   libXi,
   pango,
   gettext,
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     dconf
     gtk3
     libx11
-    libXfixes
+    libxfixes
     libXi
     libdbusmenu-gtk3
     libgee
diff --git a/pkgs/by-name/pl/plasticity/package.nix b/pkgs/by-name/pl/plasticity/package.nix
index 2109685ff4d3..316e8ac3aa6b 100644
--- a/pkgs/by-name/pl/plasticity/package.nix
+++ b/pkgs/by-name/pl/plasticity/package.nix
@@ -30,6 +30,7 @@
   wrapGAppsHook3,
   xdg-utils,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcomposite,
@@ -87,7 +88,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXrandr
     xorg.libXtst
   ];
diff --git a/pkgs/by-name/po/polar-bookshelf/package.nix b/pkgs/by-name/po/polar-bookshelf/package.nix
index 240abcba1211..a72d03cf1eea 100644
--- a/pkgs/by-name/po/polar-bookshelf/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf/package.nix
@@ -22,7 +22,7 @@
   libXrandr,
   libxcomposite,
   libxext,
-  libXfixes,
+  libxfixes,
   libXrender,
   libXtst,
   libXScrnSaver,
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
     libXrandr
     libxcomposite
     libxext
-    libXfixes
+    libxfixes
     libXrender
     libXtst
     libXScrnSaver
diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index b00a71786e2b..6a28a45d9310 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -24,7 +24,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -68,7 +68,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 1347a0d055c2..8ca7c81c5a43 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -22,7 +22,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -130,7 +130,7 @@ stdenv.mkDerivation {
           libxcursor
           libxdamage
           libxext
-          libXfixes
+          libxfixes
           libXi
           libXrandr
           libXrender
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index 5a15b2f08b0b..cff2d302b84a 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -30,7 +30,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -107,7 +107,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/by-name/pu/pulsar/package.nix b/pkgs/by-name/pu/pulsar/package.nix
index 11ed20ac0559..c03bb4688dca 100644
--- a/pkgs/by-name/pu/pulsar/package.nix
+++ b/pkgs/by-name/pu/pulsar/package.nix
@@ -19,6 +19,7 @@
   nss,
   nspr,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcomposite,
@@ -74,7 +75,7 @@ let
     libxcomposite
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXrandr
     libxshmfence
     libxkbcommon
diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
index 544e3416d237..a3c110d7bd74 100644
--- a/pkgs/by-name/qq/qqmusic/package.nix
+++ b/pkgs/by-name/qq/qqmusic/package.nix
@@ -28,6 +28,7 @@
   pciutils,
   udev,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -81,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index 54a2aa99ed77..784bebf27bff 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -17,6 +17,7 @@
   cairo,
   pango,
   xorg,
+  libxfixes,
   libxext,
   libxcursor,
   libx11,
@@ -88,7 +89,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     xorg.libXrandr
     xorg.libXrender
     libxcb
-    xorg.libXfixes
+    libxfixes
     libxkbcommon
     vulkan-loader
     libjpeg
diff --git a/pkgs/by-name/re/react-native-debugger/package.nix b/pkgs/by-name/re/react-native-debugger/package.nix
index 40ce77630dbf..ad0146b52106 100644
--- a/pkgs/by-name/re/react-native-debugger/package.nix
+++ b/pkgs/by-name/re/react-native-debugger/package.nix
@@ -5,6 +5,7 @@
   unzip,
   cairo,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -67,7 +68,7 @@ let
     libxdamage
     xorg.libXrandr
     libxcomposite
-    xorg.libXfixes
+    libxfixes
     xorg.libXrender
     xorg.libXScrnSaver
   ];
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
index 9f1b1245892b..febb165c4ff1 100644
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ b/pkgs/by-name/ro/roam-research/linux.nix
@@ -18,7 +18,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -52,7 +52,7 @@ let
     libxcomposite
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libdrm
diff --git a/pkgs/by-name/sa/saleae-logic-2/package.nix b/pkgs/by-name/sa/saleae-logic-2/package.nix
index ce871315f90f..ccf82e265b59 100644
--- a/pkgs/by-name/sa/saleae-logic-2/package.nix
+++ b/pkgs/by-name/sa/saleae-logic-2/package.nix
@@ -47,7 +47,7 @@ appimageTools.wrapType2 {
       libxcursor
       libxdamage
       libxext
-      xorg.libXfixes
+      libxfixes
       xorg.libXi
       xorg.libXrender
       xorg.libXtst
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index 0a99b2a809d2..be1f7932e266 100644
--- a/pkgs/by-name/sa/saleae-logic/package.nix
+++ b/pkgs/by-name/sa/saleae-logic/package.nix
@@ -19,7 +19,7 @@
   libXft,
   fontconfig,
   libXrender,
-  libXfixes,
+  libxfixes,
   libx11,
   libXi,
   libXrandr,
@@ -47,7 +47,7 @@ let
     libXft
     fontconfig
     libXrender
-    libXfixes
+    libxfixes
     libx11
     libXi
     libXrandr
diff --git a/pkgs/by-name/sc/sc-controller/package.nix b/pkgs/by-name/sc/sc-controller/package.nix
index f549bae08973..b72460cdeb7d 100644
--- a/pkgs/by-name/sc/sc-controller/package.nix
+++ b/pkgs/by-name/sc/sc-controller/package.nix
@@ -11,7 +11,7 @@
   linuxHeaders,
   libx11,
   libxext,
-  libXfixes,
+  libxfixes,
   libusb1,
   udev,
   udevCheckHook,
@@ -73,7 +73,7 @@ python3Packages.buildPythonApplication rec {
   LD_LIBRARY_PATH = lib.makeLibraryPath [
     libx11
     libxext
-    libXfixes
+    libxfixes
     libusb1
     udev
     bluez
diff --git a/pkgs/by-name/sc/scrot/package.nix b/pkgs/by-name/sc/scrot/package.nix
index 78d0b8371998..eee5f5f50fbb 100644
--- a/pkgs/by-name/sc/scrot/package.nix
+++ b/pkgs/by-name/sc/scrot/package.nix
@@ -7,7 +7,7 @@
   autoconf-archive,
   libx11,
   libxext,
-  libXfixes,
+  libxfixes,
   libxcomposite,
   libXinerama,
   pkg-config,
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     imlib2
     libx11
     libxext
-    libXfixes
+    libxfixes
     libxcomposite
     libXinerama
     libbsd
diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index e24bfec569b1..e1746f41aef7 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -22,7 +22,7 @@
   libXScrnSaver,
   libxcursor,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libxtst,
@@ -150,7 +150,7 @@ stdenv.mkDerivation (finalAttrs: {
       libXScrnSaver
       libxcursor
       libxext
-      libXfixes
+      libxfixes
       libXi
       libXrandr
       libxtst
diff --git a/pkgs/by-name/se/segger-jlink/qt4-bundled.nix b/pkgs/by-name/se/segger-jlink/qt4-bundled.nix
index db98360910eb..7d545f308dd6 100644
--- a/pkgs/by-name/se/segger-jlink/qt4-bundled.nix
+++ b/pkgs/by-name/se/segger-jlink/qt4-bundled.nix
@@ -6,6 +6,7 @@
   autoPatchelfHook,
   fontconfig,
   xorg,
+  libxfixes,
   libxcursor,
   libx11,
   libsm,
@@ -24,7 +25,7 @@ stdenv.mkDerivation {
     (lib.getLib stdenv.cc.cc)
     fontconfig
     xorg.libXrandr
-    xorg.libXfixes
+    libxfixes
     libxcursor
     libsm
     libice
diff --git a/pkgs/by-name/se/segger-ozone/package.nix b/pkgs/by-name/se/segger-ozone/package.nix
index f1d3776b6443..b97411296d9a 100644
--- a/pkgs/by-name/se/segger-ozone/package.nix
+++ b/pkgs/by-name/se/segger-ozone/package.nix
@@ -10,7 +10,7 @@
   libsm,
   libx11,
   libxcursor,
-  libXfixes,
+  libxfixes,
   libXrandr,
   libXrender,
   makeDesktopItem,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libx11
     libxcursor
-    libXfixes
+    libxfixes
     libXrandr
     libXrender
     (lib.getLib stdenv.cc.cc)
diff --git a/pkgs/by-name/si/sidequest/package.nix b/pkgs/by-name/si/sidequest/package.nix
index 0c442dc2f510..0eb5ed0c5ec2 100644
--- a/pkgs/by-name/si/sidequest/package.nix
+++ b/pkgs/by-name/si/sidequest/package.nix
@@ -21,6 +21,7 @@
   nspr,
   libdrm,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcomposite,
@@ -104,7 +105,7 @@ let
             libxcomposite
             libxdamage
             libxext
-            xorg.libXfixes
+            libxfixes
             xorg.libXrandr
             libxshmfence
             libxkbcommon
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index c32161970bbb..85d6a88908dc 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -31,7 +31,7 @@
   libXrandr,
   libxcomposite,
   libxext,
-  libXfixes,
+  libxfixes,
   libXrender,
   libXtst,
   libXScrnSaver,
@@ -174,7 +174,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/by-name/sl/slack/linux.nix b/pkgs/by-name/sl/slack/linux.nix
index e8b1bfae412e..e77791a588cb 100644
--- a/pkgs/by-name/sl/slack/linux.nix
+++ b/pkgs/by-name/sl/slack/linux.nix
@@ -41,6 +41,7 @@
   wayland,
   xdg-utils,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -96,7 +97,7 @@ stdenv.mkDerivation rec {
       libxcursor
       libxdamage
       libxext
-      xorg.libXfixes
+      libxfixes
       xorg.libXi
       xorg.libXrandr
       xorg.libXrender
diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index 33c7186002d1..45f0860dc75f 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -25,7 +25,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -92,7 +92,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/by-name/so/sointu/package.nix b/pkgs/by-name/so/sointu/package.nix
index 03dc7e455ea4..b3e096f0e104 100644
--- a/pkgs/by-name/so/sointu/package.nix
+++ b/pkgs/by-name/so/sointu/package.nix
@@ -10,7 +10,7 @@
   libxkbcommon,
   vulkan-headers,
   wayland,
-  xorg,
+  libxfixes,
   libxcursor,
   libx11,
 }:
@@ -39,7 +39,7 @@ buildGoModule rec {
     wayland
     libx11
     libxcursor
-    xorg.libXfixes
+    libxfixes
   ];
 
   proxyVendor = true;
diff --git a/pkgs/by-name/sp/spice-vdagent/package.nix b/pkgs/by-name/sp/spice-vdagent/package.nix
index 20d3503f23ab..f68ebba9cf24 100644
--- a/pkgs/by-name/sp/spice-vdagent/package.nix
+++ b/pkgs/by-name/sp/spice-vdagent/package.nix
@@ -10,7 +10,7 @@
   libxcb,
   libXrandr,
   libXinerama,
-  libXfixes,
+  libxfixes,
   dbus,
   libdrm,
   systemd,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     libxcb
     libXrandr
     libXinerama
-    libXfixes
+    libxfixes
     dbus
     systemd
   ];
diff --git a/pkgs/by-name/sp/spice/package.nix b/pkgs/by-name/sp/spice/package.nix
index 9c6225af8cfa..894d021fc2fe 100644
--- a/pkgs/by-name/sp/spice/package.nix
+++ b/pkgs/by-name/sp/spice/package.nix
@@ -9,7 +9,7 @@
   alsa-lib,
   openssl,
   libXrandr,
-  libXfixes,
+  libxfixes,
   libxext,
   libXrender,
   libXinerama,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     glib
     gst_all_1.gst-plugins-base
     libxext
-    libXfixes
+    libxfixes
     libXinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index 14ec5b38fcd8..93556c17cf57 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -96,7 +97,7 @@ let
     libxcursor
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/by-name/st/stardust-xr-server/package.nix b/pkgs/by-name/st/stardust-xr-server/package.nix
index c1dd538ad7b4..fa2a6700256b 100644
--- a/pkgs/by-name/st/stardust-xr-server/package.nix
+++ b/pkgs/by-name/st/stardust-xr-server/package.nix
@@ -11,7 +11,7 @@
   libgbm,
   openxr-loader,
   pkg-config,
-  xorg,
+  libxfixes,
   libx11,
 }:
 
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage rec {
     libgbm
     openxr-loader
     libx11
-    xorg.libXfixes
+    libxfixes
   ];
 
   CPM_SOURCE_CACHE = "./build";
diff --git a/pkgs/by-name/st/staruml/package.nix b/pkgs/by-name/st/staruml/package.nix
index 7779b899331a..cdd2dd8a885c 100644
--- a/pkgs/by-name/st/staruml/package.nix
+++ b/pkgs/by-name/st/staruml/package.nix
@@ -9,6 +9,7 @@
   glib,
   systemd,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -88,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
           libxcomposite
           libxcursor
           libxext
-          xorg.libXfixes
+          libxfixes
           xorg.libXi
           xorg.libXrender
           xorg.libXtst
diff --git a/pkgs/by-name/st/stm32cubemx/package.nix b/pkgs/by-name/st/stm32cubemx/package.nix
index a6a4d74737ed..88fa9ab088b8 100644
--- a/pkgs/by-name/st/stm32cubemx/package.nix
+++ b/pkgs/by-name/st/stm32cubemx/package.nix
@@ -135,7 +135,7 @@ buildFHSEnv {
       libxcomposite
       libxdamage
       libxext
-      xorg.libXfixes
+      libxfixes
       xorg.libXrandr
       libgcrypt
       openssl
diff --git a/pkgs/by-name/su/sumo/package.nix b/pkgs/by-name/su/sumo/package.nix
index 4e6f1ca40404..63a93fa378b9 100644
--- a/pkgs/by-name/su/sumo/package.nix
+++ b/pkgs/by-name/su/sumo/package.nix
@@ -27,6 +27,7 @@
   swig,
   xercesc,
   xorg,
+  libxfixes,
   libxext,
   libxcursor,
   zlib,
@@ -75,7 +76,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcursor
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXft
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index 001701f74995..e7d1a48ee5ea 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -12,6 +12,7 @@
   libevdev,
   libpulseaudio,
   xorg,
+  libxfixes,
   libxdmcp,
   libx11,
   libxcb,
@@ -134,7 +135,7 @@ stdenv'.mkDerivation (finalAttrs: {
     libpulseaudio
     libx11
     libxcb
-    xorg.libXfixes
+    libxfixes
     xorg.libXrandr
     xorg.libXtst
     xorg.libXi
diff --git a/pkgs/by-name/ta/tana/package.nix b/pkgs/by-name/ta/tana/package.nix
index 8ab83df8253c..12b79bdc4f88 100644
--- a/pkgs/by-name/ta/tana/package.nix
+++ b/pkgs/by-name/ta/tana/package.nix
@@ -4,7 +4,7 @@
   libxcomposite,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXrandr,
   stdenv,
   lib,
@@ -50,7 +50,7 @@ let
     libxcomposite
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libxkbcommon
     libXrandr
     nspr
diff --git a/pkgs/by-name/te/teamspeak6-client/package.nix b/pkgs/by-name/te/teamspeak6-client/package.nix
index 5dc4b15235b4..34802ef4d19c 100644
--- a/pkgs/by-name/te/teamspeak6-client/package.nix
+++ b/pkgs/by-name/te/teamspeak6-client/package.nix
@@ -27,6 +27,7 @@
   udev,
   libGL,
   xorg,
+  libxfixes,
   libxdamage,
   libx11,
   libxshmfence,
@@ -65,7 +66,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     libx11
     xorg.libXScrnSaver
     libxdamage
-    xorg.libXfixes
+    libxfixes
     libxshmfence
     xorg.libXtst
   ];
diff --git a/pkgs/by-name/ti/tidal-hifi/package.nix b/pkgs/by-name/ti/tidal-hifi/package.nix
index 1c53eb56a7f6..cef9e752ba22 100644
--- a/pkgs/by-name/ti/tidal-hifi/package.nix
+++ b/pkgs/by-name/ti/tidal-hifi/package.nix
@@ -31,7 +31,7 @@
   libxcomposite,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXrandr,
   libxkbfile,
   pango,
@@ -67,7 +67,7 @@ let
     libxcomposite
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXrandr
     libxkbfile
     pango
diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index 3857a7fea26c..67bf667a555b 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -24,7 +24,7 @@
   bash,
   libxcomposite,
   libxdamage,
-  libXfixes,
+  libxfixes,
   libXtst,
   nss,
   libXxf86vm,
@@ -94,7 +94,7 @@ buildFHSEnv {
     cairo
     libxcomposite
     libxdamage
-    libXfixes
+    libxfixes
     libXtst
     nss
     libXxf86vm
diff --git a/pkgs/by-name/tr/transito/package.nix b/pkgs/by-name/tr/transito/package.nix
index c2894f001398..cb00fb1f4e25 100644
--- a/pkgs/by-name/tr/transito/package.nix
+++ b/pkgs/by-name/tr/transito/package.nix
@@ -7,7 +7,7 @@
   vulkan-headers,
   libxkbcommon,
   wayland,
-  xorg,
+  libxfixes,
   libxcursor,
   libx11,
   libxcb,
@@ -34,7 +34,7 @@ buildGoModule rec {
     wayland
     libx11
     libxcursor
-    xorg.libXfixes
+    libxfixes
     libxcb
     libGL
     sqlite
diff --git a/pkgs/by-name/ty/typora/package.nix b/pkgs/by-name/ty/typora/package.nix
index ee5bd2c4d4c7..31002fe17867 100644
--- a/pkgs/by-name/ty/typora/package.nix
+++ b/pkgs/by-name/ty/typora/package.nix
@@ -92,7 +92,7 @@ let
         libxcomposite
         libxdamage
         libxext
-        xorg.libXfixes
+        libxfixes
         libxcb
       ]);
     runScript = ''
diff --git a/pkgs/by-name/un/unclutter-xfixes/package.nix b/pkgs/by-name/un/unclutter-xfixes/package.nix
index 0433d0bd2c2b..72d1e5ad137e 100644
--- a/pkgs/by-name/un/unclutter-xfixes/package.nix
+++ b/pkgs/by-name/un/unclutter-xfixes/package.nix
@@ -6,7 +6,7 @@
   libx11,
   libxext,
   libXi,
-  libXfixes,
+  libxfixes,
   pkg-config,
   asciidoc,
   libxslt,
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
     libx11
     libxext
     libXi
-    libXfixes
+    libxfixes
   ];
 
   prePatch = ''
diff --git a/pkgs/by-name/un/unityhub/package.nix b/pkgs/by-name/un/unityhub/package.nix
index d733d2c117cb..847bed357cf3 100644
--- a/pkgs/by-name/un/unityhub/package.nix
+++ b/pkgs/by-name/un/unityhub/package.nix
@@ -70,7 +70,7 @@ stdenv.mkDerivation rec {
         libxcomposite
         libxext
         libxdamage
-        xorg.libXfixes
+        libxfixes
         libxcb
         libxshmfence
         xorg.libXScrnSaver
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index 6d28b77f9e78..e4548aef02c9 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -29,7 +29,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index dc034f39f50d..c9ea851c0f5a 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -56,6 +56,7 @@
   wavpack,
   wayland,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -148,7 +149,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/by-name/vi/vinegar/package.nix b/pkgs/by-name/vi/vinegar/package.nix
index 7a937a27e6e4..cfdb27fd995a 100644
--- a/pkgs/by-name/vi/vinegar/package.nix
+++ b/pkgs/by-name/vi/vinegar/package.nix
@@ -19,7 +19,7 @@
   vulkan-loader,
   wayland,
   winetricks,
-  xorg,
+  libxfixes,
   libxcursor,
   libx11,
   symlinkJoin,
@@ -95,7 +95,7 @@ buildGoModule (finalAttrs: {
     winetricks
     libx11
     libxcursor
-    xorg.libXfixes
+    libxfixes
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index b0f71d9fe63e..fb59af0eb1e4 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -10,7 +10,7 @@
   libice,
   libxkbcommon,
   libxshmfence,
-  libXfixes,
+  libxfixes,
   libXt,
   libXi,
   libxcursor,
@@ -115,7 +115,7 @@ stdenv.mkDerivation rec {
     libXi
     libXft
     libxcursor
-    libXfixes
+    libxfixes
     libXScrnSaver
     libxcomposite
     libxdamage
diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 884a92c00211..efa75c67f000 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -20,6 +20,7 @@
   libGL,
   numactl,
   xorg,
+  libxfixes,
   libxext,
   libxdmcp,
   libxdamage,
@@ -120,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libxdmcp
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXft
     xorg.libXinerama
     xorg.libXi
diff --git a/pkgs/by-name/vo/volctl/package.nix b/pkgs/by-name/vo/volctl/package.nix
index cb0bc1c98c37..84cf73f9473a 100644
--- a/pkgs/by-name/vo/volctl/package.nix
+++ b/pkgs/by-name/vo/volctl/package.nix
@@ -8,7 +8,7 @@
   glib,
   gtk3,
   pango,
-  xorg,
+  libxfixes,
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -25,8 +25,8 @@ python3Packages.buildPythonApplication rec {
 
   postPatch = ''
     substituteInPlace volctl/xwrappers.py \
-      --replace 'libXfixes.so' "${xorg.libXfixes}/lib/libXfixes.so" \
-      --replace 'libXfixes.so.3' "${xorg.libXfixes}/lib/libXfixes.so.3"
+      --replace 'libXfixes.so' "${libxfixes}/lib/libXfixes.so" \
+      --replace 'libXfixes.so.3' "${libxfixes}/lib/libXfixes.so.3"
   '';
 
   preBuild = ''
diff --git a/pkgs/by-name/wa/warpd/package.nix b/pkgs/by-name/wa/warpd/package.nix
index 0f2c258fe4f9..f79d073ff0f9 100644
--- a/pkgs/by-name/wa/warpd/package.nix
+++ b/pkgs/by-name/wa/warpd/package.nix
@@ -11,7 +11,7 @@
   libXi,
   libXinerama,
   libXft,
-  libXfixes,
+  libxfixes,
   libXtst,
   libx11,
   libxext,
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
       libXi
       libXinerama
       libXft
-      libXfixes
+      libxfixes
       libXtst
       libx11
       libxext
diff --git a/pkgs/by-name/wa/waveterm/package.nix b/pkgs/by-name/wa/waveterm/package.nix
index 3e3d56926619..f1136587666f 100644
--- a/pkgs/by-name/wa/waveterm/package.nix
+++ b/pkgs/by-name/wa/waveterm/package.nix
@@ -15,7 +15,7 @@
   libxcomposite,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXrandr,
   libgbm,
   expat,
@@ -84,7 +84,7 @@ let
       libxcomposite
       libxdamage
       libxext
-      libXfixes
+      libxfixes
       libXrandr
       libgbm
       expat
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index fe17b30ee747..4fabed7ce1b2 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -38,7 +38,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXrandr,
   libXrender,
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxdamage
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXrandr
     libXrender
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index 28e775b6825d..66e9878eeac4 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -7,6 +7,7 @@
   nss,
   nspr,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -92,7 +93,7 @@ let
     xorg.libXi
     xorg.libXft
     libxcursor
-    xorg.libXfixes
+    libxfixes
     xorg.libXScrnSaver
     libxcomposite
     libxdamage
diff --git a/pkgs/by-name/we/weylus/package.nix b/pkgs/by-name/we/weylus/package.nix
index abac788e41be..6014492babe5 100644
--- a/pkgs/by-name/we/weylus/package.nix
+++ b/pkgs/by-name/we/weylus/package.nix
@@ -10,6 +10,7 @@
   libva,
   gst_all_1,
   xorg,
+  libxfixes,
   libxext,
   libxcursor,
   libxcomposite,
@@ -50,7 +51,7 @@ rustPlatform.buildRustPackage {
     xorg.libXinerama
     libxcursor
     xorg.libXrender
-    xorg.libXfixes
+    libxfixes
     xorg.libXtst
     xorg.libXrandr
     libxcomposite
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix b/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
index 68d6432c7c66..bfe3933a76fe 100644
--- a/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
+++ b/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libx11,
   libxext,
-  libXfixes,
+  libxfixes,
   libXmu,
   libXpm,
   pkg-config,
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxext
-    libXfixes
+    libxfixes
     libXmu
     libXpm
   ];
diff --git a/pkgs/by-name/x1/x11vnc/package.nix b/pkgs/by-name/x1/x11vnc/package.nix
index 75dd6aa022f1..a2ac43061d9d 100644
--- a/pkgs/by-name/x1/x11vnc/package.nix
+++ b/pkgs/by-name/x1/x11vnc/package.nix
@@ -6,6 +6,7 @@
   zlib,
   libjpeg,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libx11,
@@ -35,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    xorg.libXfixes
+    libxfixes
     xorgproto
     openssl
     libxdamage
diff --git a/pkgs/by-name/xb/xbanish/package.nix b/pkgs/by-name/xb/xbanish/package.nix
index cf8465248696..f8cdaa223d10 100644
--- a/pkgs/by-name/xb/xbanish/package.nix
+++ b/pkgs/by-name/xb/xbanish/package.nix
@@ -5,7 +5,7 @@
   libx11,
   libXi,
   libXt,
-  libXfixes,
+  libxfixes,
   libxext,
 }:
 
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
     libx11
     libXi
     libXt
-    libXfixes
+    libxfixes
     libxext
   ];
 
diff --git a/pkgs/by-name/xf/xfce4-screenshooter/package.nix b/pkgs/by-name/xf/xfce4-screenshooter/package.nix
index db790b07630b..8a4cf832b49a 100644
--- a/pkgs/by-name/xf/xfce4-screenshooter/package.nix
+++ b/pkgs/by-name/xf/xfce4-screenshooter/package.nix
@@ -14,7 +14,7 @@
   gtk-layer-shell,
   libx11,
   libxext,
-  libXfixes,
+  libxfixes,
   libXtst,
   libxfce4ui,
   libxfce4util,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk-layer-shell
     libx11
     libxext
-    libXfixes
+    libxfixes
     libXtst
     libxfce4ui
     libxfce4util
diff --git a/pkgs/by-name/xm/xmind/package.nix b/pkgs/by-name/xm/xmind/package.nix
index 3c8423551322..90de38c9d248 100644
--- a/pkgs/by-name/xm/xmind/package.nix
+++ b/pkgs/by-name/xm/xmind/package.nix
@@ -18,6 +18,7 @@
   alsa-lib,
   expat,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcomposite,
@@ -50,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcb
     libxcomposite
     libxdamage
-    xorg.libXfixes
+    libxfixes
     xorg.libXrandr
     libxkbfile
     glib
diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index e7080dedbe66..ef9bc2f3f53b 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -14,7 +14,7 @@
   libx11,
   libxext,
   libxdamage,
-  libXfixes,
+  libxfixes,
   libxcb,
   libxcomposite,
   libxcursor,
@@ -74,7 +74,7 @@ stdenvNoCC.mkDerivation rec {
     libx11
     libxext
     libxdamage
-    libXfixes
+    libxfixes
     libxcb
     libxcomposite
     libxcursor
diff --git a/pkgs/by-name/xp/xpointerbarrier/package.nix b/pkgs/by-name/xp/xpointerbarrier/package.nix
index b23d05f27118..a10c63b2d247 100644
--- a/pkgs/by-name/xp/xpointerbarrier/package.nix
+++ b/pkgs/by-name/xp/xpointerbarrier/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   libx11,
-  libXfixes,
+  libxfixes,
   libXrandr,
   gitUpdater,
 }:
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXfixes
+    libxfixes
     libXrandr
   ];
 
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index ee0f2550eb3e..60d27a4e14a0 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -42,6 +42,7 @@
   xauth,
   xdg-utils,
   xorg,
+  libxfixes,
   libxdamage,
   libxcomposite,
   libx11,
@@ -136,7 +137,7 @@ effectiveBuildPythonApplication rec {
     libx11
     libxcomposite
     libxdamage
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     libxkbfile
     xorg.libXrandr
diff --git a/pkgs/by-name/xr/xrdp/package.nix b/pkgs/by-name/xr/xrdp/package.nix
index c8d4828cfd1c..82494f9dc0a5 100644
--- a/pkgs/by-name/xr/xrdp/package.nix
+++ b/pkgs/by-name/xr/xrdp/package.nix
@@ -18,6 +18,7 @@
   libopus,
   nasm,
   xorg,
+  libxfixes,
   libx11,
   xauth,
   lame,
@@ -112,7 +113,7 @@ let
       pixman
       systemd
       libx11
-      xorg.libXfixes
+      libxfixes
       xorg.libXrandr
     ];
 
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index 9d4bac545fba..f7be99834766 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -16,7 +16,7 @@
   libxaw,
   libxdmcp,
   libxext,
-  libXfixes,
+  libxfixes,
   libXfont2,
   libXmu,
   libXpm,
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
     libxaw
     libxdmcp
     libxext
-    libXfixes
+    libxfixes
     libXfont2
     libXmu
     libXpm
diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index cd90d1b3814e..431c39f9a7e2 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -200,7 +200,7 @@ let
       pkgs.libxcomposite
       pkgs.libxdamage
       pkgs.libxext
-      pkgs.xorg.libXfixes
+      pkgs.libxfixes
       pkgs.xorg.libXrandr
       pkgs.xorg.libXrender
       pkgs.xorg.libXtst
diff --git a/pkgs/by-name/zo/zotero-beta/package.nix b/pkgs/by-name/zo/zotero-beta/package.nix
index 5a2104f81ca9..83f22d15c9bb 100644
--- a/pkgs/by-name/zo/zotero-beta/package.nix
+++ b/pkgs/by-name/zo/zotero-beta/package.nix
@@ -13,6 +13,7 @@
   gtk3,
   libGL,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -55,7 +56,7 @@ stdenv.mkDerivation rec {
       libxcursor
       libxdamage
       libxext
-      xorg.libXfixes
+      libxfixes
       xorg.libXi
       xorg.libXrandr
       xorg.libXtst
diff --git a/pkgs/by-name/zo/zotero/linux.nix b/pkgs/by-name/zo/zotero/linux.nix
index b88fc3d6b4ae..ae5723146f04 100644
--- a/pkgs/by-name/zo/zotero/linux.nix
+++ b/pkgs/by-name/zo/zotero/linux.nix
@@ -16,6 +16,7 @@
   libGL,
   libva,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -62,7 +63,7 @@ stdenv.mkDerivation rec {
         libxcursor
         libxdamage
         libxext
-        xorg.libXfixes
+        libxfixes
         xorg.libXi
         xorg.libXrandr
         xorg.libXtst
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index ffa69ca7e135..4822314699f4 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -54,6 +54,7 @@
   wayland-scanner,
   writeText,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -144,7 +145,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXinerama
     xorg.libXrandr
diff --git a/pkgs/development/compilers/flutter/engine/package.nix b/pkgs/development/compilers/flutter/engine/package.nix
index 3dd0434213c8..72f918927341 100644
--- a/pkgs/development/compilers/flutter/engine/package.nix
+++ b/pkgs/development/compilers/flutter/engine/package.nix
@@ -20,6 +20,7 @@
   gn,
   openbox,
   xorg,
+  libxfixes,
   libxext,
   libxcursor,
   libx11,
@@ -127,7 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
               xorg.libXinerama
               xorg.libXi
               libxext
-              xorg.libXfixes
+              libxfixes
               xorg.libXxf86vm
               xorgproto
               zlib
diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index 0e403d37c562..bb9d411a3f80 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -23,7 +23,7 @@
   libxcursor,
   libxdmcp,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXpm,
   libXt,
@@ -96,7 +96,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxdmcp
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXpm
     libXt
diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
index 4ffa378b35f0..b6447987e793 100644
--- a/pkgs/development/libraries/fltk/1.4.nix
+++ b/pkgs/development/libraries/fltk/1.4.nix
@@ -12,7 +12,7 @@
   libx11,
   libxext,
   libXinerama,
-  libXfixes,
+  libxfixes,
   libxcursor,
   libXft,
   libXrender,
@@ -110,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libXinerama
-    libXfixes
+    libxfixes
     libxcursor
     libXft
     libXrender
diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
index d1f987b05e94..2ee1a42b4daa 100644
--- a/pkgs/development/libraries/fltk/default.nix
+++ b/pkgs/development/libraries/fltk/default.nix
@@ -12,7 +12,7 @@
   libx11,
   libxext,
   libXinerama,
-  libXfixes,
+  libxfixes,
   libxcursor,
   libXft,
   libXrender,
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libXinerama
-    libXfixes
+    libxfixes
     libxcursor
     libXft
     libXrender
diff --git a/pkgs/development/libraries/fox/fox-1.6.nix b/pkgs/development/libraries/fox/fox-1.6.nix
index fa0ed0c3b972..846191829d22 100644
--- a/pkgs/development/libraries/fox/fox-1.6.nix
+++ b/pkgs/development/libraries/fox/fox-1.6.nix
@@ -13,7 +13,7 @@
   libGL,
   libxext,
   libXft,
-  libXfixes,
+  libxfixes,
   mesa,
   xinput,
 }:
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     libXft
     libGLU
     libGL
-    libXfixes
+    libxfixes
     xinput
   ];
 
diff --git a/pkgs/development/libraries/gstreamer/good/default.nix b/pkgs/development/libraries/gstreamer/good/default.nix
index d705ed794233..96fffb38c9e1 100644
--- a/pkgs/development/libraries/gstreamer/good/default.nix
+++ b/pkgs/development/libraries/gstreamer/good/default.nix
@@ -48,6 +48,7 @@
   libjack2,
   enableX11 ? stdenv.hostPlatform.isLinux,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   ncurses,
@@ -161,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals enableX11 [
     libxext
-    xorg.libXfixes
+    libxfixes
     libxdamage
     xorg.libXtst
     xorg.libXi
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index c63f4c96447b..d38ffd221b5b 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -30,6 +30,7 @@
   compileSchemas ? stdenv.hostPlatform.emulatorAvailable buildPackages,
   fribidi,
   xorg,
+  libxfixes,
   libxdamage,
   libxcursor,
   libxcomposite,
@@ -172,7 +173,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxdamage
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/development/libraries/intel-oneapi/base.nix b/pkgs/development/libraries/intel-oneapi/base.nix
index 5fef1aaecaaf..579fe33158f6 100644
--- a/pkgs/development/libraries/intel-oneapi/base.nix
+++ b/pkgs/development/libraries/intel-oneapi/base.nix
@@ -11,6 +11,7 @@
   libdrm,
   elfutils,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcomposite,
@@ -97,7 +98,7 @@ intel-oneapi.mkIntelOneApi (finalAttrs: {
       libxcb
       libxcomposite
       libxdamage
-      xorg.libXfixes
+      libxfixes
       xorg.libXrandr
       nss
       dbus
@@ -144,7 +145,7 @@ intel-oneapi.mkIntelOneApi (finalAttrs: {
       libxcb
       libxcomposite
       libxdamage
-      xorg.libXfixes
+      libxfixes
       xorg.libXrandr
       glib
       nss
diff --git a/pkgs/development/libraries/libva/1.nix b/pkgs/development/libraries/libva/1.nix
index df02b1f8910d..95f6bcf688b7 100644
--- a/pkgs/development/libraries/libva/1.nix
+++ b/pkgs/development/libraries/libva/1.nix
@@ -7,7 +7,7 @@
   pkg-config,
   libxext,
   libdrm,
-  libXfixes,
+  libxfixes,
   wayland,
   wayland-scanner,
   libffi,
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     libva1-minimal
     libx11
     libxext
-    libXfixes
+    libxfixes
     wayland
     libffi
     libGL
diff --git a/pkgs/development/libraries/libva/default.nix b/pkgs/development/libraries/libva/default.nix
index 64bb0b93f854..7e383fa49352 100644
--- a/pkgs/development/libraries/libva/default.nix
+++ b/pkgs/development/libraries/libva/default.nix
@@ -11,7 +11,7 @@
   libx11,
   libxcb,
   libxext,
-  libXfixes,
+  libxfixes,
   wayland,
   libffi,
   libGL,
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcb
     libxext
-    libXfixes
+    libxfixes
     wayland
     libffi
     libGL
diff --git a/pkgs/development/libraries/libva/utils.nix b/pkgs/development/libraries/libva/utils.nix
index 1daa13398b2e..8b828e33d26e 100644
--- a/pkgs/development/libraries/libva/utils.nix
+++ b/pkgs/development/libraries/libva/utils.nix
@@ -9,7 +9,7 @@
   libva,
   libx11,
   libxext,
-  libXfixes,
+  libxfixes,
   wayland,
 }:
 
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     libva
     libx11
     libxext
-    libXfixes
+    libxfixes
     wayland
   ];
 
diff --git a/pkgs/development/libraries/mesa/darwin.nix b/pkgs/development/libraries/mesa/darwin.nix
index 15fcb2015952..83f3e16bf4ad 100644
--- a/pkgs/development/libraries/mesa/darwin.nix
+++ b/pkgs/development/libraries/mesa/darwin.nix
@@ -11,7 +11,7 @@
   ninja,
   pkg-config,
   python3Packages,
-  xorg,
+  libxfixes,
   libxext,
   libx11,
   libxcb,
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
     llvmPackages.libllvm
     libx11
     libxext
-    xorg.libXfixes
+    libxfixes
     libxcb
     zlib
   ];
diff --git a/pkgs/development/libraries/mesa/default.nix b/pkgs/development/libraries/mesa/default.nix
index fe68809b9fa6..b888a94c5f3c 100644
--- a/pkgs/development/libraries/mesa/default.nix
+++ b/pkgs/development/libraries/mesa/default.nix
@@ -40,6 +40,7 @@
   wayland-scanner,
   xcbutilkeysyms,
   xorg,
+  libxfixes,
   libxext,
   libx11,
   xorgproto,
@@ -275,7 +276,7 @@ stdenv.mkDerivation {
     libx11
     libxcb
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXrandr
     libxshmfence
     xorg.libXxf86vm
diff --git a/pkgs/development/libraries/pipewire/default.nix b/pkgs/development/libraries/pipewire/default.nix
index b9dbef2394f7..5ae322aee350 100644
--- a/pkgs/development/libraries/pipewire/default.nix
+++ b/pkgs/development/libraries/pipewire/default.nix
@@ -57,7 +57,7 @@
   roc-toolkit,
   x11Support ? true,
   libcanberra,
-  xorg,
+  libxfixes,
   libx11,
   libxcb,
   libmysofa,
@@ -170,7 +170,7 @@ stdenv.mkDerivation (finalAttrs: {
     libcanberra
     libx11
     libxcb
-    xorg.libXfixes
+    libxfixes
   ]
   ++ lib.optionals bluezSupport [
     bluez
diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index 055434b0aee7..c2a9ef05327a 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -75,7 +75,7 @@
   freetype,
   fontconfig,
   libx11,
-  libXfixes,
+  libxfixes,
   libXrender,
   libxcursor,
   gl2ps,
@@ -154,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
     openvdb
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libXfixes
+    libxfixes
     libXrender
     libxcursor
   ]
diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index e7b1375601e9..d1c9b86dcf91 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -43,7 +43,7 @@ deployAndroidPackage {
       libx11
       libxext
       libxdamage
-      xorg.libXfixes
+      libxfixes
       libxcb
       libxcomposite
       libxcursor
diff --git a/pkgs/development/python-modules/mss/default.nix b/pkgs/development/python-modules/mss/default.nix
index 13781b0b9bcd..d4df71cc6386 100644
--- a/pkgs/development/python-modules/mss/default.nix
+++ b/pkgs/development/python-modules/mss/default.nix
@@ -10,6 +10,7 @@
 
   # native dependencies
   xorg,
+  libxfixes,
   libx11,
 
   # tests
@@ -34,7 +35,7 @@ buildPythonPackage rec {
   patches = lib.optionals stdenv.hostPlatform.isLinux [
     (replaceVars ./linux-paths.patch {
       x11 = "${libx11}/lib/libX11.so";
-      xfixes = "${xorg.libXfixes}/lib/libXfixes.so";
+      xfixes = "${libxfixes}/lib/libXfixes.so";
       xrandr = "${xorg.libXrandr}/lib/libXrandr.so";
     })
   ];
diff --git a/pkgs/development/tools/electron/binary/generic.nix b/pkgs/development/tools/electron/binary/generic.nix
index f0debe408eab..f8685720a3df 100644
--- a/pkgs/development/tools/electron/binary/generic.nix
+++ b/pkgs/development/tools/electron/binary/generic.nix
@@ -25,6 +25,7 @@
   nss,
   nspr,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcomposite,
@@ -112,7 +113,7 @@ let
     libxcomposite
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXrandr
     libxkbfile
     pango
diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index 3c31013534fa..420446bbf82e 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -12,7 +12,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXinerama,
   libXrandr,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (self: {
     libx11
     libxcursor
     libxext
-    libXfixes
+    libxfixes
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index bf69a5f529d2..45dfd044a6bf 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -29,7 +29,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXfixes,
+  libxfixes,
   libXi,
   libXinerama,
   libxkbcommon,
@@ -498,7 +498,7 @@ let
           libx11
           libxcursor
           libxext
-          libXfixes
+          libxfixes
           libXi
           libXinerama
           libXrandr
diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
index 8b39208e2ff1..e5deba66dd2d 100644
--- a/pkgs/development/tools/nwjs/default.nix
+++ b/pkgs/development/tools/nwjs/default.nix
@@ -35,6 +35,7 @@
   systemd,
   udev,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -76,7 +77,7 @@ let
       libxcursor
       libxdamage
       libxext
-      xorg.libXfixes
+      libxfixes
       xorg.libXi
       xorg.libXrandr
       xorg.libXrender
diff --git a/pkgs/development/web/playwright/chromium-headless-shell.nix b/pkgs/development/web/playwright/chromium-headless-shell.nix
index e7659275e8fa..6b65e04beba1 100644
--- a/pkgs/development/web/playwright/chromium-headless-shell.nix
+++ b/pkgs/development/web/playwright/chromium-headless-shell.nix
@@ -13,7 +13,7 @@
   glib,
   libxcomposite,
   libxdamage,
-  libXfixes,
+  libxfixes,
   libXrandr,
   libgbm,
   libgcc,
@@ -47,7 +47,7 @@ let
       glib
       libxcomposite
       libxdamage
-      libXfixes
+      libxfixes
       libXrandr
       libgbm
       libgcc.lib
diff --git a/pkgs/development/web/playwright/chromium.nix b/pkgs/development/web/playwright/chromium.nix
index 1b6fa42db825..956162a98f86 100644
--- a/pkgs/development/web/playwright/chromium.nix
+++ b/pkgs/development/web/playwright/chromium.nix
@@ -32,6 +32,7 @@
   systemd,
   vulkan-loader,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcomposite,
@@ -89,7 +90,7 @@ let
       libxcomposite
       libxdamage
       libxext
-      xorg.libXfixes
+      libxfixes
       xorg.libXrandr
       libxcb
     ];
diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index b4e67a390ba6..eb50b3d59e5c 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -140,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     xorg.libXft
-    xorg.libXfixes
+    libxfixes
     libsm
     expat
   ]
diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index f2769ae05e1d..f4f842688e5d 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -23,6 +23,7 @@
   pango,
   systemd,
   xorg,
+  libxfixes,
   libxext,
   libxdamage,
   libxcursor,
@@ -78,7 +79,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxdamage
     libxext
-    xorg.libXfixes
+    libxfixes
     xorg.libXi
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 361f21149708..549c9bb307b8 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -38,6 +38,7 @@
   cairo,
   pixman,
   xorg,
+  libxfixes,
   clisp,
   biber,
   woff2,
@@ -758,7 +759,7 @@ rec {
       xorg.libXmu
       libxaw
       libxext
-      xorg.libXfixes
+      libxfixes
     ];
 
     preConfigure = "cd texk/xdvik";
