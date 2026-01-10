From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 095/100] treewide: rename all references to xorg.libXrender to libxrender
Date: Sat, 10 Jan 2026 21:52:37 +0000
Message-ID: <478832.patch.2888fe880cbe@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/2888fe880cbe40a5a509961c7cb211df59c4bdf0
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../editors/android-studio-for-platform/common.nix        | 4 ++--
 pkgs/applications/editors/android-studio/common.nix       | 4 ++--
 pkgs/applications/editors/eclipse/build-eclipse.nix       | 6 +++---
 pkgs/applications/editors/eclipse/default.nix             | 4 ++--
 pkgs/applications/emulators/wine/base.nix                 | 2 +-
 .../graphics/unigine-superposition/default.nix            | 6 +++---
 pkgs/applications/misc/googleearth-pro/default.nix        | 4 ++--
 pkgs/applications/networking/dropbox/default.nix          | 2 +-
 .../networking/instant-messengers/discord/linux.nix       | 4 ++--
 .../networking/instant-messengers/franz/generic.nix       | 3 ++-
 .../telegram/telegram-desktop/tg_owt.nix                  | 4 ++--
 .../networking/remote/citrix-workspace/generic.nix        | 3 ++-
 pkgs/applications/office/softmaker/generic.nix            | 4 ++--
 pkgs/applications/science/electronics/eagle/eagle.nix     | 6 +++---
 pkgs/applications/science/math/wolfram-engine/default.nix | 3 ++-
 .../terminal-emulators/rxvt-unicode/default.nix           | 4 ++--
 pkgs/applications/version-management/p4v/linux.nix        | 4 ++--
 pkgs/applications/video/streamlink-twitch-gui/bin.nix     | 3 ++-
 pkgs/applications/video/vdr/xineliboutput/default.nix     | 4 ++--
 pkgs/applications/window-managers/evilwm/default.nix      | 4 ++--
 pkgs/applications/window-managers/jwm/default.nix         | 4 ++--
 pkgs/build-support/appimage/default.nix                   | 2 +-
 pkgs/build-support/build-mozilla-mach/default.nix         | 3 ++-
 pkgs/by-name/_4/_4d-minesweeper/package.nix               | 4 ++--
 pkgs/by-name/a-/a-keys-path/package.nix                   | 4 ++--
 pkgs/by-name/ai/airwin2rack/package.nix                   | 3 ++-
 pkgs/by-name/al/alock/package.nix                         | 4 ++--
 pkgs/by-name/al/alttab/package.nix                        | 4 ++--
 pkgs/by-name/an/anydesk/package.nix                       | 3 ++-
 pkgs/by-name/ap/appgate-sdp/package.nix                   | 3 ++-
 pkgs/by-name/ar/argyllcms/package.nix                     | 4 ++--
 pkgs/by-name/av/avocode/package.nix                       | 3 ++-
 pkgs/by-name/bl/blender/package.nix                       | 4 ++--
 pkgs/by-name/bl/bloodhound/package.nix                    | 3 ++-
 pkgs/by-name/bo/bottles/package.nix                       | 2 +-
 pkgs/by-name/br/brave/make-brave.nix                      | 4 ++--
 pkgs/by-name/ca/cairo/package.nix                         | 4 ++--
 pkgs/by-name/ce/cemu/package.nix                          | 4 ++--
 pkgs/by-name/ci/cinnamon-session/package.nix              | 3 ++-
 pkgs/by-name/ci/ciscoPacketTracer8/package.nix            | 3 ++-
 pkgs/by-name/cl/clanlib/package.nix                       | 4 ++--
 pkgs/by-name/co/codeql/package.nix                        | 3 ++-
 pkgs/by-name/co/conda/package.nix                         | 4 ++--
 pkgs/by-name/co/cov-build/package.nix                     | 3 ++-
 pkgs/by-name/da/davinci-resolve/package.nix               | 3 ++-
 pkgs/by-name/di/directfb/package.nix                      | 4 ++--
 pkgs/by-name/di/distrho-ports/package.nix                 | 4 ++--
 pkgs/by-name/ec/eclipse-mat/package.nix                   | 6 +++---
 pkgs/by-name/el/electricsheep/package.nix                 | 4 ++--
 pkgs/by-name/el/electron-fiddle/package.nix               | 2 +-
 pkgs/by-name/en/enpass/package.nix                        | 3 ++-
 pkgs/by-name/en/envision/package.nix                      | 2 +-
 pkgs/by-name/ev/everspace/package.nix                     | 3 ++-
 pkgs/by-name/ex/exodus/package.nix                        | 3 ++-
 pkgs/by-name/fa/fastcompmgr/package.nix                   | 4 ++--
 pkgs/by-name/fe/feishu/package.nix                        | 4 ++--
 pkgs/by-name/fe/fex/package.nix                           | 4 ++--
 pkgs/by-name/fi/find-cursor/package.nix                   | 4 ++--
 pkgs/by-name/fl/fluxbox/package.nix                       | 4 ++--
 pkgs/by-name/fr/freerdp/package.nix                       | 4 ++--
 pkgs/by-name/ga/gamescope/package.nix                     | 3 ++-
 pkgs/by-name/ge/genymotion/package.nix                    | 4 ++--
 pkgs/by-name/gi/gitkraken/package.nix                     | 4 ++--
 pkgs/by-name/gl/glamoroustoolkit/package.nix              | 4 ++--
 pkgs/by-name/gl/glava/package.nix                         | 4 ++--
 pkgs/by-name/gm/gmsh/package.nix                          | 4 ++--
 pkgs/by-name/go/google-chrome/package.nix                 | 4 ++--
 pkgs/by-name/go/gorilla-bin/package.nix                   | 4 ++--
 pkgs/by-name/ha/hackedbox/package.nix                     | 4 ++--
 pkgs/by-name/he/helm/package.nix                          | 4 ++--
 pkgs/by-name/he/herbstluftwm/package.nix                  | 4 ++--
 pkgs/by-name/he/hey-mail/package.nix                      | 3 ++-
 pkgs/by-name/ho/houdini/package.nix                       | 4 ++--
 pkgs/by-name/ho/hover/package.nix                         | 3 ++-
 pkgs/by-name/hu/hubstaff/package.nix                      | 4 ++--
 pkgs/by-name/hy/hyper/package.nix                         | 4 ++--
 pkgs/by-name/id/ida-free/package.nix                      | 3 ++-
 pkgs/by-name/ip/ipmiview/package.nix                      | 3 ++-
 pkgs/by-name/is/isle-portable/package.nix                 | 4 ++--
 pkgs/by-name/ja/jaaa/package.nix                          | 4 ++--
 pkgs/by-name/jo/jogl/package.nix                          | 3 ++-
 pkgs/by-name/ki/kingstvis/package.nix                     | 4 ++--
 pkgs/by-name/ko/kodelife/package.nix                      | 4 ++--
 pkgs/by-name/la/lattice-diamond/package.nix               | 3 ++-
 pkgs/by-name/le/legends-of-equestria/package.nix          | 3 ++-
 pkgs/by-name/li/libgdiplus/package.nix                    | 4 ++--
 pkgs/by-name/li/liquidwar/package.nix                     | 4 ++--
 pkgs/by-name/lo/lorien/package.nix                        | 4 ++--
 pkgs/by-name/lu/lutris/package.nix                        | 2 +-
 pkgs/by-name/ma/marvin/package.nix                        | 4 ++--
 pkgs/by-name/ma/material-maker/package.nix                | 4 ++--
 pkgs/by-name/ma/mathematica/generic.nix                   | 3 ++-
 pkgs/by-name/me/methane/package.nix                       | 4 ++--
 pkgs/by-name/mi/microsoft-edge/package.nix                | 4 ++--
 pkgs/by-name/mo/mongodb-compass/package.nix               | 3 ++-
 pkgs/by-name/mo/motif/package.nix                         | 4 ++--
 pkgs/by-name/mu/mullvad-browser/package.nix               | 4 ++--
 pkgs/by-name/mu/mullvad-vpn/package.nix                   | 3 ++-
 pkgs/by-name/mu/mutter46/package.nix                      | 4 ++--
 pkgs/by-name/ne/neothesia/package.nix                     | 4 ++--
 pkgs/by-name/no/nordpass/package.nix                      | 3 ++-
 pkgs/by-name/oh/oh-my-git/package.nix                     | 4 ++--
 pkgs/by-name/oi/oilrush/package.nix                       | 8 ++++----
 pkgs/by-name/ol/olvid/package.nix                         | 4 ++--
 pkgs/by-name/om/omnissa-horizon-client/package.nix        | 2 +-
 pkgs/by-name/on/onlyoffice-desktopeditors/package.nix     | 3 ++-
 pkgs/by-name/op/open-vm-tools/package.nix                 | 4 ++--
 pkgs/by-name/ox/oxwm/package.nix                          | 4 ++--
 pkgs/by-name/pc/pcb/package.nix                           | 4 ++--
 pkgs/by-name/pe/pencil/package.nix                        | 3 ++-
 pkgs/by-name/pi/piglit/package.nix                        | 4 ++--
 pkgs/by-name/pl/planetary_annihilation/package.nix        | 4 ++--
 pkgs/by-name/pl/plex-desktop/package.nix                  | 3 ++-
 pkgs/by-name/pl/plex-htpc/package.nix                     | 3 ++-
 pkgs/by-name/pl/plugdata/package.nix                      | 3 ++-
 pkgs/by-name/pm/pmenu/package.nix                         | 4 ++--
 pkgs/by-name/po/polar-bookshelf/package.nix               | 4 ++--
 pkgs/by-name/po/polar-bookshelf1/package.nix              | 4 ++--
 pkgs/by-name/po/postman/linux.nix                         | 4 ++--
 pkgs/by-name/pr/premid/package.nix                        | 4 ++--
 pkgs/by-name/pr/proteus/package.nix                       | 4 ++--
 pkgs/by-name/qq/qqmusic/package.nix                       | 3 ++-
 pkgs/by-name/qu/quartus-prime-lite/package.nix            | 2 +-
 pkgs/by-name/ra/rapidraw/package.nix                      | 4 ++--
 pkgs/by-name/re/react-native-debugger/package.nix         | 3 ++-
 pkgs/by-name/ro/roam-research/linux.nix                   | 4 ++--
 pkgs/by-name/ro/robo3t/package.nix                        | 4 ++--
 pkgs/by-name/sa/saleae-logic-2/package.nix                | 2 +-
 pkgs/by-name/sa/saleae-logic/package.nix                  | 4 ++--
 pkgs/by-name/sc/scilab-bin/package.nix                    | 3 ++-
 pkgs/by-name/se/seamly2d/package.nix                      | 4 ++--
 pkgs/by-name/se/segger-ozone/package.nix                  | 4 ++--
 pkgs/by-name/sf/sfml/package.nix                          | 4 ++--
 pkgs/by-name/sf/sfml_2/package.nix                        | 4 ++--
 pkgs/by-name/sh/shod/package.nix                          | 4 ++--
 pkgs/by-name/si/signal-desktop-bin/generic.nix            | 4 ++--
 pkgs/by-name/sl/slack/linux.nix                           | 3 ++-
 pkgs/by-name/sl/slop/package.nix                          | 4 ++--
 pkgs/by-name/sn/snapmaker-luban/package.nix               | 4 ++--
 pkgs/by-name/sp/spice/package.nix                         | 4 ++--
 pkgs/by-name/sp/spideroak/package.nix                     | 4 ++--
 pkgs/by-name/sp/spotify/linux.nix                         | 3 ++-
 pkgs/by-name/st/staruml/package.nix                       | 3 ++-
 pkgs/by-name/st/stw/package.nix                           | 4 ++--
 pkgs/by-name/su/sumo/package.nix                          | 4 ++--
 pkgs/by-name/ta/tableplus/linux.nix                       | 4 ++--
 pkgs/by-name/te/tetraproc/package.nix                     | 4 ++--
 pkgs/by-name/ti/tint2/package.nix                         | 4 ++--
 pkgs/by-name/to/tonelib-gfx/package.nix                   | 4 ++--
 pkgs/by-name/to/tonelib-jam/package.nix                   | 4 ++--
 pkgs/by-name/to/tonelib-metal/package.nix                 | 4 ++--
 pkgs/by-name/to/tonelib-noisereducer/package.nix          | 4 ++--
 pkgs/by-name/to/tonelib-zoom/package.nix                  | 4 ++--
 pkgs/by-name/to/tor-browser/package.nix                   | 4 ++--
 pkgs/by-name/to/torcs/package.nix                         | 4 ++--
 pkgs/by-name/to/touchosc/package.nix                      | 4 ++--
 pkgs/by-name/un/unigine-heaven/package.nix                | 4 ++--
 pkgs/by-name/un/unigine-valley/package.nix                | 4 ++--
 pkgs/by-name/up/upwork/package.nix                        | 4 ++--
 pkgs/by-name/ut/utox/package.nix                          | 4 ++--
 pkgs/by-name/vi/viber/package.nix                         | 3 ++-
 pkgs/by-name/vi/vivaldi/package.nix                       | 4 ++--
 pkgs/by-name/vm/vmware-workstation/package.nix            | 3 ++-
 pkgs/by-name/we/weasis/package.nix                        | 3 ++-
 pkgs/by-name/we/webex/package.nix                         | 4 ++--
 pkgs/by-name/we/wechat-uos/package.nix                    | 3 ++-
 pkgs/by-name/we/weylus/package.nix                        | 3 ++-
 pkgs/by-name/wk/wkhtmltopdf/package.nix                   | 4 ++--
 pkgs/by-name/wm/wmii/package.nix                          | 4 ++--
 pkgs/by-name/x1/x11vnc/package.nix                        | 3 ++-
 pkgs/by-name/xf/xf86-input-wacom/package.nix              | 4 ++--
 pkgs/by-name/xk/xkbd/package.nix                          | 4 ++--
 pkgs/by-name/xo/xob/package.nix                           | 4 ++--
 pkgs/by-name/xp/xpipe/package.nix                         | 4 ++--
 pkgs/by-name/xp/xpra/package.nix                          | 3 ++-
 pkgs/by-name/xw/xwayland/package.nix                      | 4 ++--
 pkgs/by-name/xw/xwinwrap/package.nix                      | 4 ++--
 pkgs/by-name/zo/zoom-us/package.nix                       | 2 +-
 pkgs/by-name/zo/zoom/package.nix                          | 3 ++-
 pkgs/desktops/enlightenment/efl/default.nix               | 3 ++-
 pkgs/development/compilers/flutter/engine/package.nix     | 3 ++-
 pkgs/development/compilers/jetbrains-jdk/17.nix           | 4 ++--
 pkgs/development/compilers/jetbrains-jdk/default.nix      | 4 ++--
 pkgs/development/compilers/openjdk/generic.nix            | 4 ++--
 pkgs/development/compilers/temurin-bin/jdk-linux-base.nix | 3 ++-
 pkgs/development/compilers/zulu/common.nix                | 3 ++-
 pkgs/development/interpreters/python/conda/default.nix    | 2 +-
 .../development/interpreters/python/manylinux/default.nix | 2 +-
 pkgs/development/libraries/fltk/1.4.nix                   | 4 ++--
 pkgs/development/libraries/fltk/default.nix               | 4 ++--
 pkgs/development/libraries/gtk/2.x.nix                    | 4 ++--
 pkgs/development/libraries/gtk/3.x.nix                    | 4 ++--
 pkgs/development/libraries/gtk/4.x.nix                    | 4 ++--
 pkgs/development/libraries/keybinder3/default.nix         | 4 ++--
 pkgs/development/libraries/ogre/default.nix               | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtbase.nix        | 8 ++++----
 .../development/libraries/qt-6/modules/qtbase/default.nix | 4 ++--
 pkgs/development/libraries/vtk/generic.nix                | 4 ++--
 pkgs/development/mobile/androidenv/emulator.nix           | 2 +-
 pkgs/development/mobile/androidenv/tools.nix              | 4 ++--
 pkgs/development/python-modules/pyglet/default.nix        | 3 ++-
 pkgs/development/tools/godot/3/default.nix                | 4 ++--
 pkgs/development/tools/godot/common.nix                   | 4 ++--
 pkgs/development/tools/nwjs/default.nix                   | 3 ++-
 pkgs/games/speed-dreams/default.nix                       | 4 ++--
 pkgs/tools/graphics/graphviz/default.nix                  | 4 ++--
 pkgs/tools/security/keybase/gui.nix                       | 3 ++-
 207 files changed, 408 insertions(+), 352 deletions(-)

diff --git a/pkgs/applications/editors/android-studio-for-platform/common.nix b/pkgs/applications/editors/android-studio-for-platform/common.nix
index 35e388bd2ba6..57b65e7480fb 100644
--- a/pkgs/applications/editors/android-studio-for-platform/common.nix
+++ b/pkgs/applications/editors/android-studio-for-platform/common.nix
@@ -29,7 +29,7 @@
   libxext,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   makeFontsConf,
   makeWrapper,
@@ -109,7 +109,7 @@ let
             freetype
             libxext
             libxi
-            libXrender
+            libxrender
             libXtst
             libx11
 
diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 8e5cb188895a..cbd8bc6db9ec 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -51,7 +51,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   makeWrapper,
   ncurses5,
@@ -143,7 +143,7 @@ let
             freetype
             libxext
             libxi
-            libXrender
+            libxrender
             libXtst
             libsecret
 
diff --git a/pkgs/applications/editors/eclipse/build-eclipse.nix b/pkgs/applications/editors/eclipse/build-eclipse.nix
index 756cf7c3437f..7185d196f7c3 100644
--- a/pkgs/applications/editors/eclipse/build-eclipse.nix
+++ b/pkgs/applications/editors/eclipse/build-eclipse.nix
@@ -5,7 +5,7 @@
   freetype,
   fontconfig,
   libx11,
-  libXrender,
+  libxrender,
   zlib,
   jdk,
   glib,
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     gtk
     jdk
     libx11
-    libXrender
+    libxrender
     libXtst
     libsecret
     zlib
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
         freetype
         fontconfig
         libx11
-        libXrender
+        libxrender
         zlib
       ]
     } $libCairo
diff --git a/pkgs/applications/editors/eclipse/default.nix b/pkgs/applications/editors/eclipse/default.nix
index 42a6f6dba275..957391ff429d 100644
--- a/pkgs/applications/editors/eclipse/default.nix
+++ b/pkgs/applications/editors/eclipse/default.nix
@@ -7,7 +7,7 @@
   freetype,
   fontconfig,
   libx11,
-  libXrender,
+  libxrender,
   zlib,
   glib,
   gtk3,
@@ -57,7 +57,7 @@ let
       freetype
       fontconfig
       libx11
-      libXrender
+      libxrender
       zlib
       jdk
       glib
diff --git a/pkgs/applications/emulators/wine/base.nix b/pkgs/applications/emulators/wine/base.nix
index c07bfc50c873..416a43acdd1c 100644
--- a/pkgs/applications/emulators/wine/base.nix
+++ b/pkgs/applications/emulators/wine/base.nix
@@ -172,7 +172,7 @@ stdenv.mkDerivation (
             libxfixes
             libxi
             libxrandr
-            xorg.libXrender
+            libxrender
             xorg.libXxf86vm
           ]
         )
diff --git a/pkgs/applications/graphics/unigine-superposition/default.nix b/pkgs/applications/graphics/unigine-superposition/default.nix
index 76edc387be10..098efe2b81d4 100644
--- a/pkgs/applications/graphics/unigine-superposition/default.nix
+++ b/pkgs/applications/graphics/unigine-superposition/default.nix
@@ -17,7 +17,7 @@
   mailspring,
   libx11,
   libice,
-  libXrender,
+  libxrender,
   autoPatchelfHook,
   makeWrapper,
   mkDerivation,
@@ -63,7 +63,7 @@ let
       mailspring
       libx11
       libice
-      libXrender
+      libxrender
     ];
 
     installPhase = ''
@@ -120,7 +120,7 @@ buildFHSEnv {
     mailspring
     libx11
     libice
-    libXrender
+    libxrender
     openal
   ];
   runScript = "superposition";
diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
index 8db40a13fc58..60346e866569 100644
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ b/pkgs/applications/misc/googleearth-pro/default.nix
@@ -11,7 +11,7 @@
 
   libxcomposite,
   libxi,
-  libXrender,
+  libxrender,
   libx11,
 
   libxcb,
@@ -67,7 +67,7 @@ mkDerivation rec {
     libx11
     libxcomposite
     libxi
-    libXrender
+    libxrender
     libproxy
     libxcb
     libxml2_13
diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 1ed8f47ab5ac..f382bb872573 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -63,7 +63,7 @@ buildFHSEnv {
       libxdamage
       libxext
       libxfixes
-      xorg.libXrender
+      libxrender
       libxmu
       xorg.libXxf86vm
       libGL
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index e3cd25404ff3..5be72222c3d0 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -41,7 +41,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libxcb,
   libxshmfence,
@@ -164,7 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxfixes
       libxi
       libxrandr
-      libXrender
+      libxrender
       libXtst
       nspr
       libxcb
diff --git a/pkgs/applications/networking/instant-messengers/franz/generic.nix b/pkgs/applications/networking/instant-messengers/franz/generic.nix
index e82448797a62..5452fdddf8cc 100644
--- a/pkgs/applications/networking/instant-messengers/franz/generic.nix
+++ b/pkgs/applications/networking/instant-messengers/franz/generic.nix
@@ -6,6 +6,7 @@
   autoPatchelfHook,
   dpkg,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -83,7 +84,7 @@ stdenv.mkDerivation (
       libxcomposite
       libxext
       libxfixes
-      xorg.libXrender
+      libxrender
       libx11
       xorg.libXtst
       xorg.libXScrnSaver
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index be38fc6743cb..8497b26040f8 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -18,7 +18,7 @@
   libxcomposite,
   libxdamage,
   libxext,
-  libXrender,
+  libxrender,
   libxrandr,
   libxi,
   glib,
@@ -85,7 +85,7 @@ stdenv.mkDerivation {
     libxcomposite
     libxdamage
     libxext
-    libXrender
+    libxrender
     libxrandr
     libxi
     glib
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index b4e1bca01e6d..26d3c41c4870 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -66,6 +66,7 @@
   which,
   woff2,
   xorg,
+  libxrender,
   libxmu,
   libxinerama,
   libxfixes,
@@ -228,7 +229,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxinerama
     libxmu
-    xorg.libXrender
+    libxrender
     xorg.libXtst
     libxcb
     xdpyinfo
diff --git a/pkgs/applications/office/softmaker/generic.nix b/pkgs/applications/office/softmaker/generic.nix
index cbcfabac5411..fbde47cb85c3 100644
--- a/pkgs/applications/office/softmaker/generic.nix
+++ b/pkgs/applications/office/softmaker/generic.nix
@@ -15,7 +15,7 @@
   libxext,
   libxmu,
   libxrandr,
-  libXrender,
+  libxrender,
 
   # For fixing up execution of /bin/ls, which is necessary for
   # product unlocking.
@@ -64,7 +64,7 @@ stdenv.mkDerivation {
     libxext
     libxmu
     libxrandr
-    libXrender
+    libxrender
     (lib.getLib stdenv.cc.cc)
   ];
 
diff --git a/pkgs/applications/science/electronics/eagle/eagle.nix b/pkgs/applications/science/electronics/eagle/eagle.nix
index c9e89188dd23..9a92e3122136 100644
--- a/pkgs/applications/science/electronics/eagle/eagle.nix
+++ b/pkgs/applications/science/electronics/eagle/eagle.nix
@@ -4,7 +4,7 @@
   mkDerivation,
   fetchurl,
   makeDesktopItem,
-  libXrender,
+  libxrender,
   libxrandr,
   libxcursor,
   libx11,
@@ -27,7 +27,7 @@
 
 let
   libPath = lib.makeLibraryPath [
-    libXrender
+    libxrender
     libxrandr
     libxcursor
     libx11
@@ -70,7 +70,7 @@ mkDerivation rec {
   };
 
   buildInputs = [
-    libXrender
+    libxrender
     libxrandr
     libxcursor
     libx11
diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
index 01946f0ad099..2139673cfd47 100644
--- a/pkgs/applications/science/math/wolfram-engine/default.nix
+++ b/pkgs/applications/science/math/wolfram-engine/default.nix
@@ -17,6 +17,7 @@
   unixODBC,
   xkeyboard_config,
   xorg,
+  libxrender,
   libxrandr,
   libxmu,
   libxi,
@@ -78,7 +79,7 @@ stdenv.mkDerivation rec {
     xorg.libXtst
     libxi
     libxmu
-    xorg.libXrender
+    libxrender
     libxcb
     libxcursor
     libxfixes
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
index c25fc3841d80..78b35e4f00c7 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
@@ -7,7 +7,7 @@
   libx11,
   libXt,
   libxft,
-  libXrender,
+  libxrender,
   libxext,
   ncurses,
   fontconfig,
@@ -72,7 +72,7 @@ stdenv.mkDerivation {
     ncurses # required to build the terminfo file
     fontconfig
     freetype
-    libXrender
+    libxrender
     libptytty
   ]
   ++ lib.optionals perlSupport [
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index 36970335d96e..10d920530599 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -12,7 +12,7 @@
   libxext,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libinput,
   libxcb,
@@ -54,7 +54,7 @@ let
       libxext
       libxi
       libxrandr
-      libXrender
+      libxrender
       libXtst
       libinput
       libxcb
diff --git a/pkgs/applications/video/streamlink-twitch-gui/bin.nix b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
index f8a9ea35683e..4e31db14515c 100644
--- a/pkgs/applications/video/streamlink-twitch-gui/bin.nix
+++ b/pkgs/applications/video/streamlink-twitch-gui/bin.nix
@@ -25,6 +25,7 @@
   nss,
   nspr,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -90,7 +91,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXScrnSaver
     xorg.libXtst
     makeWrapper
diff --git a/pkgs/applications/video/vdr/xineliboutput/default.nix b/pkgs/applications/video/vdr/xineliboutput/default.nix
index 7f01ec1d1cb2..65ee991e2b2f 100644
--- a/pkgs/applications/video/vdr/xineliboutput/default.nix
+++ b/pkgs/applications/video/vdr/xineliboutput/default.nix
@@ -12,7 +12,7 @@
   libGLU,
   libx11,
   libxext,
-  libXrender,
+  libxrender,
   libxrandr,
   ffmpeg,
   avahi,
@@ -73,7 +73,7 @@ let
       libvdpau
       libxext
       libxrandr
-      libXrender
+      libxrender
       libx11
       vdr
       xine-lib
diff --git a/pkgs/applications/window-managers/evilwm/default.nix b/pkgs/applications/window-managers/evilwm/default.nix
index af755318ab89..0830c3ca4986 100644
--- a/pkgs/applications/window-managers/evilwm/default.nix
+++ b/pkgs/applications/window-managers/evilwm/default.nix
@@ -5,7 +5,7 @@
   libx11,
   libxext,
   libxrandr,
-  libXrender,
+  libxrender,
   xorgproto,
   patches ? [ ],
 }:
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libxrandr
-    libXrender
+    libxrender
     xorgproto
   ];
 
diff --git a/pkgs/applications/window-managers/jwm/default.nix b/pkgs/applications/window-managers/jwm/default.nix
index e255a9ac6b21..e1c9c32e4e30 100644
--- a/pkgs/applications/window-managers/jwm/default.nix
+++ b/pkgs/applications/window-managers/jwm/default.nix
@@ -22,7 +22,7 @@
   pango,
   pkg-config,
   which,
-  xorg,
+  libxrender,
   xorgproto,
   gitUpdater,
 }:
@@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
     libpng
     librsvg
     pango
-    xorg.libXrender
+    libxrender
     xorgproto
   ];
 
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 69a0c565dae1..98a161403fea 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -162,7 +162,7 @@ rec {
         libxinerama
         libxdamage
         libxcursor
-        xorg.libXrender
+        libxrender
         xorg.libXScrnSaver
         xorg.libXxf86vm
         libxi
diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index e329a3c4422b..38cc4c5cdf4d 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -94,6 +94,7 @@ in
   onnxruntime,
   pango,
   xorg,
+  libxrender,
   libxi,
   libxft,
   libxext,
@@ -572,7 +573,7 @@ buildStdenv.mkDerivation {
       libxext
       libxft
       libxi
-      xorg.libXrender
+      libxrender
       xorg.libXt
       xorg.libXtst
       pixman
diff --git a/pkgs/by-name/_4/_4d-minesweeper/package.nix b/pkgs/by-name/_4/_4d-minesweeper/package.nix
index 86764f27de21..27b16a398887 100644
--- a/pkgs/by-name/_4/_4d-minesweeper/package.nix
+++ b/pkgs/by-name/_4/_4d-minesweeper/package.nix
@@ -16,7 +16,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libglvnd,
   libpulseaudio,
   zlib,
@@ -50,7 +50,7 @@ stdenv.mkDerivation {
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libglvnd
     libpulseaudio
     zlib
diff --git a/pkgs/by-name/a-/a-keys-path/package.nix b/pkgs/by-name/a-/a-keys-path/package.nix
index d64b9787f940..f8110e3b1cb8 100644
--- a/pkgs/by-name/a-/a-keys-path/package.nix
+++ b/pkgs/by-name/a-/a-keys-path/package.nix
@@ -16,7 +16,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libglvnd,
   writableTmpDirAsHomeHook,
 }:
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libglvnd
   ];
 
diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index 64213f4cd66b..e41e4e577cd6 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   alsa-lib,
   xorg,
+  libxrender,
   libxrandr,
   libxinerama,
   libxext,
@@ -111,7 +112,7 @@ stdenv.mkDerivation {
     libxext
     libxinerama
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXtst
     libxdmcp
     libGLU
diff --git a/pkgs/by-name/al/alock/package.nix b/pkgs/by-name/al/alock/package.nix
index 84a5864e52d0..4311f32c65de 100644
--- a/pkgs/by-name/al/alock/package.nix
+++ b/pkgs/by-name/al/alock/package.nix
@@ -8,7 +8,7 @@
   libx11,
   pam,
   libgcrypt,
-  libXrender,
+  libxrender,
   imlib2,
 }:
 
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     libx11
     pam
     libgcrypt
-    libXrender
+    libxrender
     imlib2
   ];
 
diff --git a/pkgs/by-name/al/alttab/package.nix b/pkgs/by-name/al/alttab/package.nix
index c8de13369764..776fc2cc203a 100644
--- a/pkgs/by-name/al/alttab/package.nix
+++ b/pkgs/by-name/al/alttab/package.nix
@@ -12,7 +12,7 @@
   uthash,
   which,
   xnee,
-  xorg,
+  libxrender,
   libxrandr,
   libxpm,
   libxmu,
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     libxmu
     libxpm
     libxrandr
-    xorg.libXrender
+    libxrender
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index ed50adbe3500..3cea80fb384f 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -18,6 +18,7 @@
   libGL,
   pango,
   xorg,
+  libxrender,
   libxrandr,
   libxmu,
   libxi,
@@ -87,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXt
     libice
     libsm
-    xorg.libXrender
+    libxrender
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ap/appgate-sdp/package.nix b/pkgs/by-name/ap/appgate-sdp/package.nix
index 545cfadb2caa..1aaaf3b6142a 100644
--- a/pkgs/by-name/ap/appgate-sdp/package.nix
+++ b/pkgs/by-name/ap/appgate-sdp/package.nix
@@ -37,6 +37,7 @@
   systemd,
   xdg-utils,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -88,7 +89,7 @@ let
     libxfixes
     libxi
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXtst
     libxkbfile
     libxshmfence
diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index d99e64d436ec..1fa0122750f6 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -7,7 +7,7 @@
   libXxf86vm,
   libxrandr,
   libxinerama,
-  libXrender,
+  libxrender,
   libxext,
   libtiff,
   libjpeg,
@@ -141,7 +141,7 @@ stdenv.mkDerivation rec {
     libxrandr
     libxinerama
     libxext
-    libXrender
+    libxrender
     libXScrnSaver
     libxdmcp
     libxau
diff --git a/pkgs/by-name/av/avocode/package.nix b/pkgs/by-name/av/avocode/package.nix
index 2204d928caa6..ab3981675a33 100644
--- a/pkgs/by-name/av/avocode/package.nix
+++ b/pkgs/by-name/av/avocode/package.nix
@@ -22,6 +22,7 @@
   udev,
   adwaita-icon-theme,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -81,7 +82,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libxext
     libxfixes
-    xorg.libXrender
+    libxrender
     xorg.libXtst
     xorg.libXScrnSaver
     libuuid
diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index f7b772a5b4b3..54c25468cd9c 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -31,7 +31,7 @@
   libx11,
   libxext,
   libxi,
-  libXrender,
+  libxrender,
   libXxf86vm,
   libdecor,
   libepoxy,
@@ -280,7 +280,7 @@ stdenv'.mkDerivation (finalAttrs: {
         libx11
         libxext
         libxi
-        libXrender
+        libxrender
         libXxf86vm
         openal
         openxr-loader
diff --git a/pkgs/by-name/bl/bloodhound/package.nix b/pkgs/by-name/bl/bloodhound/package.nix
index 51869b6a68b4..bbf490ad0254 100644
--- a/pkgs/by-name/bl/bloodhound/package.nix
+++ b/pkgs/by-name/bl/bloodhound/package.nix
@@ -34,6 +34,7 @@
   unzip,
   xdg-utils,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -91,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
     libxi
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXtst
     libxkbfile
     libxshmfence
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index 02913f7f56b5..accd23cadd44 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -41,7 +41,7 @@ let
             libxinerama
             libxmu
             libxrandr
-            xorg.libXrender
+            libxrender
             xorg.libXv
             xorg.libXxf86vm
           ];
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 607871558764..265a5d4e9860 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -30,7 +30,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libdrm,
   libkrb5,
@@ -121,7 +121,7 @@ let
     libxfixes
     libxi
     libxrandr
-    libXrender
+    libxrender
     libxshmfence
     libXtst
     libuuid
diff --git a/pkgs/by-name/ca/cairo/package.nix b/pkgs/by-name/ca/cairo/package.nix
index 66319571eb38..163a15c9bfca 100644
--- a/pkgs/by-name/ca/cairo/package.nix
+++ b/pkgs/by-name/ca/cairo/package.nix
@@ -16,7 +16,7 @@
   zlib,
   x11Support ? !stdenv.hostPlatform.isDarwin || true,
   libxext,
-  libXrender,
+  libxrender,
   gobjectSupport ? true,
   glib,
   xcbSupport ? x11Support,
@@ -73,7 +73,7 @@ stdenv.mkDerivation (
     ]
     ++ optionals x11Support [
       libxext
-      libXrender
+      libxrender
     ]
     ++ optionals xcbSupport [ libxcb ]
     ++ optional gobjectSupport glib; # TODO: maybe liblzo but what would it be for here?
diff --git a/pkgs/by-name/ce/cemu/package.nix b/pkgs/by-name/ce/cemu/package.nix
index 52b100884300..912859780604 100644
--- a/pkgs/by-name/ce/cemu/package.nix
+++ b/pkgs/by-name/ce/cemu/package.nix
@@ -15,7 +15,7 @@
   gtk3,
   hidapi,
   imgui,
-  libXrender,
+  libxrender,
   libpng,
   libusb1,
   libzip,
@@ -99,7 +99,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libusb1
     libzip
-    libXrender
+    libxrender
     pugixml
     rapidjson
     vulkan-headers
diff --git a/pkgs/by-name/ci/cinnamon-session/package.nix b/pkgs/by-name/ci/cinnamon-session/package.nix
index 0a2e4d334da0..8445ba1cb392 100644
--- a/pkgs/by-name/ci/cinnamon-session/package.nix
+++ b/pkgs/by-name/ci/cinnamon-session/package.nix
@@ -18,6 +18,7 @@
   wrapGAppsHook3,
   xapp,
   xorg,
+  libxrender,
   libxext,
   libxcomposite,
   libxau,
@@ -63,7 +64,7 @@ stdenv.mkDerivation rec {
     systemd
 
     xorg.libXtst
-    xorg.libXrender
+    libxrender
     xtrans
 
     # other (not meson.build)
diff --git a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
index f5b6831c55a9..4fc73208d045 100644
--- a/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
+++ b/pkgs/by-name/ci/ciscoPacketTracer8/package.nix
@@ -21,6 +21,7 @@
   nss,
   wayland,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -99,7 +100,7 @@ let
       libxfixes
       libxi
       libxrandr
-      xorg.libXrender
+      libxrender
       xorg.libXtst
       libxcb
       xorg.xcbutilimage
diff --git a/pkgs/by-name/cl/clanlib/package.nix b/pkgs/by-name/cl/clanlib/package.nix
index ff35737c75f7..b9a6450a7c5c 100644
--- a/pkgs/by-name/cl/clanlib/package.nix
+++ b/pkgs/by-name/cl/clanlib/package.nix
@@ -10,7 +10,7 @@
   freetype,
   fontconfig,
   alsa-lib,
-  libXrender,
+  libxrender,
   libxinerama,
   nix-update-script,
 }:
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     fontconfig
     alsa-lib
-    libXrender
+    libxrender
     libxinerama
   ];
 
diff --git a/pkgs/by-name/co/codeql/package.nix b/pkgs/by-name/co/codeql/package.nix
index 013fca385287..463351134278 100644
--- a/pkgs/by-name/co/codeql/package.nix
+++ b/pkgs/by-name/co/codeql/package.nix
@@ -4,6 +4,7 @@
   fetchzip,
   zlib,
   xorg,
+  libxrender,
   libxi,
   libxext,
   libx11,
@@ -31,7 +32,7 @@ stdenv.mkDerivation rec {
     libxext
     libxi
     xorg.libXtst
-    xorg.libXrender
+    libxrender
     freetype
     jdk17
     (lib.getLib stdenv.cc.cc)
diff --git a/pkgs/by-name/co/conda/package.nix b/pkgs/by-name/co/conda/package.nix
index ca67cf1a4fba..6bdeec27e4de 100644
--- a/pkgs/by-name/co/conda/package.nix
+++ b/pkgs/by-name/co/conda/package.nix
@@ -8,7 +8,7 @@
   libselinux,
   libarchive,
   libGL,
-  xorg,
+  libxrender,
   libxi,
   libxau,
   libx11,
@@ -25,7 +25,7 @@
     libx11
     libxau
     libxi
-    xorg.libXrender
+    libxrender
     libselinux
     libGL
     zlib
diff --git a/pkgs/by-name/co/cov-build/package.nix b/pkgs/by-name/co/cov-build/package.nix
index 5b0738968175..25fc23095665 100644
--- a/pkgs/by-name/co/cov-build/package.nix
+++ b/pkgs/by-name/co/cov-build/package.nix
@@ -9,6 +9,7 @@
   libxcrypt-legacy,
   lttng-ust_2_12,
   xorg,
+  libxrender,
   libxext,
   zlib,
 }:
@@ -38,7 +39,7 @@ stdenv.mkDerivation rec {
     libxcrypt-legacy
     lttng-ust_2_12
     libxext
-    xorg.libXrender
+    libxrender
     xorg.libXtst
     zlib
   ];
diff --git a/pkgs/by-name/da/davinci-resolve/package.nix b/pkgs/by-name/da/davinci-resolve/package.nix
index ba7795ec500c..8d41b67ad0b6 100644
--- a/pkgs/by-name/da/davinci-resolve/package.nix
+++ b/pkgs/by-name/da/davinci-resolve/package.nix
@@ -10,6 +10,7 @@
   dbus,
   libGLU,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxinerama,
@@ -244,7 +245,7 @@ buildFHSEnv {
       libxi
       libxinerama
       libxrandr
-      xorg.libXrender
+      libxrender
       xorg.libXt
       xorg.libXtst
       xorg.libXxf86vm
diff --git a/pkgs/by-name/di/directfb/package.nix b/pkgs/by-name/di/directfb/package.nix
index 1aae0785449f..5fc7e7458b68 100644
--- a/pkgs/by-name/di/directfb/package.nix
+++ b/pkgs/by-name/di/directfb/package.nix
@@ -13,7 +13,7 @@
   libpng,
   giflib,
   enableX11 ? true,
-  xorg,
+  libxrender,
   libxext,
   libx11,
   xorgproto,
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec {
     xorgproto
     libx11
     libxext
-    xorg.libXrender
+    libxrender
   ];
 
   env = {
diff --git a/pkgs/by-name/di/distrho-ports/package.nix b/pkgs/by-name/di/distrho-ports/package.nix
index afb07bf88757..8b7123b29815 100644
--- a/pkgs/by-name/di/distrho-ports/package.nix
+++ b/pkgs/by-name/di/distrho-ports/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXrender,
+  libxrender,
   meson,
   ninja,
   pkg-config,
@@ -53,7 +53,7 @@ stdenv.mkDerivation {
     libx11
     libxcursor
     libxext
-    libXrender
+    libxrender
   ];
 
   env.NIX_CFLAGS_COMPILE = toString [ "-fpermissive" ];
diff --git a/pkgs/by-name/ec/eclipse-mat/package.nix b/pkgs/by-name/ec/eclipse-mat/package.nix
index dbfa0c78f8b3..d698bf870a5d 100644
--- a/pkgs/by-name/ec/eclipse-mat/package.nix
+++ b/pkgs/by-name/ec/eclipse-mat/package.nix
@@ -8,7 +8,7 @@
   jdk17,
   lib,
   libx11,
-  libXrender,
+  libxrender,
   libXtst,
   makeDesktopItem,
   makeWrapper,
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
         freetype
         fontconfig
         libx11
-        libXrender
+        libxrender
         zlib
       ]
     } $libCairo
@@ -104,7 +104,7 @@ stdenv.mkDerivation rec {
     gtk3
     jdk
     libx11
-    libXrender
+    libxrender
     libXtst
     zlib
     shared-mime-info
diff --git a/pkgs/by-name/el/electricsheep/package.nix b/pkgs/by-name/el/electricsheep/package.nix
index 7fb02d70d2bf..41ec4b9f9227 100644
--- a/pkgs/by-name/el/electricsheep/package.nix
+++ b/pkgs/by-name/el/electricsheep/package.nix
@@ -8,7 +8,7 @@
   lua5_1,
   curl,
   libpng,
-  xorg,
+  libxrender,
   pkg-config,
   flam3,
   libgtop,
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
     lua5_1
     curl
     libpng
-    xorg.libXrender
+    libxrender
     flam3
     libgtop
     boost
diff --git a/pkgs/by-name/el/electron-fiddle/package.nix b/pkgs/by-name/el/electron-fiddle/package.nix
index c024eb6acf60..5f93984d8de0 100644
--- a/pkgs/by-name/el/electron-fiddle/package.nix
+++ b/pkgs/by-name/el/electron-fiddle/package.nix
@@ -146,7 +146,7 @@ buildFHSEnv {
       # for running Electron before 11.0.0 inside
       libxcursor
       libxi
-      xorg.libXrender
+      libxrender
       xorg.libXtst
 
       # for running Electron before 10.0.0 inside
diff --git a/pkgs/by-name/en/enpass/package.nix b/pkgs/by-name/en/enpass/package.nix
index 6e51f21f8e8c..a5d01e618639 100644
--- a/pkgs/by-name/en/enpass/package.nix
+++ b/pkgs/by-name/en/enpass/package.nix
@@ -3,6 +3,7 @@
   fetchurl,
   dpkg,
   xorg,
+  libxrender,
   libxi,
   libx11,
   libsm,
@@ -59,7 +60,7 @@ let
     libxi
     libsm
     libice
-    xorg.libXrender
+    libxrender
     xorg.libXScrnSaver
     libxcb
     libcap
diff --git a/pkgs/by-name/en/envision/package.nix b/pkgs/by-name/en/envision/package.nix
index 1ee4fb21edf4..830615a493de 100644
--- a/pkgs/by-name/en/envision/package.nix
+++ b/pkgs/by-name/en/envision/package.nix
@@ -38,7 +38,7 @@ buildFHSEnv {
           libx11
           libxcb
           libxrandr
-          xorg.libXrender
+          libxrender
           xorgproto
           SDL2
           wayland
diff --git a/pkgs/by-name/ev/everspace/package.nix b/pkgs/by-name/ev/everspace/package.nix
index eedcf39b3e0b..3b80058a417c 100644
--- a/pkgs/by-name/ev/everspace/package.nix
+++ b/pkgs/by-name/ev/everspace/package.nix
@@ -18,6 +18,7 @@
 
   # Unreal Engine 4 Dependencies
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -67,7 +68,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXxf86vm
     libxcb
   ];
diff --git a/pkgs/by-name/ex/exodus/package.nix b/pkgs/by-name/ex/exodus/package.nix
index 0835534fb0e9..c8b835eb1cc2 100644
--- a/pkgs/by-name/ex/exodus/package.nix
+++ b/pkgs/by-name/ex/exodus/package.nix
@@ -13,6 +13,7 @@
   cairo,
   gdk-pixbuf,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -80,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
         libxext
         libxfixes
         libxi
-        xorg.libXrender
+        libxrender
         libxshmfence
         xorg.libXtst
         xorg_sys_opengl
diff --git a/pkgs/by-name/fa/fastcompmgr/package.nix b/pkgs/by-name/fa/fastcompmgr/package.nix
index c517692ad599..46a881d0e5e4 100644
--- a/pkgs/by-name/fa/fastcompmgr/package.nix
+++ b/pkgs/by-name/fa/fastcompmgr/package.nix
@@ -1,7 +1,7 @@
 {
   stdenv,
   fetchFromGitHub,
-  xorg,
+  libxrender,
   libxfixes,
   libxdamage,
   libxcomposite,
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxdamage
     libxfixes
-    xorg.libXrender
+    libxrender
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index 41a8ef6b37ca..c6424dc79775 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -29,7 +29,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libappindicator-gtk3,
   libcxx,
@@ -104,7 +104,7 @@ let
     libxfixes
     libxi
     libxrandr
-    libXrender
+    libxrender
     libXtst
     libappindicator-gtk3
     libcxx
diff --git a/pkgs/by-name/fe/fex/package.nix b/pkgs/by-name/fe/fex/package.nix
index 137a62fab560..76350fe8e5a4 100644
--- a/pkgs/by-name/fe/fex/package.nix
+++ b/pkgs/by-name/fe/fex/package.nix
@@ -23,7 +23,7 @@
   libdrm,
   libGL,
   wayland,
-  xorg,
+  libxrender,
   libxrandr,
   libx11,
   xorgproto,
@@ -42,7 +42,7 @@ let
     libx11
     libxcb
     libxrandr
-    xorg.libXrender
+    libxrender
     xorgproto
   ];
 
diff --git a/pkgs/by-name/fi/find-cursor/package.nix b/pkgs/by-name/fi/find-cursor/package.nix
index 91e419b9f3ae..baa2621ea242 100644
--- a/pkgs/by-name/fi/find-cursor/package.nix
+++ b/pkgs/by-name/fi/find-cursor/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libx11,
   libxdamage,
-  libXrender,
+  libxrender,
   libxcomposite,
   libxext,
   installShellFiles,
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxdamage
-    libXrender
+    libxrender
     libxcomposite
     libxext
   ];
diff --git a/pkgs/by-name/fl/fluxbox/package.nix b/pkgs/by-name/fl/fluxbox/package.nix
index 0f7b7e705d38..38d2f45540d3 100644
--- a/pkgs/by-name/fl/fluxbox/package.nix
+++ b/pkgs/by-name/fl/fluxbox/package.nix
@@ -9,7 +9,7 @@
   libxft,
   libxpm,
   libxrandr,
-  libXrender,
+  libxrender,
   xorgproto,
   libxinerama,
   imlib2,
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     libxft
     libxpm
     libxrandr
-    libXrender
+    libxrender
     xorgproto
     libxinerama
     imlib2
diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 466a226e578d..e1a96413a5c5 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -27,7 +27,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libXv,
   libxkbcommon,
@@ -125,7 +125,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libXtst
     libXv
     libjpeg_turbo
diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 698d68eb3868..7251709c7fa9 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -9,6 +9,7 @@
   ninja,
   cmake,
   xorg,
+  libxrender,
   libxmu,
   libxi,
   libxext,
@@ -157,7 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxext
       libxi
       libxmu
-      xorg.libXrender
+      libxrender
       xorg.libXres
       xorg.libXtst
       xorg.libXxf86vm
diff --git a/pkgs/by-name/ge/genymotion/package.nix b/pkgs/by-name/ge/genymotion/package.nix
index 53247915b792..97b751b4e336 100644
--- a/pkgs/by-name/ge/genymotion/package.nix
+++ b/pkgs/by-name/ge/genymotion/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxkbcommon,
   xdg-utils,
-  libXrender,
+  libxrender,
   fontconfig,
   freetype,
   systemd,
@@ -36,7 +36,7 @@ let
     libxi
     libxext
     libGL
-    libXrender
+    libxrender
     fontconfig
     freetype
     systemd
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index c986ca568e08..c07629f72762 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -35,7 +35,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libdrm,
   libgbm,
@@ -135,7 +135,7 @@ let
       fontconfig
       libxcomposite
       libxfixes
-      libXrender
+      libxrender
       gtk3
       libgnome-keyring
       openssl
diff --git a/pkgs/by-name/gl/glamoroustoolkit/package.nix b/pkgs/by-name/gl/glamoroustoolkit/package.nix
index 9352949c04ea..0e3e6ae66d79 100644
--- a/pkgs/by-name/gl/glamoroustoolkit/package.nix
+++ b/pkgs/by-name/gl/glamoroustoolkit/package.nix
@@ -16,7 +16,7 @@
   libxext,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libxkbcommon,
   libgit2,
   libglvnd,
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
         libxext
         libxi
         libxrandr
-        libXrender
+        libxrender
         libxkbcommon
         libglvnd
         libuuid
diff --git a/pkgs/by-name/gl/glava/package.nix b/pkgs/by-name/gl/glava/package.nix
index bc9d920ba2ce..7f026b1345d4 100644
--- a/pkgs/by-name/gl/glava/package.nix
+++ b/pkgs/by-name/gl/glava/package.nix
@@ -8,7 +8,7 @@
   libxext,
   python3,
   libxrandr,
-  libXrender,
+  libxrender,
   libpulseaudio,
   libxcomposite,
   enableGlfw ? false,
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libxrandr
-    libXrender
+    libxrender
     libpulseaudio
     libxcomposite
   ]
diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
index a0a2247b7a72..67b2d65a3753 100644
--- a/pkgs/by-name/gm/gmsh/package.nix
+++ b/pkgs/by-name/gm/gmsh/package.nix
@@ -14,7 +14,7 @@
   zlib,
   libGL,
   libGLU,
-  xorg,
+  libxrender,
   libxinerama,
   libxft,
   libxfixes,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libGL
     libGLU
-    xorg.libXrender
+    libxrender
     libxcursor
     libxfixes
     libxext
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 7110da86f3a4..214bacf9c502 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -35,7 +35,7 @@
   libxi,
   libxkbcommon,
   libxrandr,
-  libXrender,
+  libxrender,
   libXScrnSaver,
   libxshmfence,
   libXtst,
@@ -140,7 +140,7 @@ let
     libxi
     libxkbcommon
     libxrandr
-    libXrender
+    libxrender
     libXScrnSaver
     libxshmfence
     libXtst
diff --git a/pkgs/by-name/go/gorilla-bin/package.nix b/pkgs/by-name/go/gorilla-bin/package.nix
index 0f1259a5a54f..f55652a238c4 100644
--- a/pkgs/by-name/go/gorilla-bin/package.nix
+++ b/pkgs/by-name/go/gorilla-bin/package.nix
@@ -8,7 +8,7 @@
   libx11,
   freetype,
   fontconfig,
-  libXrender,
+  libxrender,
   libXScrnSaver,
   libxext,
 }:
@@ -41,7 +41,7 @@ stdenv.mkDerivation rec {
         libx11
         freetype
         fontconfig
-        libXrender
+        libxrender
         libXScrnSaver
         libxext
       ];
diff --git a/pkgs/by-name/ha/hackedbox/package.nix b/pkgs/by-name/ha/hackedbox/package.nix
index 2512a77cb8e9..a53d96c0ff3e 100644
--- a/pkgs/by-name/ha/hackedbox/package.nix
+++ b/pkgs/by-name/ha/hackedbox/package.nix
@@ -12,7 +12,7 @@
   libxinerama,
   libxpm,
   libxrandr,
-  libXrender,
+  libxrender,
   pkg-config,
   xorgproto,
 }:
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxpm
     libxrandr
-    libXrender
+    libxrender
     xorgproto
   ];
 
diff --git a/pkgs/by-name/he/helm/package.nix b/pkgs/by-name/he/helm/package.nix
index bc0ecec0142c..96c3fa7b7457 100644
--- a/pkgs/by-name/he/helm/package.nix
+++ b/pkgs/by-name/he/helm/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   fetchpatch,
-  xorg,
+  libxrender,
   libxrandr,
   libxinerama,
   libxext,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxinerama
-    xorg.libXrender
+    libxrender
     libxrandr
     freetype
     alsa-lib
diff --git a/pkgs/by-name/he/herbstluftwm/package.nix b/pkgs/by-name/he/herbstluftwm/package.nix
index 985741cf4f7e..6419e9e4ddb6 100644
--- a/pkgs/by-name/he/herbstluftwm/package.nix
+++ b/pkgs/by-name/he/herbstluftwm/package.nix
@@ -10,7 +10,7 @@
   libxinerama,
   libxrandr,
   libxft,
-  libXrender,
+  libxrender,
   libxdmcp,
   libxfixes,
   freetype,
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     libxinerama
     libxrandr
     libxft
-    libXrender
+    libxrender
     libxdmcp
     libxfixes
     freetype
diff --git a/pkgs/by-name/he/hey-mail/package.nix b/pkgs/by-name/he/hey-mail/package.nix
index 2a3b5e6086d8..1e5aa30f2f47 100644
--- a/pkgs/by-name/he/hey-mail/package.nix
+++ b/pkgs/by-name/he/hey-mail/package.nix
@@ -31,6 +31,7 @@
   pango,
   cairo,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -79,7 +80,7 @@ let
     libxext
     libxfixes
     libxi
-    xorg.libXrender
+    libxrender
     xorg.libXtst
     libxrandr
     ffmpeg
diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index 036e92c1a00e..a0763fa042ae 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -49,10 +49,10 @@ buildFHSEnv {
       xorg.libXt
       libxext
       libx11
-      xorg.libXrender
+      libxrender
       libxcursor
       libxfixes
-      xorg.libXrender
+      libxrender
       libxcomposite
       libxdamage
       xorg.libXtst
diff --git a/pkgs/by-name/ho/hover/package.nix b/pkgs/by-name/ho/hover/package.nix
index e9e418f948e9..4e850f72ee9d 100644
--- a/pkgs/by-name/ho/hover/package.nix
+++ b/pkgs/by-name/ho/hover/package.nix
@@ -8,6 +8,7 @@
   fetchFromGitHub,
   roboto,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxinerama,
@@ -35,7 +36,7 @@ let
     libxi.dev
     libxinerama.dev
     libxrandr.dev
-    xorg.libXrender.dev
+    libxrender.dev
     libxfixes.dev
     xorg.libXxf86vm
     libglvnd.dev
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index 6c15f149d4a4..9ff9915d00b2 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -10,7 +10,7 @@
   libice,
   libxext,
   freetype,
-  libXrender,
+  libxrender,
   fontconfig,
   libxft,
   libxinerama,
@@ -40,7 +40,7 @@ let
     libice
     libxext
     freetype
-    libXrender
+    libxrender
     fontconfig
     libxft
     libxinerama
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index 84872712659e..cbb521d08860 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -19,7 +19,7 @@
   libxcomposite,
   libxext,
   libxfixes,
-  libXrender,
+  libxrender,
   libx11,
   libXtst,
   libXScrnSaver,
@@ -60,7 +60,7 @@ let
     libxext
     libxfixes
     libxcb
-    libXrender
+    libxrender
     libx11
     libXtst
     libXScrnSaver
diff --git a/pkgs/by-name/id/ida-free/package.nix b/pkgs/by-name/id/ida-free/package.nix
index 79d0b01843da..a30955b95dfb 100644
--- a/pkgs/by-name/id/ida-free/package.nix
+++ b/pkgs/by-name/id/ida-free/package.nix
@@ -18,6 +18,7 @@
   openssl,
   stdenv,
   xorg,
+  libxrender,
   libxi,
   libxext,
   libxau,
@@ -68,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: rec {
     libxcb
     libxext
     libxi
-    xorg.libXrender
+    libxrender
     xorg.xcbutilimage
     xorg.xcbutilkeysyms
     xorg.xcbutilrenderutil
diff --git a/pkgs/by-name/ip/ipmiview/package.nix b/pkgs/by-name/ip/ipmiview/package.nix
index 25ec3b86d121..9221c2a033bc 100644
--- a/pkgs/by-name/ip/ipmiview/package.nix
+++ b/pkgs/by-name/ip/ipmiview/package.nix
@@ -12,6 +12,7 @@
   iputils,
   psmisc,
   xorg,
+  libxrender,
   libxi,
   libxext,
   libx11,
@@ -48,7 +49,7 @@ stdenv.mkDerivation rec {
         lib.makeLibraryPath [
           libx11
           libxext
-          xorg.libXrender
+          libxrender
           xorg.libXtst
           libxi
         ]
diff --git a/pkgs/by-name/is/isle-portable/package.nix b/pkgs/by-name/is/isle-portable/package.nix
index c29b151bee36..b337c74dd618 100644
--- a/pkgs/by-name/is/isle-portable/package.nix
+++ b/pkgs/by-name/is/isle-portable/package.nix
@@ -10,7 +10,7 @@
   pkg-config,
 
   # Build Inputs
-  xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxinerama,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxrandr
-    xorg.libXrender
+    libxrender
     libxfixes
     libxi
     libxinerama
diff --git a/pkgs/by-name/ja/jaaa/package.nix b/pkgs/by-name/ja/jaaa/package.nix
index 81332a6fa796..64fa1664c77c 100644
--- a/pkgs/by-name/ja/jaaa/package.nix
+++ b/pkgs/by-name/ja/jaaa/package.nix
@@ -7,7 +7,7 @@
   libclxclient,
   libx11,
   libxft,
-  libXrender,
+  libxrender,
   fftwFloat,
   libjack2,
   zita-alsa-pcmi,
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     libclxclient
     libx11
     libxft
-    libXrender
+    libxrender
     fftwFloat
     libjack2
     zita-alsa-pcmi
diff --git a/pkgs/by-name/jo/jogl/package.nix b/pkgs/by-name/jo/jogl/package.nix
index 6b743766b1aa..9d5f6b653b23 100644
--- a/pkgs/by-name/jo/jogl/package.nix
+++ b/pkgs/by-name/jo/jogl/package.nix
@@ -10,6 +10,7 @@
   xcbuild,
   udev,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxcursor,
@@ -87,7 +88,7 @@ stdenv.mkDerivation {
     libxi
     xorg.libXt
     xorg.libXxf86vm
-    xorg.libXrender
+    libxrender
     libgbm
   ];
 
diff --git a/pkgs/by-name/ki/kingstvis/package.nix b/pkgs/by-name/ki/kingstvis/package.nix
index 6ebbfd199522..327e47d697f8 100644
--- a/pkgs/by-name/ki/kingstvis/package.nix
+++ b/pkgs/by-name/ki/kingstvis/package.nix
@@ -8,7 +8,7 @@
   lib,
   libGL,
   xkeyboard_config,
-  xorg,
+  libxrender,
   libxi,
   libxext,
   libx11,
@@ -42,7 +42,7 @@ buildFHSEnv {
     libx11
     libxext
     libxi
-    xorg.libXrender
+    libxrender
     libxcb
     zlib
   ];
diff --git a/pkgs/by-name/ko/kodelife/package.nix b/pkgs/by-name/ko/kodelife/package.nix
index 8d99c2881391..a64a02ddbe1a 100644
--- a/pkgs/by-name/ko/kodelife/package.nix
+++ b/pkgs/by-name/ko/kodelife/package.nix
@@ -16,7 +16,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libXxf86vm,
   libglvnd,
   zenity,
@@ -33,7 +33,7 @@ let
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libXxf86vm
     libglvnd
   ];
diff --git a/pkgs/by-name/la/lattice-diamond/package.nix b/pkgs/by-name/la/lattice-diamond/package.nix
index eb4dfffb835f..bdd6176526f4 100644
--- a/pkgs/by-name/la/lattice-diamond/package.nix
+++ b/pkgs/by-name/la/lattice-diamond/package.nix
@@ -11,6 +11,7 @@
   freetype,
   fontconfig,
   xorg,
+  libxrender,
   libxext,
   libx11,
   libsm,
@@ -129,7 +130,7 @@ stdenv.mkDerivation {
     fontconfig
     libsm
     libice
-    xorg.libXrender
+    libxrender
     libxext
     libx11
     xorg.libXt
diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
index 58f4de808bb0..e76c90cdba4b 100644
--- a/pkgs/by-name/le/legends-of-equestria/package.nix
+++ b/pkgs/by-name/le/legends-of-equestria/package.nix
@@ -28,6 +28,7 @@
   libasyncns,
   pango,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxinerama,
@@ -82,7 +83,7 @@ let
     libxdmcp
     libxext
     libxcursor
-    xorg.libXrender
+    libxrender
     libxfixes
     libxinerama
     libxi
diff --git a/pkgs/by-name/li/libgdiplus/package.nix b/pkgs/by-name/li/libgdiplus/package.nix
index f8b64f9af93a..48f55c136e3c 100644
--- a/pkgs/by-name/li/libgdiplus/package.nix
+++ b/pkgs/by-name/li/libgdiplus/package.nix
@@ -10,7 +10,7 @@
   giflib,
   libjpeg,
   libpng,
-  libXrender,
+  libxrender,
   libexif,
   autoreconfHook,
 }:
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     giflib
     libjpeg
     libpng
-    libXrender
+    libxrender
     libexif
   ];
 
diff --git a/pkgs/by-name/li/liquidwar/package.nix b/pkgs/by-name/li/liquidwar/package.nix
index 4f188322aba6..fed4eee08169 100644
--- a/pkgs/by-name/li/liquidwar/package.nix
+++ b/pkgs/by-name/li/liquidwar/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   xorgproto,
   libx11,
-  libXrender,
+  libxrender,
   gmp,
   libjpeg,
   libpng,
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     libogg
     libvorbis
     csound
-    libXrender
+    libxrender
     libcaca
     cunit
     libtool
diff --git a/pkgs/by-name/lo/lorien/package.nix b/pkgs/by-name/lo/lorien/package.nix
index 4f9b01ce0bfe..f7795d8020d2 100644
--- a/pkgs/by-name/lo/lorien/package.nix
+++ b/pkgs/by-name/lo/lorien/package.nix
@@ -21,7 +21,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   zlib,
   udev, # for libudev
 }:
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     zlib
     udev
   ];
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index ef7ee61f8713..5df7fcf50108 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -27,7 +27,7 @@ let
   xorgDeps =
     pkgs: with pkgs; [
       libx11
-      xorg.libXrender
+      libxrender
       libxrandr
       libxcb
       libxmu
diff --git a/pkgs/by-name/ma/marvin/package.nix b/pkgs/by-name/ma/marvin/package.nix
index 181f1fee8f28..644bec4a82a4 100644
--- a/pkgs/by-name/ma/marvin/package.nix
+++ b/pkgs/by-name/ma/marvin/package.nix
@@ -15,7 +15,7 @@
   libx11,
   libxext,
   libXtst,
-  libXrender,
+  libxrender,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libXtst
-    libXrender
+    libxrender
   ];
 
   unpackPhase = ''
diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index 527ccfd8c466..aea2a41e93c2 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -12,7 +12,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   nix-update-script,
 }:
 
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxext
     libxrandr
-    libXrender
+    libxrender
     libx11
     libxi
     libxfixes
diff --git a/pkgs/by-name/ma/mathematica/generic.nix b/pkgs/by-name/ma/mathematica/generic.nix
index da4662935242..5a6c9252d644 100644
--- a/pkgs/by-name/ma/mathematica/generic.nix
+++ b/pkgs/by-name/ma/mathematica/generic.nix
@@ -46,6 +46,7 @@
   xcbutilkeysyms,
   xkeyboard_config,
   xorg,
+  libxrender,
   libxrandr,
   libxmu,
   libxi,
@@ -141,7 +142,7 @@ stdenv.mkDerivation {
     libxinerama
     libxmu
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXtst
     libxcb
   ]
diff --git a/pkgs/by-name/me/methane/package.nix b/pkgs/by-name/me/methane/package.nix
index a4e5e4213a5a..052d245f6216 100644
--- a/pkgs/by-name/me/methane/package.nix
+++ b/pkgs/by-name/me/methane/package.nix
@@ -15,7 +15,7 @@
   openal,
   quesoglc,
   clanlib,
-  libXrender,
+  libxrender,
   libmikmod,
   alsa-lib,
   nix-update-script,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     openal
     quesoglc
     clanlib
-    libXrender
+    libxrender
     libxinerama
     libmikmod
     alsa-lib
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 58821ef13d4b..fbf8c70b2e8b 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -35,7 +35,7 @@
   libxi,
   libxkbcommon,
   libxrandr,
-  libXrender,
+  libxrender,
   libXScrnSaver,
   libxshmfence,
   libXtst,
@@ -132,7 +132,7 @@ let
     libxi
     libxkbcommon
     libxrandr
-    libXrender
+    libxrender
     libXScrnSaver
     libxshmfence
     libXtst
diff --git a/pkgs/by-name/mo/mongodb-compass/package.nix b/pkgs/by-name/mo/mongodb-compass/package.nix
index c6f114233726..ef989f69b934 100644
--- a/pkgs/by-name/mo/mongodb-compass/package.nix
+++ b/pkgs/by-name/mo/mongodb-compass/package.nix
@@ -9,6 +9,7 @@
   runtimeShell,
   gtk3,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -109,7 +110,7 @@ let
     libxfixes
     libxi
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXtst
     libxkbfile
     libxshmfence
diff --git a/pkgs/by-name/mo/motif/package.nix b/pkgs/by-name/mo/motif/package.nix
index 9e5c08cfb3d3..56d47f549ea3 100644
--- a/pkgs/by-name/mo/motif/package.nix
+++ b/pkgs/by-name/mo/motif/package.nix
@@ -9,7 +9,7 @@
   xbitmaps,
   libxext,
   libxft,
-  libXrender,
+  libxrender,
   libxmu,
   libXt,
   expat,
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     xbitmaps
     libxext
     libxft
-    libXrender
+    libxrender
     libxmu
     libXt
     expat
diff --git a/pkgs/by-name/mu/mullvad-browser/package.nix b/pkgs/by-name/mu/mullvad-browser/package.nix
index fd39b89d7b39..df0e6815cbcb 100644
--- a/pkgs/by-name/mu/mullvad-browser/package.nix
+++ b/pkgs/by-name/mu/mullvad-browser/package.nix
@@ -23,7 +23,7 @@
   libxcb,
   libx11,
   libxext,
-  libXrender,
+  libxrender,
   libXt,
   libXtst,
   libgbm,
@@ -75,7 +75,7 @@ let
       libxcb
       libx11
       libxext
-      libXrender
+      libxrender
       libXt
       libXtst
       libgbm
diff --git a/pkgs/by-name/mu/mullvad-vpn/package.nix b/pkgs/by-name/mu/mullvad-vpn/package.nix
index 3e79d14cafcb..0995f0cf01b4 100644
--- a/pkgs/by-name/mu/mullvad-vpn/package.nix
+++ b/pkgs/by-name/mu/mullvad-vpn/package.nix
@@ -21,6 +21,7 @@
   libGL,
   wayland,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -68,7 +69,7 @@ let
     libxfixes
     libxi
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXtst
     libxcb
     libxshmfence
diff --git a/pkgs/by-name/mu/mutter46/package.nix b/pkgs/by-name/mu/mutter46/package.nix
index 4ffe766d2534..07054a49f23d 100644
--- a/pkgs/by-name/mu/mutter46/package.nix
+++ b/pkgs/by-name/mu/mutter46/package.nix
@@ -27,7 +27,7 @@
   libxkbfile,
   xkeyboard_config,
   libxkbcommon,
-  libXrender,
+  libxrender,
   libxcb,
   libxrandr,
   libxinerama,
@@ -162,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxkbfile
     xkeyboard_config
     libxkbcommon
-    libXrender
+    libxrender
     libxcb
     libxrandr
     libxinerama
diff --git a/pkgs/by-name/ne/neothesia/package.nix b/pkgs/by-name/ne/neothesia/package.nix
index cd5b067c8d9d..31e79e2fbc1a 100644
--- a/pkgs/by-name/ne/neothesia/package.nix
+++ b/pkgs/by-name/ne/neothesia/package.nix
@@ -9,7 +9,7 @@
   makeWrapper,
   libxkbcommon,
   vulkan-loader,
-  xorg,
+  libxrender,
   libxi,
   libxcursor,
   libx11,
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage {
         libx11
         libxcursor
         libxi
-        xorg.libXrender
+        libxrender
       ]
     }"
 
diff --git a/pkgs/by-name/no/nordpass/package.nix b/pkgs/by-name/no/nordpass/package.nix
index dfff1d6ed56f..f3c5132f1e74 100644
--- a/pkgs/by-name/no/nordpass/package.nix
+++ b/pkgs/by-name/no/nordpass/package.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -93,7 +94,7 @@ let
     libxfixes
     libxi
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXScrnSaver
     libxshmfence
     xorg.libXtst
diff --git a/pkgs/by-name/oh/oh-my-git/package.nix b/pkgs/by-name/oh/oh-my-git/package.nix
index fed3de3603dd..26cfeef71534 100644
--- a/pkgs/by-name/oh/oh-my-git/package.nix
+++ b/pkgs/by-name/oh/oh-my-git/package.nix
@@ -18,7 +18,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libglvnd,
   libpulseaudio,
   perl,
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libglvnd
     libpulseaudio
     perl
diff --git a/pkgs/by-name/oi/oilrush/package.nix b/pkgs/by-name/oi/oilrush/package.nix
index c6ee63f1e205..b7ead76c4a7b 100644
--- a/pkgs/by-name/oi/oilrush/package.nix
+++ b/pkgs/by-name/oi/oilrush/package.nix
@@ -7,7 +7,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   fontconfig,
   freetype,
   openal,
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
         stdenv.cc.cc
         libx11
         libxext
-        libXrender
+        libxrender
         fontconfig
         freetype
       ]
@@ -64,7 +64,7 @@ stdenv.mkDerivation {
         stdenv.cc.cc
         libx11
         libxext
-        libXrender
+        libxrender
         fontconfig
         freetype
       ]
@@ -77,7 +77,7 @@ stdenv.mkDerivation {
         stdenv.cc.cc
         libx11
         libxext
-        libXrender
+        libxrender
         fontconfig
         freetype
       ]
diff --git a/pkgs/by-name/ol/olvid/package.nix b/pkgs/by-name/ol/olvid/package.nix
index 49e2c24c0529..fdc118944bb0 100644
--- a/pkgs/by-name/ol/olvid/package.nix
+++ b/pkgs/by-name/ol/olvid/package.nix
@@ -5,7 +5,7 @@
   zlib,
   libxext,
   libx11,
-  libXrender,
+  libxrender,
   libXtst,
   libxi,
   freetype,
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     libxext
     libx11
-    libXrender
+    libxrender
     libXtst
     libxi
     freetype
diff --git a/pkgs/by-name/om/omnissa-horizon-client/package.nix b/pkgs/by-name/om/omnissa-horizon-client/package.nix
index a0bc49d83616..e4fdb7c3d862 100644
--- a/pkgs/by-name/om/omnissa-horizon-client/package.nix
+++ b/pkgs/by-name/om/omnissa-horizon-client/package.nix
@@ -110,7 +110,7 @@ let
           libxinerama
           libxkbfile
           libxrandr
-          xorg.libXrender
+          libxrender
           xorg.libXScrnSaver
           xorg.libXtst
           zlib
diff --git a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
index b695a4af398e..0daf6a14a5ce 100644
--- a/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
+++ b/pkgs/by-name/on/onlyoffice-desktopeditors/package.nix
@@ -36,6 +36,7 @@
   wrapGAppsHook3,
   xkeyboard_config,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -124,7 +125,7 @@ let
       libxfixes
       libxi
       libxrandr
-      xorg.libXrender
+      libxrender
       xorg.libXScrnSaver
       xorg.libXtst
     ];
diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
index 73331667244c..8c564f785672 100644
--- a/pkgs/by-name/op/open-vm-tools/package.nix
+++ b/pkgs/by-name/op/open-vm-tools/package.nix
@@ -20,7 +20,7 @@
   libxext,
   libxinerama,
   libxi,
-  libXrender,
+  libxrender,
   libxrandr,
   libXtst,
   libxcrypt,
@@ -102,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxinerama
     libxi
-    libXrender
+    libxrender
     libxrandr
     libXtst
   ];
diff --git a/pkgs/by-name/ox/oxwm/package.nix b/pkgs/by-name/ox/oxwm/package.nix
index fb5658815275..9f33f1a1b745 100644
--- a/pkgs/by-name/ox/oxwm/package.nix
+++ b/pkgs/by-name/ox/oxwm/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libx11,
   libxft,
-  libXrender,
+  libxrender,
   freetype,
   fontconfig,
   versionCheckHook,
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     libx11
     libxft
-    libXrender
+    libxrender
     freetype
     fontconfig
   ];
diff --git a/pkgs/by-name/pc/pcb/package.nix b/pkgs/by-name/pc/pcb/package.nix
index 4399e2de986a..52b789f3077d 100644
--- a/pkgs/by-name/pc/pcb/package.nix
+++ b/pkgs/by-name/pc/pcb/package.nix
@@ -19,7 +19,7 @@
   tk,
   gnome2,
   gd,
-  xorg,
+  libxrender,
   libxmu,
 }:
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gtk2
     dbus
-    xorg.libXrender
+    libxrender
     freetype
     fontconfig
     libGLU
diff --git a/pkgs/by-name/pe/pencil/package.nix b/pkgs/by-name/pe/pencil/package.nix
index e0da79447431..3eec56825158 100644
--- a/pkgs/by-name/pe/pencil/package.nix
+++ b/pkgs/by-name/pe/pencil/package.nix
@@ -24,6 +24,7 @@
   nss,
   pango,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -66,7 +67,7 @@ let
     libxfixes
     libxi
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXtst
     (lib.getLib stdenv.cc.cc)
     stdenv.cc.cc
diff --git a/pkgs/by-name/pi/piglit/package.nix b/pkgs/by-name/pi/piglit/package.nix
index 9ed60149e094..a761cf3c950a 100644
--- a/pkgs/by-name/pi/piglit/package.nix
+++ b/pkgs/by-name/pi/piglit/package.nix
@@ -21,7 +21,7 @@
   wayland-scanner,
   libxau,
   libx11,
-  libXrender,
+  libxrender,
   libxcb,
   libxkbcommon,
   mesa,
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
     libglvnd
     libxau
     libx11
-    libXrender
+    libxrender
     libxcb
     libxkbcommon
     (python3.withPackages (
diff --git a/pkgs/by-name/pl/planetary_annihilation/package.nix b/pkgs/by-name/pl/planetary_annihilation/package.nix
index b34be9a74ca3..93c098f1140a 100644
--- a/pkgs/by-name/pl/planetary_annihilation/package.nix
+++ b/pkgs/by-name/pl/planetary_annihilation/package.nix
@@ -18,7 +18,7 @@
   gdk-pixbuf,
   curl,
   systemd,
-  xorg,
+  libxrender,
   libxfixes,
   libxext,
   libxdamage,
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
         freetype
         gnome2.GConf
         gdk-pixbuf
-        xorg.libXrender
+        libxrender
       ]
     }:${lib.getLib stdenv.cc.cc}/lib64:${stdenv.cc.libc}/lib64" "$out/host/CoherentUI_Host"
 
diff --git a/pkgs/by-name/pl/plex-desktop/package.nix b/pkgs/by-name/pl/plex-desktop/package.nix
index 190321cc3994..59a60dae4fc7 100644
--- a/pkgs/by-name/pl/plex-desktop/package.nix
+++ b/pkgs/by-name/pl/plex-desktop/package.nix
@@ -21,6 +21,7 @@
   writeShellScript,
   xkeyboard_config,
   xorg,
+  libxrender,
   libxrandr,
   libxinerama,
   libxdamage,
@@ -75,7 +76,7 @@ let
       libxdamage
       libxinerama
       libxrandr
-      xorg.libXrender
+      libxrender
       xorg.libXtst
       libxshmfence
       xorg.xcbutilimage
diff --git a/pkgs/by-name/pl/plex-htpc/package.nix b/pkgs/by-name/pl/plex-htpc/package.nix
index c0dfe74c21c6..f7192e05ab29 100644
--- a/pkgs/by-name/pl/plex-htpc/package.nix
+++ b/pkgs/by-name/pl/plex-htpc/package.nix
@@ -21,6 +21,7 @@
   writeShellScript,
   xkeyboard_config,
   xorg,
+  libxrender,
   libxrandr,
   libxinerama,
   libxdamage,
@@ -75,7 +76,7 @@ let
       libxdamage
       libxinerama
       libxrandr
-      xorg.libXrender
+      libxrender
       xorg.libXtst
       libxshmfence
       xorg.xcbutilimage
diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
index 31d33efc0416..a618605f26a9 100644
--- a/pkgs/by-name/pl/plugdata/package.nix
+++ b/pkgs/by-name/pl/plugdata/package.nix
@@ -13,6 +13,7 @@
   zenity,
   curl,
   xorg,
+  libxrender,
   libxrandr,
   libxinerama,
   libxext,
@@ -71,7 +72,7 @@ stdenv.mkDerivation {
     libxcursor
     libxext
     libxinerama
-    xorg.libXrender
+    libxrender
     libxrandr
     libxdmcp
     xorg.libXtst
diff --git a/pkgs/by-name/pm/pmenu/package.nix b/pkgs/by-name/pm/pmenu/package.nix
index 34cd6610f7db..ae99c1069430 100644
--- a/pkgs/by-name/pm/pmenu/package.nix
+++ b/pkgs/by-name/pm/pmenu/package.nix
@@ -9,7 +9,7 @@
   libxext,
   libxft,
   libxinerama,
-  libXrender,
+  libxrender,
   conf ? null,
 }:
 
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxft
     libxinerama
-    libXrender
+    libxrender
   ];
 
   postPatch =
diff --git a/pkgs/by-name/po/polar-bookshelf/package.nix b/pkgs/by-name/po/polar-bookshelf/package.nix
index e4385840c688..d1ca910593f9 100644
--- a/pkgs/by-name/po/polar-bookshelf/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf/package.nix
@@ -23,7 +23,7 @@
   libxcomposite,
   libxext,
   libxfixes,
-  libXrender,
+  libxrender,
   libXtst,
   libXScrnSaver,
   nss,
@@ -73,7 +73,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libxext
     libxfixes
-    libXrender
+    libxrender
     libXtst
     libXScrnSaver
     nss
diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index a447e009ecb4..29e2ee18d9b9 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -27,7 +27,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libnghttp2,
   libudev0-shim,
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxrandr
-    libXrender
+    libxrender
     libXtst
     libxcb
     nspr
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 246640604bf6..2097d80aca69 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -25,7 +25,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXScrnSaver,
   libXtst,
   libdrm,
@@ -133,7 +133,7 @@ stdenv.mkDerivation {
           libxfixes
           libxi
           libxrandr
-          libXrender
+          libxrender
           libXScrnSaver
           libxkbcommon
           libXtst
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index 3b51af160d22..b99a16486921 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -33,7 +33,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libxcb,
   libxshmfence,
@@ -110,7 +110,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxrandr
-    libXrender
+    libxrender
     libXtst
     nspr
     nss
diff --git a/pkgs/by-name/pr/proteus/package.nix b/pkgs/by-name/pr/proteus/package.nix
index eff684124753..2e772294e5c9 100644
--- a/pkgs/by-name/pr/proteus/package.nix
+++ b/pkgs/by-name/pr/proteus/package.nix
@@ -13,7 +13,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
 }:
 
 stdenv.mkDerivation rec {
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxinerama
     libxrandr
-    libXrender
+    libxrender
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/qq/qqmusic/package.nix b/pkgs/by-name/qq/qqmusic/package.nix
index d44bebec6b76..86bbbe58aded 100644
--- a/pkgs/by-name/qq/qqmusic/package.nix
+++ b/pkgs/by-name/qq/qqmusic/package.nix
@@ -28,6 +28,7 @@
   pciutils,
   udev,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -87,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
     libxi
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXScrnSaver
     xorg.libXtst
   ];
diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
index 9c9ed2a3e508..917d8c9c0237 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/package.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/package.nix
@@ -91,7 +91,7 @@ buildFHSEnv rec {
       fontconfig
       libx11
       libxext
-      xorg.libXrender
+      libxrender
       libxcrypt-legacy
     ];
 
diff --git a/pkgs/by-name/ra/rapidraw/package.nix b/pkgs/by-name/ra/rapidraw/package.nix
index afbd3de5bcfd..81bd053a8391 100644
--- a/pkgs/by-name/ra/rapidraw/package.nix
+++ b/pkgs/by-name/ra/rapidraw/package.nix
@@ -16,7 +16,7 @@
   libappindicator,
   cairo,
   pango,
-  xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -89,7 +89,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libxcursor
     libxext
     libxrandr
-    xorg.libXrender
+    libxrender
     libxcb
     libxfixes
     libxkbcommon
diff --git a/pkgs/by-name/re/react-native-debugger/package.nix b/pkgs/by-name/re/react-native-debugger/package.nix
index 6b4744dffb4a..5f10e8e10934 100644
--- a/pkgs/by-name/re/react-native-debugger/package.nix
+++ b/pkgs/by-name/re/react-native-debugger/package.nix
@@ -5,6 +5,7 @@
   unzip,
   cairo,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -71,7 +72,7 @@ let
     libxrandr
     libxcomposite
     libxfixes
-    xorg.libXrender
+    libxrender
     xorg.libXScrnSaver
   ];
 in
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
index 70ce21eb480a..d1878e1e7e24 100644
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ b/pkgs/by-name/ro/roam-research/linux.nix
@@ -21,7 +21,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libdrm,
   libpulseaudio,
@@ -66,7 +66,7 @@ let
     stdenv.cc.cc
     libXScrnSaver
     libxcursor
-    libXrender
+    libxrender
     libXtst
     libpulseaudio
     udev
diff --git a/pkgs/by-name/ro/robo3t/package.nix b/pkgs/by-name/ro/robo3t/package.nix
index 1ca797780d53..f3e026f013fd 100644
--- a/pkgs/by-name/ro/robo3t/package.nix
+++ b/pkgs/by-name/ro/robo3t/package.nix
@@ -5,7 +5,7 @@
   curlWithGnuTls,
   zlib,
   glib,
-  xorg,
+  libxrender,
   libxi,
   libxext,
   libx11,
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     glib
     libxi
     libxcb
-    xorg.libXrender
+    libxrender
     libx11
     libsm
     libice
diff --git a/pkgs/by-name/sa/saleae-logic-2/package.nix b/pkgs/by-name/sa/saleae-logic-2/package.nix
index 969ddba585c3..b7c3d8ffd62f 100644
--- a/pkgs/by-name/sa/saleae-logic-2/package.nix
+++ b/pkgs/by-name/sa/saleae-logic-2/package.nix
@@ -49,7 +49,7 @@ appimageTools.wrapType2 {
       libxext
       libxfixes
       libxi
-      xorg.libXrender
+      libxrender
       xorg.libXtst
       nss
       nspr
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index eed9855339dc..fcb521acc8fe 100644
--- a/pkgs/by-name/sa/saleae-logic/package.nix
+++ b/pkgs/by-name/sa/saleae-logic/package.nix
@@ -18,7 +18,7 @@
   libxext,
   libxft,
   fontconfig,
-  libXrender,
+  libxrender,
   libxfixes,
   libx11,
   libxi,
@@ -46,7 +46,7 @@ let
     libxext
     libxft
     fontconfig
-    libXrender
+    libxrender
     libxfixes
     libx11
     libxi
diff --git a/pkgs/by-name/sc/scilab-bin/package.nix b/pkgs/by-name/sc/scilab-bin/package.nix
index 489e176f8c0a..c181e5189820 100644
--- a/pkgs/by-name/sc/scilab-bin/package.nix
+++ b/pkgs/by-name/sc/scilab-bin/package.nix
@@ -8,6 +8,7 @@
   alsa-lib,
   ncurses5,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxft,
@@ -100,7 +101,7 @@ let
       libxft
       libxi
       libxrandr
-      xorg.libXrender
+      libxrender
       xorg.libXtst
       xorg.libXxf86vm
     ];
diff --git a/pkgs/by-name/se/seamly2d/package.nix b/pkgs/by-name/se/seamly2d/package.nix
index 2ef696729aff..bbfc260e16d6 100644
--- a/pkgs/by-name/se/seamly2d/package.nix
+++ b/pkgs/by-name/se/seamly2d/package.nix
@@ -9,7 +9,7 @@
   xvfb-run,
   fontconfig,
   freetype,
-  xorg,
+  libxrender,
   libxi,
   libxcb,
   python3,
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     libgbm
     freetype
     libxi
-    xorg.libXrender
+    libxrender
     libxcb
   ];
 
diff --git a/pkgs/by-name/se/segger-ozone/package.nix b/pkgs/by-name/se/segger-ozone/package.nix
index 8f9c88e5f5b2..ff98ad1e1f00 100644
--- a/pkgs/by-name/se/segger-ozone/package.nix
+++ b/pkgs/by-name/se/segger-ozone/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxfixes,
   libxrandr,
-  libXrender,
+  libxrender,
   makeDesktopItem,
 }:
 
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxfixes
     libxrandr
-    libXrender
+    libxrender
     (lib.getLib stdenv.cc.cc)
   ];
 
diff --git a/pkgs/by-name/sf/sfml/package.nix b/pkgs/by-name/sf/sfml/package.nix
index 84fbd5db8e33..028377751a74 100644
--- a/pkgs/by-name/sf/sfml/package.nix
+++ b/pkgs/by-name/sf/sfml/package.nix
@@ -19,7 +19,7 @@
   libx11,
   libxcursor,
   libxrandr,
-  libXrender,
+  libxrender,
   xcbutilimage,
 }:
 
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxi
     libxcursor
     libxrandr
-    libXrender
+    libxrender
     xcbutilimage
   ];
 
diff --git a/pkgs/by-name/sf/sfml_2/package.nix b/pkgs/by-name/sf/sfml_2/package.nix
index 18f202b5de46..bbbf0741deae 100644
--- a/pkgs/by-name/sf/sfml_2/package.nix
+++ b/pkgs/by-name/sf/sfml_2/package.nix
@@ -17,7 +17,7 @@
   libx11,
   libxcursor,
   libxrandr,
-  libXrender,
+  libxrender,
   xcbutilimage,
 }:
 stdenv.mkDerivation (finalAttrs: {
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxrandr
-    libXrender
+    libxrender
     xcbutilimage
   ];
 
diff --git a/pkgs/by-name/sh/shod/package.nix b/pkgs/by-name/sh/shod/package.nix
index e9ee4315dce3..db3bfffc51bc 100644
--- a/pkgs/by-name/sh/shod/package.nix
+++ b/pkgs/by-name/sh/shod/package.nix
@@ -8,7 +8,7 @@
   libxft,
   libxpm,
   libxrandr,
-  libXrender,
+  libxrender,
   conf ? null,
 }:
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     libxft
     libxpm
     libxrandr
-    libXrender
+    libxrender
   ];
 
   postPatch =
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index b257cdfb0ac9..927da68bd169 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -32,7 +32,7 @@
   libxcomposite,
   libxext,
   libxfixes,
-  libXrender,
+  libxrender,
   libXtst,
   libXScrnSaver,
   nss,
@@ -177,7 +177,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxrandr
-    libXrender
+    libxrender
     libXtst
     libappindicator-gtk3
     libpulseaudio
diff --git a/pkgs/by-name/sl/slack/linux.nix b/pkgs/by-name/sl/slack/linux.nix
index dc0f21d1ac66..d274b0d1cdc5 100644
--- a/pkgs/by-name/sl/slack/linux.nix
+++ b/pkgs/by-name/sl/slack/linux.nix
@@ -41,6 +41,7 @@
   wayland,
   xdg-utils,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -102,7 +103,7 @@ stdenv.mkDerivation rec {
       libxfixes
       libxi
       libxrandr
-      xorg.libXrender
+      libxrender
       xorg.libXtst
       libxkbfile
       libxshmfence
diff --git a/pkgs/by-name/sl/slop/package.nix b/pkgs/by-name/sl/slop/package.nix
index e179a2754be2..57cee507cef3 100644
--- a/pkgs/by-name/sl/slop/package.nix
+++ b/pkgs/by-name/sl/slop/package.nix
@@ -10,7 +10,7 @@
   libGL,
   libx11,
   libxext,
-  libXrender,
+  libxrender,
   icu74,
   libsm,
 }:
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libx11
     libxext
-    libXrender
+    libxrender
     icu74
     libsm
   ];
diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index 701c51e1a471..f11e88fb6d35 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -28,7 +28,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libxcb,
   libxshmfence,
@@ -95,7 +95,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxrandr
-    libXrender
+    libxrender
     libXtst
     nspr
     nss
diff --git a/pkgs/by-name/sp/spice/package.nix b/pkgs/by-name/sp/spice/package.nix
index 14139d3fe1ed..dabef8e09890 100644
--- a/pkgs/by-name/sp/spice/package.nix
+++ b/pkgs/by-name/sp/spice/package.nix
@@ -11,7 +11,7 @@
   libxrandr,
   libxfixes,
   libxext,
-  libXrender,
+  libxrender,
   libxinerama,
   libjpeg,
   zlib,
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libcacard
     libjpeg
     libopus
diff --git a/pkgs/by-name/sp/spideroak/package.nix b/pkgs/by-name/sp/spideroak/package.nix
index 3d6dfcfb4011..3b1a1ae00413 100644
--- a/pkgs/by-name/sp/spideroak/package.nix
+++ b/pkgs/by-name/sp/spideroak/package.nix
@@ -11,7 +11,7 @@
   libsm,
   libx11,
   libxext,
-  libXrender,
+  libxrender,
   zlib,
 }:
 
@@ -26,7 +26,7 @@ let
     libsm
     libx11
     libxext
-    libXrender
+    libxrender
     zlib
   ];
 
diff --git a/pkgs/by-name/sp/spotify/linux.nix b/pkgs/by-name/sp/spotify/linux.nix
index 5109c0c81af7..77fa01c31c9b 100644
--- a/pkgs/by-name/sp/spotify/linux.nix
+++ b/pkgs/by-name/sp/spotify/linux.nix
@@ -4,6 +4,7 @@
   stdenv,
   squashfsTools,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -102,7 +103,7 @@ let
     libxfixes
     libxi
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXScrnSaver
     libxshmfence
     xorg.libXtst
diff --git a/pkgs/by-name/st/staruml/package.nix b/pkgs/by-name/st/staruml/package.nix
index 54a90f25bdfc..a2d8e76c81f2 100644
--- a/pkgs/by-name/st/staruml/package.nix
+++ b/pkgs/by-name/st/staruml/package.nix
@@ -9,6 +9,7 @@
   glib,
   systemd,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -93,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
           libxext
           libxfixes
           libxi
-          xorg.libXrender
+          libxrender
           xorg.libXtst
           libxshmfence
           libxkbcommon
diff --git a/pkgs/by-name/st/stw/package.nix b/pkgs/by-name/st/stw/package.nix
index ea57845430c2..ace62888fa4e 100644
--- a/pkgs/by-name/st/stw/package.nix
+++ b/pkgs/by-name/st/stw/package.nix
@@ -5,7 +5,7 @@
   libx11,
   fontconfig,
   libxft,
-  libXrender,
+  libxrender,
 }:
 
 stdenv.mkDerivation {
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
     libx11
     fontconfig
     libxft
-    libXrender
+    libxrender
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/su/sumo/package.nix b/pkgs/by-name/su/sumo/package.nix
index b4afcf34dcca..872da12a58ca 100644
--- a/pkgs/by-name/su/sumo/package.nix
+++ b/pkgs/by-name/su/sumo/package.nix
@@ -26,7 +26,7 @@
   stdenv,
   swig,
   xercesc,
-  xorg,
+  libxrender,
   libxrandr,
   libxft,
   libxfixes,
@@ -81,7 +81,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxft
     libxrandr
-    xorg.libXrender
+    libxrender
   ];
 
   meta = {
diff --git a/pkgs/by-name/ta/tableplus/linux.nix b/pkgs/by-name/ta/tableplus/linux.nix
index 984ca719f64d..7835f46faabd 100644
--- a/pkgs/by-name/ta/tableplus/linux.nix
+++ b/pkgs/by-name/ta/tableplus/linux.nix
@@ -11,7 +11,7 @@
   libxkbcommon,
   stdenv,
   wrapGAppsHook3,
-  xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxext,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxi
     libxrandr
-    xorg.libXrender
+    libxrender
     libxcb
   ];
 
diff --git a/pkgs/by-name/te/tetraproc/package.nix b/pkgs/by-name/te/tetraproc/package.nix
index 3317e0f4f921..5c2e7b266414 100644
--- a/pkgs/by-name/te/tetraproc/package.nix
+++ b/pkgs/by-name/te/tetraproc/package.nix
@@ -13,7 +13,7 @@
   libclxclient,
   libsndfile,
   libxcb,
-  xorg,
+  libxrender,
   libxft,
   libxdmcp,
   libxau,
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     libxau
     libxdmcp
     libxft
-    xorg.libXrender
+    libxrender
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/ti/tint2/package.nix b/pkgs/by-name/ti/tint2/package.nix
index 65e47b332c39..448b92660f53 100644
--- a/pkgs/by-name/ti/tint2/package.nix
+++ b/pkgs/by-name/ti/tint2/package.nix
@@ -12,7 +12,7 @@
   imlib2,
   gtk3,
   libxinerama,
-  libXrender,
+  libxrender,
   libxcomposite,
   libxdamage,
   libx11,
@@ -65,7 +65,7 @@ stdenv.mkDerivation rec {
     imlib2
     gtk3
     libxinerama
-    libXrender
+    libxrender
     libxcomposite
     libxdamage
     libx11
diff --git a/pkgs/by-name/to/tonelib-gfx/package.nix b/pkgs/by-name/to/tonelib-gfx/package.nix
index 08672ba4982f..75034309006b 100644
--- a/pkgs/by-name/to/tonelib-gfx/package.nix
+++ b/pkgs/by-name/to/tonelib-gfx/package.nix
@@ -11,7 +11,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libjack2,
 }:
 
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libjack2
   ];
 
diff --git a/pkgs/by-name/to/tonelib-jam/package.nix b/pkgs/by-name/to/tonelib-jam/package.nix
index efb84425eef4..5aad3d79c0f8 100644
--- a/pkgs/by-name/to/tonelib-jam/package.nix
+++ b/pkgs/by-name/to/tonelib-jam/package.nix
@@ -11,7 +11,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libjack2,
 }:
 
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libjack2
   ];
 
diff --git a/pkgs/by-name/to/tonelib-metal/package.nix b/pkgs/by-name/to/tonelib-metal/package.nix
index 67b825d2a4dd..f61ec3a94142 100644
--- a/pkgs/by-name/to/tonelib-metal/package.nix
+++ b/pkgs/by-name/to/tonelib-metal/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libjack2,
 }:
 stdenv.mkDerivation rec {
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libjack2
   ];
 
diff --git a/pkgs/by-name/to/tonelib-noisereducer/package.nix b/pkgs/by-name/to/tonelib-noisereducer/package.nix
index 3b94e3af767d..2cf2a2ec67d7 100644
--- a/pkgs/by-name/to/tonelib-noisereducer/package.nix
+++ b/pkgs/by-name/to/tonelib-noisereducer/package.nix
@@ -12,7 +12,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libjack2,
 }:
 stdenv.mkDerivation rec {
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libjack2
   ];
 
diff --git a/pkgs/by-name/to/tonelib-zoom/package.nix b/pkgs/by-name/to/tonelib-zoom/package.nix
index 8e15c1ce2d15..0779842bc772 100644
--- a/pkgs/by-name/to/tonelib-zoom/package.nix
+++ b/pkgs/by-name/to/tonelib-zoom/package.nix
@@ -11,7 +11,7 @@
   libxcursor,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libjack2,
 }:
 
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libjack2
   ];
 
diff --git a/pkgs/by-name/to/tor-browser/package.nix b/pkgs/by-name/to/tor-browser/package.nix
index 90696fda63ce..6102c10b11f0 100644
--- a/pkgs/by-name/to/tor-browser/package.nix
+++ b/pkgs/by-name/to/tor-browser/package.nix
@@ -23,7 +23,7 @@
   libxcb,
   libx11,
   libxext,
-  libXrender,
+  libxrender,
   libXt,
   libXtst,
   libgbm,
@@ -80,7 +80,7 @@ let
       libxcb
       libx11
       libxext
-      libXrender
+      libxrender
       libXt
       libXtst
       libgbm
diff --git a/pkgs/by-name/to/torcs/package.nix b/pkgs/by-name/to/torcs/package.nix
index 381e29f33398..6afc8c0aa67b 100644
--- a/pkgs/by-name/to/torcs/package.nix
+++ b/pkgs/by-name/to/torcs/package.nix
@@ -16,7 +16,7 @@
   libice,
   libxi,
   libXt,
-  libXrender,
+  libxrender,
   libXxf86vm,
   libvorbis,
   libpng,
@@ -76,7 +76,7 @@ stdenv.mkDerivation rec {
     libice
     libxi
     libXt
-    libXrender
+    libxrender
     libXxf86vm
     libpng
     zlib
diff --git a/pkgs/by-name/to/touchosc/package.nix b/pkgs/by-name/to/touchosc/package.nix
index 27d75d0c2503..2ae64f7c403b 100644
--- a/pkgs/by-name/to/touchosc/package.nix
+++ b/pkgs/by-name/to/touchosc/package.nix
@@ -16,7 +16,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libXxf86vm,
   libglvnd,
   zenity,
@@ -34,7 +34,7 @@ let
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libXxf86vm
     libglvnd
   ];
diff --git a/pkgs/by-name/un/unigine-heaven/package.nix b/pkgs/by-name/un/unigine-heaven/package.nix
index 55b25cb60ff7..a40e24c82199 100644
--- a/pkgs/by-name/un/unigine-heaven/package.nix
+++ b/pkgs/by-name/un/unigine-heaven/package.nix
@@ -8,7 +8,7 @@
   libxrandr,
   freetype,
   fontconfig,
-  libXrender,
+  libxrender,
   libxinerama,
   autoPatchelfHook,
   libglvnd,
@@ -87,7 +87,7 @@ stdenv.mkDerivation {
     libxrandr
     freetype
     fontconfig
-    libXrender
+    libxrender
     libxinerama
   ];
 
diff --git a/pkgs/by-name/un/unigine-valley/package.nix b/pkgs/by-name/un/unigine-valley/package.nix
index f2ae1b14f430..c98b266e046e 100644
--- a/pkgs/by-name/un/unigine-valley/package.nix
+++ b/pkgs/by-name/un/unigine-valley/package.nix
@@ -17,7 +17,7 @@
   libxext,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libglvnd,
   openal,
 }:
@@ -61,7 +61,7 @@ stdenv.mkDerivation rec {
     libxext
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libglvnd
     openal
   ];
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index 07527c5f1f89..7a4140f47754 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -32,7 +32,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXScrnSaver,
   libXtst,
   libgbm,
@@ -89,7 +89,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxrandr
-    libXrender
+    libxrender
     libXScrnSaver
     libXtst
     libgbm
diff --git a/pkgs/by-name/ut/utox/package.nix b/pkgs/by-name/ut/utox/package.nix
index e4398b9afdaf..cd3b190fc216 100644
--- a/pkgs/by-name/ut/utox/package.nix
+++ b/pkgs/by-name/ut/utox/package.nix
@@ -13,7 +13,7 @@
   openal,
   freetype,
   libv4l,
-  libXrender,
+  libxrender,
   fontconfig,
   libxext,
   libxft,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     openal
     freetype
     libv4l
-    libXrender
+    libxrender
     fontconfig
     libxext
     libxft
diff --git a/pkgs/by-name/vi/viber/package.nix b/pkgs/by-name/vi/viber/package.nix
index b70cbfb00149..ce74a95df14f 100644
--- a/pkgs/by-name/vi/viber/package.nix
+++ b/pkgs/by-name/vi/viber/package.nix
@@ -56,6 +56,7 @@
   wavpack,
   wayland,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -154,7 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
     libxi
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXScrnSaver
     xorg.libXtst
     libxcb
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 66d360666ba5..e775ac018141 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -30,7 +30,7 @@
   freetype,
   fontconfig,
   libxft,
-  libXrender,
+  libxrender,
   libxcb,
   expat,
   libuuid,
@@ -137,7 +137,7 @@ stdenv.mkDerivation rec {
     qt6.qtwayland
     freetype
     fontconfig
-    libXrender
+    libxrender
     libuuid
     expat
     glib
diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 09b8ae376f99..2b04e3e2b3c4 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -20,6 +20,7 @@
   libGL,
   numactl,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxinerama,
@@ -130,7 +131,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libxi
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXScrnSaver
     xorg.libXtst
   ];
diff --git a/pkgs/by-name/we/weasis/package.nix b/pkgs/by-name/we/weasis/package.nix
index e070b3cc0633..43706cbc673a 100644
--- a/pkgs/by-name/we/weasis/package.nix
+++ b/pkgs/by-name/we/weasis/package.nix
@@ -9,6 +9,7 @@
   makeBinaryWrapper,
   libGL,
   xorg,
+  libxrender,
   libx11,
 }:
 
@@ -26,7 +27,7 @@ let
   runtimeDeps = [
     libGL
     libx11
-    xorg.libXrender
+    libxrender
     xorg.libXxf86vm
   ];
 in
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index accb0b9f815f..14d6cdcf6fbf 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -41,7 +41,7 @@
   libxfixes,
   libxi,
   libxrandr,
-  libXrender,
+  libxrender,
   libXtst,
   libxshmfence,
   xcbutil,
@@ -107,7 +107,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxrandr
-    libXrender
+    libxrender
     libXtst
     libxshmfence
     xcbutil
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index 8f1627083ad9..e0f7881e053a 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -7,6 +7,7 @@
   nss,
   nspr,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxft,
@@ -118,7 +119,7 @@ let
     libva
     freetype
     fontconfig
-    xorg.libXrender
+    libxrender
     libuuid
     expat
     glib
diff --git a/pkgs/by-name/we/weylus/package.nix b/pkgs/by-name/we/weylus/package.nix
index 96df4bb44e28..e964f66c9f1f 100644
--- a/pkgs/by-name/we/weylus/package.nix
+++ b/pkgs/by-name/we/weylus/package.nix
@@ -10,6 +10,7 @@
   libva,
   gst_all_1,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxinerama,
@@ -54,7 +55,7 @@ rustPlatform.buildRustPackage {
     libxft
     libxinerama
     libxcursor
-    xorg.libXrender
+    libxrender
     libxfixes
     xorg.libXtst
     libxrandr
diff --git a/pkgs/by-name/wk/wkhtmltopdf/package.nix b/pkgs/by-name/wk/wkhtmltopdf/package.nix
index 8965a27a99c5..31c5e1f66983 100644
--- a/pkgs/by-name/wk/wkhtmltopdf/package.nix
+++ b/pkgs/by-name/wk/wkhtmltopdf/package.nix
@@ -13,7 +13,7 @@
   fontconfig,
   stdenv,
   xar,
-  xorg,
+  libxrender,
   libxext,
 }:
 
@@ -52,7 +52,7 @@ let
 
     buildInputs = [
       libxext
-      xorg.libXrender
+      libxrender
 
       freetype
       openssl
diff --git a/pkgs/by-name/wm/wmii/package.nix b/pkgs/by-name/wm/wmii/package.nix
index 1735cf3fea31..bd43465c19a9 100644
--- a/pkgs/by-name/wm/wmii/package.nix
+++ b/pkgs/by-name/wm/wmii/package.nix
@@ -8,7 +8,7 @@
   libxft,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   libixp,
   pkg-config,
   txt2tags,
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
     libxft
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     libixp
     txt2tags
     which
diff --git a/pkgs/by-name/x1/x11vnc/package.nix b/pkgs/by-name/x1/x11vnc/package.nix
index 45a7532fb192..80e411f72ec5 100644
--- a/pkgs/by-name/x1/x11vnc/package.nix
+++ b/pkgs/by-name/x1/x11vnc/package.nix
@@ -6,6 +6,7 @@
   zlib,
   libjpeg,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxinerama,
@@ -51,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxrandr
     libxext
     libxi
-    xorg.libXrender
+    libxrender
     libvncserver
   ];
 
diff --git a/pkgs/by-name/xf/xf86-input-wacom/package.nix b/pkgs/by-name/xf/xf86-input-wacom/package.nix
index dea845cb2ed4..6ff855d30dd6 100644
--- a/pkgs/by-name/xf/xf86-input-wacom/package.nix
+++ b/pkgs/by-name/xf/xf86-input-wacom/package.nix
@@ -9,7 +9,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   ncurses,
   pixman,
   pkg-config,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     ncurses
     udev
     utilmacros
diff --git a/pkgs/by-name/xk/xkbd/package.nix b/pkgs/by-name/xk/xkbd/package.nix
index ac618e9c3ea7..6a2bfa3c2af7 100644
--- a/pkgs/by-name/xk/xkbd/package.nix
+++ b/pkgs/by-name/xk/xkbd/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   freetype,
-  libXrender,
+  libxrender,
   libxft,
   xorgproto,
   xinput,
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     freetype
-    libXrender
+    libxrender
     libxft
     libxext
     libXtst
diff --git a/pkgs/by-name/xo/xob/package.nix b/pkgs/by-name/xo/xob/package.nix
index cf2242805b46..6a8cc7f4dd83 100644
--- a/pkgs/by-name/xo/xob/package.nix
+++ b/pkgs/by-name/xo/xob/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   pkg-config,
-  xorg,
+  libxrender,
   libx11,
   libconfig,
 }:
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libx11
-    xorg.libXrender
+    libxrender
     libconfig
   ];
 
diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index a68c74c43b9d..b592810c2ad0 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -19,7 +19,7 @@
   libxcomposite,
   libxcursor,
   libxi,
-  libXrender,
+  libxrender,
   libXtst,
   libXxf86vm,
   util-linux,
@@ -79,7 +79,7 @@ stdenvNoCC.mkDerivation rec {
     libxcomposite
     libxcursor
     libxi
-    libXrender
+    libxrender
     libXtst
     libXxf86vm
     util-linux
diff --git a/pkgs/by-name/xp/xpra/package.nix b/pkgs/by-name/xp/xpra/package.nix
index baf0d01ec8fc..be5b87ad7127 100644
--- a/pkgs/by-name/xp/xpra/package.nix
+++ b/pkgs/by-name/xp/xpra/package.nix
@@ -42,6 +42,7 @@
   xauth,
   xdg-utils,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -143,7 +144,7 @@ effectiveBuildPythonApplication rec {
     libxi
     libxkbfile
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXres
     xorg.libXtst
     xorgproto
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index 1005bff1212a..88b772a73b59 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -20,7 +20,7 @@
   libxfont_2,
   libxmu,
   libxpm,
-  libXrender,
+  libxrender,
   libXres,
   libXt,
   libdrm,
@@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
     libxfont_2
     libxmu
     libxpm
-    libXrender
+    libxrender
     libXres
     libXt
     libdrm
diff --git a/pkgs/by-name/xw/xwinwrap/package.nix b/pkgs/by-name/xw/xwinwrap/package.nix
index 746e86a52090..39e56baeaab9 100644
--- a/pkgs/by-name/xw/xwinwrap/package.nix
+++ b/pkgs/by-name/xw/xwinwrap/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchbzr,
-  xorg,
+  libxrender,
   libxext,
   libx11,
 }:
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxext
-    xorg.libXrender
+    libxrender
   ];
 
   buildPhase =
diff --git a/pkgs/by-name/zo/zoom-us/package.nix b/pkgs/by-name/zo/zoom-us/package.nix
index a0dc31dba5a3..a8205551a4d0 100644
--- a/pkgs/by-name/zo/zoom-us/package.nix
+++ b/pkgs/by-name/zo/zoom-us/package.nix
@@ -202,7 +202,7 @@ let
       pkgs.libxext
       pkgs.libxfixes
       pkgs.libxrandr
-      pkgs.xorg.libXrender
+      pkgs.libxrender
       pkgs.xorg.libXtst
       pkgs.libxcb
       pkgs.libxshmfence
diff --git a/pkgs/by-name/zo/zoom/package.nix b/pkgs/by-name/zo/zoom/package.nix
index 0b38d674d2e9..156e8444665a 100644
--- a/pkgs/by-name/zo/zoom/package.nix
+++ b/pkgs/by-name/zo/zoom/package.nix
@@ -7,6 +7,7 @@
   fontconfig,
   freetype,
   xorg,
+  libxrender,
   libxext,
   libx11,
   libsm,
@@ -33,7 +34,7 @@ stdenv.mkDerivation rec {
     libsm
     libx11
     libxext
-    xorg.libXrender
+    libxrender
   ];
 
   env.NIX_CFLAGS_COMPILE = "-I${freetype}/include/freetype2 -fgnu89-inline";
diff --git a/pkgs/desktops/enlightenment/efl/default.nix b/pkgs/desktops/enlightenment/efl/default.nix
index 74a072cb3856..08588cae7c12 100644
--- a/pkgs/desktops/enlightenment/efl/default.nix
+++ b/pkgs/desktops/enlightenment/efl/default.nix
@@ -54,6 +54,7 @@
   wayland-scanner,
   writeText,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxinerama,
@@ -152,7 +153,7 @@ stdenv.mkDerivation rec {
     libxi
     libxinerama
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXtst
     libxcb
   ];
diff --git a/pkgs/development/compilers/flutter/engine/package.nix b/pkgs/development/compilers/flutter/engine/package.nix
index 1eacdfeebecc..7e3fc600ee30 100644
--- a/pkgs/development/compilers/flutter/engine/package.nix
+++ b/pkgs/development/compilers/flutter/engine/package.nix
@@ -20,6 +20,7 @@
   gn,
   openbox,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxinerama,
@@ -127,7 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
               libx11
               libxcursor
               libxrandr
-              xorg.libXrender
+              libxrender
               libxinerama
               libxi
               libxext
diff --git a/pkgs/development/compilers/jetbrains-jdk/17.nix b/pkgs/development/compilers/jetbrains-jdk/17.nix
index b281bce20a1b..07500d04bac1 100644
--- a/pkgs/development/compilers/jetbrains-jdk/17.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/17.nix
@@ -17,7 +17,7 @@
   libxrandr,
   libxi,
   libxcursor,
-  libXrender,
+  libxrender,
   libx11,
   libxext,
   libxcb,
@@ -126,7 +126,7 @@ openjdk17.overrideAttrs (oldAttrs: rec {
         libxrandr
         libxi
         libxcursor
-        libXrender
+        libxrender
         libx11
         libxext
         libxcb
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 2ece9d9af4cc..0fd27891ff1e 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -16,7 +16,7 @@
   libxrandr,
   libxi,
   libxcursor,
-  libXrender,
+  libxrender,
   libx11,
   libxext,
   libxkbcommon,
@@ -140,7 +140,7 @@ jdk.overrideAttrs (oldAttrs: rec {
         libxrandr
         libxi
         libxcursor
-        libXrender
+        libxrender
         libx11
         libxext
         libxkbcommon
diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 0a89a16c6efb..a0246058b2d2 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -32,7 +32,7 @@
   libx11,
   libice,
   libxext,
-  libXrender,
+  libxrender,
   libXtst,
   libXt,
   libxi,
@@ -279,7 +279,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libice
     libxext
-    libXrender
+    libxrender
     libXtst
     libXt
     libxi
diff --git a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
index b4c999c15bad..35a8a30315fa 100644
--- a/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
+++ b/pkgs/development/compilers/temurin-bin/jdk-linux-base.nix
@@ -18,6 +18,7 @@
   freetype,
   libffi,
   xorg,
+  libxrender,
   libxi,
   libxext,
   libx11,
@@ -69,7 +70,7 @@ let
       libx11
       libxext
       libxi
-      xorg.libXrender
+      libxrender
       xorg.libXtst
       zlib
     ]
diff --git a/pkgs/development/compilers/zulu/common.nix b/pkgs/development/compilers/zulu/common.nix
index 8ff6405e7d36..4ac201cc8c73 100644
--- a/pkgs/development/compilers/zulu/common.nix
+++ b/pkgs/development/compilers/zulu/common.nix
@@ -15,6 +15,7 @@
   freetype,
   zlib,
   xorg,
+  libxrender,
   libxi,
   libxext,
   libx11,
@@ -102,7 +103,7 @@ let
         libx11
         libxext
         libxi
-        xorg.libXrender
+        libxrender
         xorg.libXtst
         xorg.libXxf86vm
         zlib
diff --git a/pkgs/development/interpreters/python/conda/default.nix b/pkgs/development/interpreters/python/conda/default.nix
index c6c51d730c83..2ddc3015e022 100644
--- a/pkgs/development/interpreters/python/conda/default.nix
+++ b/pkgs/development/interpreters/python/conda/default.nix
@@ -17,7 +17,7 @@
       libxau
       libxdamage
       libxi
-      xorg.libXrender
+      libxrender
       libxrandr
       libxcomposite
       libxcursor
diff --git a/pkgs/development/interpreters/python/manylinux/default.nix b/pkgs/development/interpreters/python/manylinux/default.nix
index cef8081fbbf5..4b31ae915d17 100644
--- a/pkgs/development/interpreters/python/manylinux/default.nix
+++ b/pkgs/development/interpreters/python/manylinux/default.nix
@@ -56,7 +56,7 @@ let
       "libresolv.so.2" = glibc;
       "libX11.so.6" = libx11;
       "libXext.so.6" = libxext;
-      "libXrender.so.1" = xorg.libXrender;
+      "libXrender.so.1" = libxrender;
       "libICE.so.6" = libice;
       "libSM.so.6" = libsm;
       "libGL.so.1" = libGL;
diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
index 12d78c9d0324..e338af205131 100644
--- a/pkgs/development/libraries/fltk/1.4.nix
+++ b/pkgs/development/libraries/fltk/1.4.nix
@@ -15,7 +15,7 @@
   libxfixes,
   libxcursor,
   libxft,
-  libXrender,
+  libxrender,
 
   withGL ? true,
   libGL,
@@ -113,7 +113,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
     libxcursor
     libxft
-    libXrender
+    libxrender
   ]
   ++ lib.optionals withWayland [
     wayland
diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
index 8e536db065aa..41762add1ce7 100644
--- a/pkgs/development/libraries/fltk/default.nix
+++ b/pkgs/development/libraries/fltk/default.nix
@@ -15,7 +15,7 @@
   libxfixes,
   libxcursor,
   libxft,
-  libXrender,
+  libxrender,
 
   withGL ? true,
   libGL,
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
     libxcursor
     libxft
-    libXrender
+    libxrender
   ]
   ++ lib.optionals withCairo [
     cairo
diff --git a/pkgs/development/libraries/gtk/2.x.nix b/pkgs/development/libraries/gtk/2.x.nix
index 45fe6d681f14..18db8a17783d 100644
--- a/pkgs/development/libraries/gtk/2.x.nix
+++ b/pkgs/development/libraries/gtk/2.x.nix
@@ -18,7 +18,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   pango,
   perl,
   pkg-config,
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxi
     libxrandr
-    libXrender
+    libxrender
   ]
   ++ lib.optional xineramaSupport libxinerama
   ++ lib.optional cupsSupport cups
diff --git a/pkgs/development/libraries/gtk/3.x.nix b/pkgs/development/libraries/gtk/3.x.nix
index 3ba1cdc1002f..1037bdd50e65 100644
--- a/pkgs/development/libraries/gtk/3.x.nix
+++ b/pkgs/development/libraries/gtk/3.x.nix
@@ -29,7 +29,7 @@
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
   compileSchemas ? stdenv.hostPlatform.emulatorAvailable buildPackages,
   fribidi,
-  xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxinerama,
@@ -179,7 +179,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxfixes
     libxi
     libxrandr
-    xorg.libXrender
+    libxrender
   ]
   ++ [
     # TODO: Reorder me on `staging`.
diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
index 2608f1ec972e..1c4f88ccb9f5 100644
--- a/pkgs/development/libraries/gtk/4.x.nix
+++ b/pkgs/development/libraries/gtk/4.x.nix
@@ -24,7 +24,7 @@
   gobject-introspection,
   fribidi,
   harfbuzz,
-  xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxinerama,
@@ -154,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libxi
     libxrandr
-    xorg.libXrender
+    libxrender
   ]
   ++ lib.optionals trackerSupport [
     tinysparql
diff --git a/pkgs/development/libraries/keybinder3/default.nix b/pkgs/development/libraries/keybinder3/default.nix
index f4b5684dfb73..3fcaee39119e 100644
--- a/pkgs/development/libraries/keybinder3/default.nix
+++ b/pkgs/development/libraries/keybinder3/default.nix
@@ -11,7 +11,7 @@
   gtk3,
   libx11,
   libxext,
-  libXrender,
+  libxrender,
   gobject-introspection,
 }:
 
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     gtk3
     libx11
     libxext
-    libXrender
+    libxrender
   ];
 
   preConfigure = ''
diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index bb779c318528..e9a12301a2cc 100644
--- a/pkgs/development/libraries/ogre/default.nix
+++ b/pkgs/development/libraries/ogre/default.nix
@@ -22,7 +22,7 @@
   libxaw,
   libxmu,
   libxrandr,
-  libXrender,
+  libxrender,
   libXt,
   libXxf86vm,
   xorgproto,
@@ -90,7 +90,7 @@ let
         libxaw
         libxmu
         libxrandr
-        libXrender
+        libxrender
         libXt
         libXxf86vm
         xorgproto
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index bf71cf098daf..645e680ed595 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -31,7 +31,7 @@
   libxcursor,
   libxext,
   libxi,
-  libXrender,
+  libxrender,
   libjpeg,
   libpng,
   libxcb,
@@ -128,7 +128,7 @@ stdenv.mkDerivation (
           libxcomposite
           libxext
           libxi
-          libXrender
+          libxrender
           libxcb
           libxkbcommon
           xcbutil
@@ -467,9 +467,9 @@ stdenv.mkDerivation (
             "-I"
             "${libxext.out}/include"
             "-L"
-            "${libXrender.out}/lib"
+            "${libxrender.out}/lib"
             "-I"
-            "${libXrender.out}/include"
+            "${libxrender.out}/include"
 
             ''-${lib.optionalString (cups == null) "no-"}cups''
             "-dbus-linked"
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 291bb60c148a..37fea967340d 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -44,7 +44,7 @@
   libxcomposite,
   libxext,
   libxi,
-  libXrender,
+  libxrender,
   libjpeg,
   libpng,
   libxcb,
@@ -149,7 +149,7 @@ stdenv.mkDerivation rec {
     libxcomposite
     libxext
     libxi
-    libXrender
+    libxrender
     libxcb
     libxkbcommon
     xcbutil
diff --git a/pkgs/development/libraries/vtk/generic.nix b/pkgs/development/libraries/vtk/generic.nix
index c2a9ef05327a..1454c0242e8e 100644
--- a/pkgs/development/libraries/vtk/generic.nix
+++ b/pkgs/development/libraries/vtk/generic.nix
@@ -76,7 +76,7 @@
   fontconfig,
   libx11,
   libxfixes,
-  libXrender,
+  libxrender,
   libxcursor,
   gl2ps,
   libGL,
@@ -155,7 +155,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libxfixes
-    libXrender
+    libxrender
     libxcursor
   ]
   ++ lib.optional withQt6 qt6.qttools
diff --git a/pkgs/development/mobile/androidenv/emulator.nix b/pkgs/development/mobile/androidenv/emulator.nix
index a5b03eaac7e4..b5829e32bf41 100644
--- a/pkgs/development/mobile/androidenv/emulator.nix
+++ b/pkgs/development/mobile/androidenv/emulator.nix
@@ -48,7 +48,7 @@ deployAndroidPackage {
       libxcomposite
       libxcursor
       libxi
-      xorg.libXrender
+      libxrender
       xorg.libXtst
       libice
       libsm
diff --git a/pkgs/development/mobile/androidenv/tools.nix b/pkgs/development/mobile/androidenv/tools.nix
index 9ed65c830097..cbb5bfd0e922 100644
--- a/pkgs/development/mobile/androidenv/tools.nix
+++ b/pkgs/development/mobile/androidenv/tools.nix
@@ -25,7 +25,7 @@ deployAndroidPackage {
       fontconfig.lib
       stdenv.cc.cc.libgcc or null # fix for https://github.com/NixOS/nixpkgs/issues/226357
       libx11
-      xorg.libXrender
+      libxrender
       libxext
     ])
     ++ lib.optionals (os == "linux" && stdenv.isx86_64) (
@@ -33,7 +33,7 @@ deployAndroidPackage {
       [
         glibc
         libx11
-        xorg.libXrender
+        libxrender
         libxext
         fontconfig.lib
         freetype
diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
index 603a13405933..3028cf6fcae9 100644
--- a/pkgs/development/python-modules/pyglet/default.nix
+++ b/pkgs/development/python-modules/pyglet/default.nix
@@ -7,6 +7,7 @@
   libGL,
   libGLU,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxinerama,
@@ -84,7 +85,7 @@ buildPythonPackage rec {
               elif name == 'Xrandr':
                   path = '${lib.getLib libxrandr}/lib/libXrandr${ext}'
               elif name == 'Xrender':
-                  path = '${lib.getLib xorg.libXrender}/lib/libXrender${ext}'
+                  path = '${lib.getLib libxrender}/lib/libXrender${ext}'
               elif name == 'Xxf86vm':
                   path = '${xorg.libXxf86vm}/lib/libXxf86vm${ext}'
               elif name == 'harfbuzz':
diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index ce1aa4e9a355..3e317597b1ac 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -16,7 +16,7 @@
   libxi,
   libxinerama,
   libxrandr,
-  libXrender,
+  libxrender,
   makeWrapper,
   openssl,
   pkg-config,
@@ -64,7 +64,7 @@ stdenv.mkDerivation (self: {
     libxi
     libxinerama
     libxrandr
-    libXrender
+    libxrender
     openssl
     udev
     yasm
diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index 68d1c29a05ba..8b2817bdcf14 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -34,7 +34,7 @@
   libxinerama,
   libxkbcommon,
   libxrandr,
-  libXrender,
+  libxrender,
   makeWrapper,
   mbedtls,
   miniupnpc,
@@ -502,7 +502,7 @@ let
           libxi
           libxinerama
           libxrandr
-          libXrender
+          libxrender
         ]
         ++ lib.optionals withWayland [
           libdecor
diff --git a/pkgs/development/tools/nwjs/default.nix b/pkgs/development/tools/nwjs/default.nix
index 4eb2c2ccb0ab..85c88693a91e 100644
--- a/pkgs/development/tools/nwjs/default.nix
+++ b/pkgs/development/tools/nwjs/default.nix
@@ -35,6 +35,7 @@
   systemd,
   udev,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -82,7 +83,7 @@ let
       libxfixes
       libxi
       libxrandr
-      xorg.libXrender
+      libxrender
       xorg.libXtst
       libxshmfence
       # libnw-specific (not chromium dependencies)
diff --git a/pkgs/games/speed-dreams/default.nix b/pkgs/games/speed-dreams/default.nix
index 0ce75f8d2bf4..527d7d40bf35 100644
--- a/pkgs/games/speed-dreams/default.nix
+++ b/pkgs/games/speed-dreams/default.nix
@@ -16,7 +16,7 @@
   libice,
   libxi,
   libXt,
-  libXrender,
+  libxrender,
   libXxf86vm,
   openscenegraph,
   expat,
@@ -132,7 +132,7 @@ stdenv.mkDerivation rec {
     libice
     libxi
     libXt
-    libXrender
+    libxrender
     libXxf86vm
     zlib
     bash
diff --git a/pkgs/tools/graphics/graphviz/default.nix b/pkgs/tools/graphics/graphviz/default.nix
index 911122027a15..0532db6e6205 100644
--- a/pkgs/tools/graphics/graphviz/default.nix
+++ b/pkgs/tools/graphics/graphviz/default.nix
@@ -17,7 +17,7 @@
   pango,
   bash,
   bison,
-  xorg,
+  libxrender,
   python3,
   withXorg ? true,
 
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     pango
     bash
   ]
-  ++ optionals withXorg [ xorg.libXrender ];
+  ++ optionals withXorg [ libxrender ];
 
   hardeningDisable = [ "fortify" ];
 
diff --git a/pkgs/tools/security/keybase/gui.nix b/pkgs/tools/security/keybase/gui.nix
index 0d4046bac4d0..e966e8407af7 100644
--- a/pkgs/tools/security/keybase/gui.nix
+++ b/pkgs/tools/security/keybase/gui.nix
@@ -23,6 +23,7 @@
   pango,
   systemd,
   xorg,
+  libxrender,
   libxrandr,
   libxi,
   libxfixes,
@@ -84,7 +85,7 @@ stdenv.mkDerivation rec {
     libxfixes
     libxi
     libxrandr
-    xorg.libXrender
+    libxrender
     xorg.libXtst
     libxcb
     libdrm
