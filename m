From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/31] various: rename references from libXi to libxi
Date: Thu, 05 Feb 2026 21:16:08 +0000
Message-ID: <487427.patch.77837f424c2b@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/77837f424c2b22a6c3a2ef321a34a32ad1722a4c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 .../editors/android-studio-for-platform/common.nix        | 4 ++--
 pkgs/applications/editors/android-studio/common.nix       | 4 ++--
 pkgs/applications/editors/emacs/make-emacs.nix            | 4 ++--
 pkgs/applications/emulators/mame/default.nix              | 4 ++--
 .../graphics/unigine-superposition/default.nix            | 6 +++---
 pkgs/applications/misc/avalonia-ilspy/default.nix         | 4 ++--
 pkgs/applications/misc/googleearth-pro/default.nix        | 4 ++--
 pkgs/applications/misc/parsec/bin.nix                     | 4 ++--
 .../networking/instant-messengers/discord/linux.nix       | 4 ++--
 .../telegram/telegram-desktop/tg_owt.nix                  | 4 ++--
 pkgs/applications/science/electronics/eagle/eagle.nix     | 6 +++---
 pkgs/applications/version-management/p4v/linux.nix        | 4 ++--
 pkgs/by-name/_4/_4d-minesweeper/package.nix               | 4 ++--
 pkgs/by-name/a-/a-keys-path/package.nix                   | 4 ++--
 pkgs/by-name/aa/aaaaxy/package.nix                        | 4 ++--
 pkgs/by-name/ai/airshipper/package.nix                    | 8 ++++----
 pkgs/by-name/al/alvr/package.nix                          | 4 ++--
 pkgs/by-name/am/amdgpu_top/package.nix                    | 4 ++--
 pkgs/by-name/ap/apotris/package.nix                       | 4 ++--
 pkgs/by-name/ar/arrow/package.nix                         | 4 ++--
 pkgs/by-name/as/aseprite/package.nix                      | 4 ++--
 pkgs/by-name/at/at-spi2-core/package.nix                  | 6 +++---
 pkgs/by-name/av/avalonia/package.nix                      | 4 ++--
 pkgs/by-name/az/azpainter/package.nix                     | 4 ++--
 pkgs/by-name/be/bepass/package.nix                        | 4 ++--
 pkgs/by-name/bl/blender/package.nix                       | 4 ++--
 pkgs/by-name/bo/boinc/package.nix                         | 4 ++--
 pkgs/by-name/bo/bonzomatic/package.nix                    | 4 ++--
 pkgs/by-name/bo/box2d/package.nix                         | 4 ++--
 pkgs/by-name/bo/box2d_2/package.nix                       | 4 ++--
 pkgs/by-name/br/brave/make-brave.nix                      | 4 ++--
 pkgs/by-name/br/brlcad/package.nix                        | 4 ++--
 pkgs/by-name/ch/chipmunk/package.nix                      | 4 ++--
 pkgs/by-name/ch/chiptrack/package.nix                     | 4 ++--
 pkgs/by-name/ci/cinelerra/package.nix                     | 4 ++--
 pkgs/by-name/ci/cinnamon-control-center/package.nix       | 4 ++--
 pkgs/by-name/cl/classicube/package.nix                    | 4 ++--
 pkgs/by-name/cl/clipqr/package.nix                        | 4 ++--
 pkgs/by-name/cl/clonehero/package.nix                     | 4 ++--
 pkgs/by-name/cl/clutter/package.nix                       | 4 ++--
 pkgs/by-name/da/daggerfall-unity/package.nix              | 4 ++--
 pkgs/by-name/da/darktile/package.nix                      | 4 ++--
 pkgs/by-name/de/deadpixi-sam-unstable/package.nix         | 4 ++--
 pkgs/by-name/de/deskflow/package.nix                      | 4 ++--
 pkgs/by-name/ea/easyrpg-player/package.nix                | 4 ++--
 pkgs/by-name/em/emulsion/package.nix                      | 4 ++--
 pkgs/by-name/es/espanso/package.nix                       | 4 ++--
 pkgs/by-name/ex/extremetuxracer/package.nix               | 4 ++--
 pkgs/by-name/fa/factorio/package.nix                      | 4 ++--
 pkgs/by-name/fe/feishu/package.nix                        | 4 ++--
 pkgs/by-name/fl/flightgear/package.nix                    | 4 ++--
 pkgs/by-name/fo/foxotron/package.nix                      | 4 ++--
 pkgs/by-name/fr/freeglut/package.nix                      | 4 ++--
 pkgs/by-name/fr/freenect/package.nix                      | 4 ++--
 pkgs/by-name/fr/freerdp/package.nix                       | 4 ++--
 pkgs/by-name/fv/fvwm3/package.nix                         | 4 ++--
 pkgs/by-name/fy/fyne/package.nix                          | 4 ++--
 pkgs/by-name/gc/gcs/package.nix                           | 4 ++--
 pkgs/by-name/ge/genymotion/package.nix                    | 4 ++--
 pkgs/by-name/gi/gitkraken/package.nix                     | 4 ++--
 pkgs/by-name/gl/glamoroustoolkit/package.nix              | 4 ++--
 pkgs/by-name/gl/gle/package.nix                           | 4 ++--
 pkgs/by-name/gl/glew/package.nix                          | 4 ++--
 pkgs/by-name/gl/glew_1_10/package.nix                     | 4 ++--
 pkgs/by-name/gl/glfw3/package.nix                         | 4 ++--
 pkgs/by-name/gl/glslviewer/package.nix                    | 4 ++--
 pkgs/by-name/gl/glui/package.nix                          | 4 ++--
 pkgs/by-name/gn/gnome-shell/package.nix                   | 4 ++--
 pkgs/by-name/go/google-chrome/package.nix                 | 4 ++--
 pkgs/by-name/go/gopher64/package.nix                      | 4 ++--
 pkgs/by-name/go/gossip/package.nix                        | 4 ++--
 pkgs/by-name/gp/gpu-screen-recorder/package.nix           | 4 ++--
 pkgs/by-name/gp/gpustat/package.nix                       | 4 ++--
 pkgs/by-name/gt/gtk2/package.nix                          | 4 ++--
 pkgs/by-name/hu/hugin/package.nix                         | 4 ++--
 pkgs/by-name/hy/hyper/package.nix                         | 4 ++--
 pkgs/by-name/hy/hyperspeedcube/package.nix                | 4 ++--
 pkgs/by-name/ic/icesl/package.nix                         | 4 ++--
 pkgs/by-name/im/imwheel/package.nix                       | 4 ++--
 pkgs/by-name/ji/jitsi-meet-electron/package.nix           | 4 ++--
 pkgs/by-name/ka/kando/package.nix                         | 4 ++--
 pkgs/by-name/ka/katawa-shoujo/package.nix                 | 4 ++--
 pkgs/by-name/ke/keepassxc/package.nix                     | 4 ++--
 pkgs/by-name/ke/keyleds/package.nix                       | 4 ++--
 pkgs/by-name/ke/keym/package.nix                          | 4 ++--
 pkgs/by-name/ke/keynav/package.nix                        | 4 ++--
 pkgs/by-name/ki/kitty/package.nix                         | 4 ++--
 pkgs/by-name/ko/kodelife/package.nix                      | 4 ++--
 pkgs/by-name/ks/ksuperkey/package.nix                     | 4 ++--
 pkgs/by-name/li/libfakekey/package.nix                    | 4 ++--
 pkgs/by-name/lo/looking-glass-client/package.nix          | 4 ++--
 pkgs/by-name/lo/lorien/package.nix                        | 4 ++--
 pkgs/by-name/lu/ludusavi/package.nix                      | 6 +++---
 pkgs/by-name/ma/marvin/package.nix                        | 4 ++--
 pkgs/by-name/ma/material-maker/package.nix                | 4 ++--
 pkgs/by-name/mi/microsoft-edge/package.nix                | 4 ++--
 pkgs/by-name/mi/mid2key/package.nix                       | 4 ++--
 pkgs/by-name/mo/mouse-actions/package.nix                 | 4 ++--
 pkgs/by-name/mu/mupdf/package.nix                         | 4 ++--
 pkgs/by-name/mu/muse-sounds-manager/package.nix           | 4 ++--
 pkgs/by-name/mu/mutter/package.nix                        | 4 ++--
 pkgs/by-name/mu/mutter48/package.nix                      | 4 ++--
 pkgs/by-name/oc/oculante/package.nix                      | 4 ++--
 pkgs/by-name/oh/oh-my-git/package.nix                     | 4 ++--
 pkgs/by-name/ol/olvid/package.nix                         | 4 ++--
 pkgs/by-name/op/open-vm-tools/package.nix                 | 4 ++--
 pkgs/by-name/op/opencascade-occt/package.nix              | 4 ++--
 pkgs/by-name/op/openutau/package.nix                      | 4 ++--
 pkgs/by-name/ou/outfly/package.nix                        | 4 ++--
 pkgs/by-name/pi/pixieditor/package.nix                    | 4 ++--
 pkgs/by-name/pl/plank/package.nix                         | 4 ++--
 pkgs/by-name/pl/plib/package.nix                          | 4 ++--
 pkgs/by-name/po/polar-bookshelf/package.nix               | 4 ++--
 pkgs/by-name/po/polar-bookshelf1/package.nix              | 4 ++--
 pkgs/by-name/po/postman/linux.nix                         | 4 ++--
 pkgs/by-name/pr/premid/package.nix                        | 4 ++--
 pkgs/by-name/pw/pwsafe/package.nix                        | 4 ++--
 pkgs/by-name/ra/radiance-vj/package.nix                   | 6 +++---
 pkgs/by-name/ra/ratpoison/package.nix                     | 4 ++--
 pkgs/by-name/re/remote-touchpad/package.nix               | 4 ++--
 pkgs/by-name/ri/rio/package.nix                           | 4 ++--
 pkgs/by-name/ro/roam-research/linux.nix                   | 4 ++--
 pkgs/by-name/ru/ruffle/package.nix                        | 4 ++--
 pkgs/by-name/ry/ryubing/package.nix                       | 4 ++--
 pkgs/by-name/sa/saleae-logic/package.nix                  | 4 ++--
 pkgs/by-name/sd/sdl3/package.nix                          | 4 ++--
 pkgs/by-name/sf/sfml/package.nix                          | 4 ++--
 pkgs/by-name/si/signal-desktop-bin/generic.nix            | 4 ++--
 pkgs/by-name/si/simgear/package.nix                       | 4 ++--
 pkgs/by-name/sk/skyemu/package.nix                        | 4 ++--
 pkgs/by-name/sn/snapmaker-luban/package.nix               | 4 ++--
 pkgs/by-name/sn/sndpeek/package.nix                       | 4 ++--
 pkgs/by-name/so/sourcegit/package.nix                     | 6 +++---
 pkgs/by-name/sp/space-station-14-launcher/package.nix     | 4 ++--
 pkgs/by-name/sp/speed-dreams/package.nix                  | 6 +++---
 pkgs/by-name/st/stardust/package.nix                      | 4 ++--
 pkgs/by-name/st/styluslabs-write-bin/package.nix          | 4 ++--
 pkgs/by-name/su/sunvox/package.nix                        | 4 ++--
 pkgs/by-name/su/surfer/package.nix                        | 4 ++--
 pkgs/by-name/sv/svkbd/package.nix                         | 4 ++--
 pkgs/by-name/sy/synergy/package.nix                       | 4 ++--
 pkgs/by-name/tk/tkmm/package.nix                          | 4 ++--
 pkgs/by-name/to/todesk/package.nix                        | 4 ++--
 pkgs/by-name/to/touchosc/package.nix                      | 4 ++--
 pkgs/by-name/un/unclutter-xfixes/package.nix              | 4 ++--
 pkgs/by-name/up/upwork/package.nix                        | 4 ++--
 pkgs/by-name/va/vatprism/package.nix                      | 4 ++--
 pkgs/by-name/ve/veloren/package.nix                       | 4 ++--
 pkgs/by-name/vi/virtual-ans/package.nix                   | 4 ++--
 pkgs/by-name/vi/virtualglLib/package.nix                  | 4 ++--
 pkgs/by-name/vi/vivaldi/package.nix                       | 4 ++--
 pkgs/by-name/wa/warpd/package.nix                         | 4 ++--
 pkgs/by-name/we/webex/package.nix                         | 4 ++--
 pkgs/by-name/x2/x2x/package.nix                           | 4 ++--
 pkgs/by-name/xa/xautocfg/package.nix                      | 4 ++--
 pkgs/by-name/xa/xautomation/package.nix                   | 4 ++--
 pkgs/by-name/xb/xbanish/package.nix                       | 4 ++--
 pkgs/by-name/xc/xcape/package.nix                         | 4 ++--
 pkgs/by-name/xd/xdotool/package.nix                       | 4 ++--
 pkgs/by-name/xf/xf86-input-wacom/package.nix              | 4 ++--
 pkgs/by-name/xf/xfce4-docklike-plugin/package.nix         | 4 ++--
 pkgs/by-name/xf/xfig/package.nix                          | 4 ++--
 pkgs/by-name/xi/xine-ui/package.nix                       | 4 ++--
 pkgs/by-name/xk/xkbd/package.nix                          | 4 ++--
 pkgs/by-name/xl/xlibinput-calibrator/package.nix          | 4 ++--
 pkgs/by-name/xm/xmacro/package.nix                        | 4 ++--
 pkgs/by-name/xn/xnee/package.nix                          | 6 +++---
 pkgs/by-name/xp/xpipe/package.nix                         | 4 ++--
 pkgs/by-name/xs/xscreensaver/package.nix                  | 4 ++--
 pkgs/by-name/xv/xvkbd/package.nix                         | 4 ++--
 pkgs/by-name/ya/yarg/package.nix                          | 4 ++--
 pkgs/development/compilers/fpc/lazarus.nix                | 4 ++--
 pkgs/development/compilers/gcl/default.nix                | 4 ++--
 pkgs/development/compilers/jetbrains-jdk/default.nix      | 4 ++--
 pkgs/development/compilers/openjdk/generic.nix            | 4 ++--
 pkgs/development/libraries/allegro/5.nix                  | 4 ++--
 pkgs/development/libraries/gstreamer/base/default.nix     | 4 ++--
 pkgs/development/libraries/libwnck/default.nix            | 4 ++--
 pkgs/development/libraries/qt-5/modules/qtbase.nix        | 4 ++--
 .../development/libraries/qt-6/modules/qtbase/default.nix | 4 ++--
 .../libraries/qt-6/modules/qtwebengine/default.nix        | 4 ++--
 pkgs/development/ocaml-modules/raylib/default.nix         | 4 ++--
 pkgs/development/tools/godot/3/default.nix                | 4 ++--
 pkgs/development/tools/godot/common.nix                   | 6 +++---
 pkgs/development/tools/rgp/default.nix                    | 4 ++--
 .../linux/xp-pen-drivers/deco-01-v2/default.nix           | 4 ++--
 186 files changed, 383 insertions(+), 383 deletions(-)

diff --git a/pkgs/applications/editors/android-studio-for-platform/common.nix b/pkgs/applications/editors/android-studio-for-platform/common.nix
index 11afce81796c..7f3ad097458a 100644
--- a/pkgs/applications/editors/android-studio-for-platform/common.nix
+++ b/pkgs/applications/editors/android-studio-for-platform/common.nix
@@ -27,7 +27,7 @@
   freetype,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -108,7 +108,7 @@ let
             fontconfig
             freetype
             libxext
-            libXi
+            libxi
             libXrender
             libXtst
             libx11
diff --git a/pkgs/applications/editors/android-studio/common.nix b/pkgs/applications/editors/android-studio/common.nix
index 36cffc544868..b9daa251a760 100644
--- a/pkgs/applications/editors/android-studio/common.nix
+++ b/pkgs/applications/editors/android-studio/common.nix
@@ -49,7 +49,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -142,7 +142,7 @@ let
             fontconfig
             freetype
             libxext
-            libXi
+            libxi
             libXrender
             libXtst
             libsecret
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index d386c88eee60..f3a593c9d576 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -33,7 +33,7 @@
   libxaw,
   libxcursor,
   libxft,
-  libXi,
+  libxi,
   libXpm,
   libXrandr,
   libgccjit,
@@ -350,7 +350,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxft
   ]
   ++ lib.optionals withXinput2 [
-    libXi
+    libxi
   ]
   ++ lib.optionals withWebkitgtk [
     webkitgtk_4_1
diff --git a/pkgs/applications/emulators/mame/default.nix b/pkgs/applications/emulators/mame/default.nix
index cfa8cf78e921..9db7a75cc8f6 100644
--- a/pkgs/applications/emulators/mame/default.nix
+++ b/pkgs/applications/emulators/mame/default.nix
@@ -12,7 +12,7 @@
   fontconfig,
   glm,
   installShellFiles,
-  libXi,
+  libxi,
   libxinerama,
   libjpeg,
   libpcap,
@@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     libpulseaudio
     libxinerama
-    libXi
+    libxi
     fontconfig
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
diff --git a/pkgs/applications/graphics/unigine-superposition/default.nix b/pkgs/applications/graphics/unigine-superposition/default.nix
index 4d00389397b8..3068ad58f321 100644
--- a/pkgs/applications/graphics/unigine-superposition/default.nix
+++ b/pkgs/applications/graphics/unigine-superposition/default.nix
@@ -10,7 +10,7 @@
   libxinerama,
   libxcb,
   libsm,
-  libXi,
+  libxi,
   libglvnd,
   libxext,
   libXrandr,
@@ -55,7 +55,7 @@ let
       libxinerama
       libxcb
       libsm
-      libXi
+      libxi
       libglvnd
       libxext
       libXrandr
@@ -112,7 +112,7 @@ buildFHSEnv {
     libxinerama
     libxcb
     libsm
-    libXi
+    libxi
     libglvnd
     libxext
     libXrandr
diff --git a/pkgs/applications/misc/avalonia-ilspy/default.nix b/pkgs/applications/misc/avalonia-ilspy/default.nix
index 4b73463bb8a7..1073707ae782 100644
--- a/pkgs/applications/misc/avalonia-ilspy/default.nix
+++ b/pkgs/applications/misc/avalonia-ilspy/default.nix
@@ -7,7 +7,7 @@
   libx11,
   libice,
   libsm,
-  libXi,
+  libxi,
   libxcursor,
   libxext,
   libXrandr,
@@ -62,7 +62,7 @@ buildDotnetModule rec {
     libx11
     libice
     libsm
-    libXi
+    libxi
     libxcursor
     libxext
     libXrandr
diff --git a/pkgs/applications/misc/googleearth-pro/default.nix b/pkgs/applications/misc/googleearth-pro/default.nix
index 66548790b5bb..8cec528b8037 100644
--- a/pkgs/applications/misc/googleearth-pro/default.nix
+++ b/pkgs/applications/misc/googleearth-pro/default.nix
@@ -9,7 +9,7 @@
   libsm,
 
   libxcomposite,
-  libXi,
+  libxi,
   libXrender,
   libx11,
 
@@ -67,7 +67,7 @@ stdenv.mkDerivation rec {
     libsm
     libx11
     libxcomposite
-    libXi
+    libxi
     libXrender
     libproxy
     libxcb
diff --git a/pkgs/applications/misc/parsec/bin.nix b/pkgs/applications/misc/parsec/bin.nix
index 8ff5df10ebd1..b08b5a0e421e 100644
--- a/pkgs/applications/misc/parsec/bin.nix
+++ b/pkgs/applications/misc/parsec/bin.nix
@@ -12,7 +12,7 @@
   libglvnd,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libXrandr,
   libxfixes,
   libpulseaudio,
@@ -60,7 +60,7 @@ stdenvNoCC.mkDerivation {
     curl
     libx11
     libxcursor
-    libXi
+    libxi
     libXrandr
     libxfixes
     vulkan-loader
diff --git a/pkgs/applications/networking/instant-messengers/discord/linux.nix b/pkgs/applications/networking/instant-messengers/discord/linux.nix
index a692c232e595..c34aed69453d 100644
--- a/pkgs/applications/networking/instant-messengers/discord/linux.nix
+++ b/pkgs/applications/networking/instant-messengers/discord/linux.nix
@@ -39,7 +39,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -162,7 +162,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxdamage
       libxext
       libxfixes
-      libXi
+      libxi
       libXrandr
       libXrender
       libXtst
diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
index a5ee9bf178be..c2ae9e02c3a2 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/tg_owt.nix
@@ -20,7 +20,7 @@
   libxext,
   libXrender,
   libXrandr,
-  libXi,
+  libxi,
   glib,
   abseil-cpp,
   pipewire,
@@ -87,7 +87,7 @@ stdenv.mkDerivation {
     libxext
     libXrender
     libXrandr
-    libXi
+    libxi
     glib
     pipewire
     libgbm
diff --git a/pkgs/applications/science/electronics/eagle/eagle.nix b/pkgs/applications/science/electronics/eagle/eagle.nix
index 0e01354c5418..f81b8d531f50 100644
--- a/pkgs/applications/science/electronics/eagle/eagle.nix
+++ b/pkgs/applications/science/electronics/eagle/eagle.nix
@@ -9,7 +9,7 @@
   libxcursor,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libxcb,
   libGL,
   glib,
@@ -32,7 +32,7 @@ let
     libxcursor
     libx11
     libxext
-    libXi
+    libxi
     libxcb
     libGL
     glib
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libx11
     libxext
-    libXi
+    libxi
     libxcb
     libGL
     glib
diff --git a/pkgs/applications/version-management/p4v/linux.nix b/pkgs/applications/version-management/p4v/linux.nix
index 00bacaafea34..f42b6873acb8 100644
--- a/pkgs/applications/version-management/p4v/linux.nix
+++ b/pkgs/applications/version-management/p4v/linux.nix
@@ -10,7 +10,7 @@
   libxcursor,
   libxdamage,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -52,7 +52,7 @@ let
       libxcursor
       libxdamage
       libxext
-      libXi
+      libxi
       libXrandr
       libXrender
       libXtst
diff --git a/pkgs/by-name/_4/_4d-minesweeper/package.nix b/pkgs/by-name/_4/_4d-minesweeper/package.nix
index 6d4108851d8a..95b03166aaf4 100644
--- a/pkgs/by-name/_4/_4d-minesweeper/package.nix
+++ b/pkgs/by-name/_4/_4d-minesweeper/package.nix
@@ -13,7 +13,7 @@
   libxcursor,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -47,7 +47,7 @@ stdenv.mkDerivation {
     libxcursor
     libxext
     libxfixes
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/a-/a-keys-path/package.nix b/pkgs/by-name/a-/a-keys-path/package.nix
index 2257c25fb4ae..7af90227fa5a 100644
--- a/pkgs/by-name/a-/a-keys-path/package.nix
+++ b/pkgs/by-name/a-/a-keys-path/package.nix
@@ -13,7 +13,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxext
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/aa/aaaaxy/package.nix b/pkgs/by-name/aa/aaaaxy/package.nix
index c55ac1ef6f54..5231fb8b8643 100644
--- a/pkgs/by-name/aa/aaaaxy/package.nix
+++ b/pkgs/by-name/aa/aaaaxy/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXxf86vm,
@@ -40,7 +40,7 @@ buildGoModule rec {
     libx11
     libxcursor
     libxext
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXxf86vm
diff --git a/pkgs/by-name/ai/airshipper/package.nix b/pkgs/by-name/ai/airshipper/package.nix
index 2a0a038b1d4a..72a9be72bd28 100644
--- a/pkgs/by-name/ai/airshipper/package.nix
+++ b/pkgs/by-name/ai/airshipper/package.nix
@@ -10,7 +10,7 @@
   libxkbcommon,
   libx11,
   libXrandr,
-  libXi,
+  libxi,
   libxcursor,
   udev,
   alsa-lib,
@@ -39,7 +39,7 @@ let
         libx11
         libxcursor
         libXrandr
-        libXi
+        libxi
         vulkan-loader
         libGL
       ];
@@ -78,7 +78,7 @@ rustPlatform.buildRustPackage {
     libxkbcommon
     libx11
     libXrandr
-    libXi
+    libxi
     libxcursor
   ];
   nativeBuildInputs = [
@@ -107,7 +107,7 @@ rustPlatform.buildRustPackage {
         libxkbcommon
         libx11
         libXrandr
-        libXi
+        libxi
         libxcursor
       ];
     in
diff --git a/pkgs/by-name/al/alvr/package.nix b/pkgs/by-name/al/alvr/package.nix
index e3201f2e65ca..ad2947e704ca 100644
--- a/pkgs/by-name/al/alvr/package.nix
+++ b/pkgs/by-name/al/alvr/package.nix
@@ -16,7 +16,7 @@
   jack2,
   lame,
   libx11,
-  libXi,
+  libxi,
   libXrandr,
   libxcursor,
   libdrm,
@@ -113,7 +113,7 @@ rustPlatform.buildRustPackage rec {
     lame
     libx11
     libxcursor
-    libXi
+    libxi
     libXrandr
     libdrm
     libglvnd
diff --git a/pkgs/by-name/am/amdgpu_top/package.nix b/pkgs/by-name/am/amdgpu_top/package.nix
index 3575d84a2f5b..a8195f9d5f68 100644
--- a/pkgs/by-name/am/amdgpu_top/package.nix
+++ b/pkgs/by-name/am/amdgpu_top/package.nix
@@ -9,7 +9,7 @@
   wayland-protocols,
   libxkbcommon,
   libXrandr,
-  libXi,
+  libxi,
   libxcursor,
   nix-update-script,
 }:
@@ -35,7 +35,7 @@ rustPlatform.buildRustPackage rec {
     wayland-protocols
     libxkbcommon
     libXrandr
-    libXi
+    libxi
     libxcursor
   ];
 
diff --git a/pkgs/by-name/ap/apotris/package.nix b/pkgs/by-name/ap/apotris/package.nix
index a35e02ea26da..7f354504d549 100644
--- a/pkgs/by-name/ap/apotris/package.nix
+++ b/pkgs/by-name/ap/apotris/package.nix
@@ -19,7 +19,7 @@
   libxext,
   libxfixes,
   libxcursor,
-  libXi,
+  libxi,
   libXScrnSaver,
   makeDesktopItem,
 }:
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxfixes
     libxcursor
-    libXi
+    libxi
     libXScrnSaver
   ];
 
diff --git a/pkgs/by-name/ar/arrow/package.nix b/pkgs/by-name/ar/arrow/package.nix
index 97c6fb2bb25f..9ba0a442876c 100644
--- a/pkgs/by-name/ar/arrow/package.nix
+++ b/pkgs/by-name/ar/arrow/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   udev,
   vulkan-loader,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxext
-    libXi
+    libxi
     libXrandr
     udev
     vulkan-loader
diff --git a/pkgs/by-name/as/aseprite/package.nix b/pkgs/by-name/as/aseprite/package.nix
index 26eaf55ebc5c..fb394063e7cc 100644
--- a/pkgs/by-name/as/aseprite/package.nix
+++ b/pkgs/by-name/as/aseprite/package.nix
@@ -20,7 +20,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXxf86vm,
   libxcb,
   libXrandr,
@@ -90,7 +90,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxext
-    libXi
+    libxi
     libXxf86vm
     libxcb
     libXrandr
diff --git a/pkgs/by-name/at/at-spi2-core/package.nix b/pkgs/by-name/at/at-spi2-core/package.nix
index 99855e5f469e..b1ef18d2ce60 100644
--- a/pkgs/by-name/at/at-spi2-core/package.nix
+++ b/pkgs/by-name/at/at-spi2-core/package.nix
@@ -20,7 +20,7 @@
   libx11,
   libxml2,
   libXtst,
-  libXi,
+  libxi,
   libxext,
   gnome,
   systemdLibs,
@@ -59,8 +59,8 @@ stdenv.mkDerivation rec {
     libxml2
     # at-spi2-core can be build without X support, but due it is a client-side library, GUI-less usage is a very rare case
     libXtst
-    libXi
-    # libxext is a transitive dependency of libXi
+    libxi
+    # libxext is a transitive dependency of libxi
     libxext
   ]
   ++ lib.optionals systemdSupport [
diff --git a/pkgs/by-name/av/avalonia/package.nix b/pkgs/by-name/av/avalonia/package.nix
index 192f1c482e7b..8949a7100b2d 100644
--- a/pkgs/by-name/av/avalonia/package.nix
+++ b/pkgs/by-name/av/avalonia/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   liberation_ttf,
   makeFontsConf,
@@ -88,7 +88,7 @@ stdenvNoCC.mkDerivation (
           --replace-fail '"libX11.so.6"' '"${lib.getLib libx11}/lib/libX11.so.6"' \
           --replace-fail '"libXrandr.so.2"' '"${lib.getLib libXrandr}/lib/libXrandr.so.2"' \
           --replace-fail '"libXext.so.6"' '"${lib.getLib libxext}/lib/libXext.so.6"' \
-          --replace-fail '"libXi.so.6"' '"${lib.getLib libXi}/lib/libXi.so.6"' \
+          --replace-fail '"libXi.so.6"' '"${lib.getLib libxi}/lib/libXi.so.6"' \
           --replace-fail '"libXcursor.so.1"' '"${lib.getLib libxcursor}/lib/libXcursor.so.1"'
 
         # from RestoreAdditionalProjectSources, which isn't supported by nuget-to-json
diff --git a/pkgs/by-name/az/azpainter/package.nix b/pkgs/by-name/az/azpainter/package.nix
index da3094160309..585f0d2e0f06 100644
--- a/pkgs/by-name/az/azpainter/package.nix
+++ b/pkgs/by-name/az/azpainter/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   freetype,
   fontconfig,
   libjpeg,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxext
-    libXi
+    libxi
     freetype
     fontconfig
     libjpeg
diff --git a/pkgs/by-name/be/bepass/package.nix b/pkgs/by-name/be/bepass/package.nix
index 34cdbc1aa151..53c4e136aa97 100644
--- a/pkgs/by-name/be/bepass/package.nix
+++ b/pkgs/by-name/be/bepass/package.nix
@@ -10,7 +10,7 @@
   libXrandr,
   libxinerama,
   xinput,
-  libXi,
+  libxi,
   libXxf86vm,
 }:
 buildGoModule rec {
@@ -37,7 +37,7 @@ buildGoModule rec {
     libxcursor
     libXrandr
     libxinerama
-    libXi
+    libxi
     xinput
     libXxf86vm
   ];
diff --git a/pkgs/by-name/bl/blender/package.nix b/pkgs/by-name/bl/blender/package.nix
index 071d30213483..5934a3692782 100644
--- a/pkgs/by-name/bl/blender/package.nix
+++ b/pkgs/by-name/bl/blender/package.nix
@@ -30,7 +30,7 @@
   libGLU,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXrender,
   libXxf86vm,
   libdecor,
@@ -282,7 +282,7 @@ stdenv'.mkDerivation (finalAttrs: {
         libGLU
         libx11
         libxext
-        libXi
+        libxi
         libXrender
         libXxf86vm
         openal
diff --git a/pkgs/by-name/bo/boinc/package.nix b/pkgs/by-name/bo/boinc/package.nix
index 644e0bad5369..659d91c3bddd 100644
--- a/pkgs/by-name/bo/boinc/package.nix
+++ b/pkgs/by-name/bo/boinc/package.nix
@@ -10,7 +10,7 @@
   libGLU,
   libGL,
   libXmu,
-  libXi,
+  libxi,
   libglut,
   libjpeg,
   libtool,
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     libGLU
     libGL
     libXmu
-    libXi
+    libxi
     libglut
     libjpeg
     wxGTK32
diff --git a/pkgs/by-name/bo/bonzomatic/package.nix b/pkgs/by-name/bo/bonzomatic/package.nix
index 0407de609770..3e7a6e7e39dc 100644
--- a/pkgs/by-name/bo/bonzomatic/package.nix
+++ b/pkgs/by-name/bo/bonzomatic/package.nix
@@ -11,7 +11,7 @@
   libxinerama,
   libXrandr,
   xinput,
-  libXi,
+  libxi,
   libxext,
 }:
 
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxinerama
     libXrandr
     xinput
-    libXi
+    libxi
     libxext
   ];
 
diff --git a/pkgs/by-name/bo/box2d/package.nix b/pkgs/by-name/bo/box2d/package.nix
index 69c9ae68d4e9..c44160067b15 100644
--- a/pkgs/by-name/bo/box2d/package.nix
+++ b/pkgs/by-name/bo/box2d/package.nix
@@ -15,7 +15,7 @@
   libGLU,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libglut,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libx11
     libxcursor
-    libXi
+    libxi
     libxinerama
     libXrandr
     libglut
diff --git a/pkgs/by-name/bo/box2d_2/package.nix b/pkgs/by-name/bo/box2d_2/package.nix
index 878be659a2b2..0e5c2c3436fa 100644
--- a/pkgs/by-name/bo/box2d_2/package.nix
+++ b/pkgs/by-name/bo/box2d_2/package.nix
@@ -12,7 +12,7 @@
   libGLU,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libglut,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libx11
     libxcursor
-    libXi
+    libxi
     libxinerama
     libXrandr
     libglut
diff --git a/pkgs/by-name/br/brave/make-brave.nix b/pkgs/by-name/br/brave/make-brave.nix
index 8d8285a3c745..1129cf8fa353 100644
--- a/pkgs/by-name/br/brave/make-brave.nix
+++ b/pkgs/by-name/br/brave/make-brave.nix
@@ -28,7 +28,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -119,7 +119,7 @@ let
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libXrender
     libxshmfence
diff --git a/pkgs/by-name/br/brlcad/package.nix b/pkgs/by-name/br/brlcad/package.nix
index 512e5130729e..9b4212bd8d0b 100644
--- a/pkgs/by-name/br/brlcad/package.nix
+++ b/pkgs/by-name/br/brlcad/package.nix
@@ -6,7 +6,7 @@
   cmake,
   fontconfig,
   libx11,
-  libXi,
+  libxi,
   freetype,
   libgbm,
 }:
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     fontconfig
     libx11
-    libXi
+    libxi
     freetype
     libgbm
   ];
diff --git a/pkgs/by-name/ch/chipmunk/package.nix b/pkgs/by-name/ch/chipmunk/package.nix
index 6fb68da850fb..cd0c388155f3 100644
--- a/pkgs/by-name/ch/chipmunk/package.nix
+++ b/pkgs/by-name/ch/chipmunk/package.nix
@@ -10,7 +10,7 @@
   glew,
   libx11,
   xorgproto,
-  libXi,
+  libxi,
   libXmu,
   fetchpatch,
   libXrandr,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     glew
     libx11
     xorgproto
-    libXi
+    libxi
     libXmu
     libXrandr
   ];
diff --git a/pkgs/by-name/ch/chiptrack/package.nix b/pkgs/by-name/ch/chiptrack/package.nix
index 3ce5d0137325..ea7fcde1de84 100644
--- a/pkgs/by-name/ch/chiptrack/package.nix
+++ b/pkgs/by-name/ch/chiptrack/package.nix
@@ -21,7 +21,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   makeWrapper,
   ninja,
@@ -118,7 +118,7 @@ rustPlatform.buildRustPackage.override { stdenv = clangStdenv; } rec {
             libxcursor
             libxext
             libXrandr
-            libXi
+            libxi
             wayland
           ]
         )
diff --git a/pkgs/by-name/ci/cinelerra/package.nix b/pkgs/by-name/ci/cinelerra/package.nix
index b6f1f9d1fc39..e6139855351a 100644
--- a/pkgs/by-name/ci/cinelerra/package.nix
+++ b/pkgs/by-name/ci/cinelerra/package.nix
@@ -28,7 +28,7 @@
   libxext,
   libXxf86vm,
   libXv,
-  libXi,
+  libxi,
   libx11,
   libxft,
   xorgproto,
@@ -99,7 +99,7 @@ stdenv.mkDerivation {
     libxext
     libXxf86vm
     libXv
-    libXi
+    libxi
     libx11
     libxft
     xorgproto
diff --git a/pkgs/by-name/ci/cinnamon-control-center/package.nix b/pkgs/by-name/ci/cinnamon-control-center/package.nix
index fc64851c586c..6bb69dd84c82 100644
--- a/pkgs/by-name/ci/cinnamon-control-center/package.nix
+++ b/pkgs/by-name/ci/cinnamon-control-center/package.nix
@@ -18,7 +18,7 @@
   libwacom,
   wrapGAppsHook3,
   libnma,
-  libXi,
+  libxi,
   modemmanager,
   xorgproto,
   meson,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libwacom
     networkmanager
     libnma
-    libXi
+    libxi
     modemmanager
     xorgproto
     upower
diff --git a/pkgs/by-name/cl/classicube/package.nix b/pkgs/by-name/cl/classicube/package.nix
index 4a963ba3b276..4076d261d389 100644
--- a/pkgs/by-name/cl/classicube/package.nix
+++ b/pkgs/by-name/cl/classicube/package.nix
@@ -7,7 +7,7 @@
   makeDesktopItem,
   copyDesktopItems,
   libx11,
-  libXi,
+  libxi,
   libGL,
   curl,
   openal,
@@ -75,7 +75,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXi
+    libxi
     libGL
     curl
     openal
diff --git a/pkgs/by-name/cl/clipqr/package.nix b/pkgs/by-name/cl/clipqr/package.nix
index 507e34c7377a..ede717885203 100644
--- a/pkgs/by-name/cl/clipqr/package.nix
+++ b/pkgs/by-name/cl/clipqr/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXxf86vm,
@@ -40,7 +40,7 @@ buildGoModule rec {
     libx11
     libxcursor
     libxext
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXxf86vm
diff --git a/pkgs/by-name/cl/clonehero/package.nix b/pkgs/by-name/cl/clonehero/package.nix
index e7988c2e8932..425be8cb30fb 100644
--- a/pkgs/by-name/cl/clonehero/package.nix
+++ b/pkgs/by-name/cl/clonehero/package.nix
@@ -10,7 +10,7 @@
   libGL,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libxkbcommon,
   libXrandr,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libxcursor
     libxext
-    libXi
+    libxi
     libxinerama
     libxkbcommon
     libXrandr
diff --git a/pkgs/by-name/cl/clutter/package.nix b/pkgs/by-name/cl/clutter/package.nix
index 1fd2f097132c..1c2c1ed2876f 100644
--- a/pkgs/by-name/cl/clutter/package.nix
+++ b/pkgs/by-name/cl/clutter/package.nix
@@ -10,7 +10,7 @@
   libxfixes,
   libxdamage,
   libxcomposite,
-  libXi,
+  libxi,
   libxcb,
   cogl,
   pango,
@@ -61,7 +61,7 @@ stdenv.mkDerivation {
     libxfixes
     libxdamage
     libxcomposite
-    libXi
+    libxi
     libxcb
     libinput
     libgudev
diff --git a/pkgs/by-name/da/daggerfall-unity/package.nix b/pkgs/by-name/da/daggerfall-unity/package.nix
index db7903e01906..0a08294e8c87 100644
--- a/pkgs/by-name/da/daggerfall-unity/package.nix
+++ b/pkgs/by-name/da/daggerfall-unity/package.nix
@@ -8,7 +8,7 @@
   libGL,
   libXScrnSaver,
   libxcursor,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXxf86vm,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libXScrnSaver
     libxcursor
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXxf86vm
diff --git a/pkgs/by-name/da/darktile/package.nix b/pkgs/by-name/da/darktile/package.nix
index cd2c650a398f..eb03224df9eb 100644
--- a/pkgs/by-name/da/darktile/package.nix
+++ b/pkgs/by-name/da/darktile/package.nix
@@ -6,7 +6,7 @@
   libxcursor,
   libXrandr,
   libxinerama,
-  libXi,
+  libxi,
   libxext,
   libXxf86vm,
   libGL,
@@ -34,7 +34,7 @@ buildGoModule rec {
     libxcursor
     libXrandr
     libxinerama
-    libXi
+    libxi
     libxext
     libXxf86vm
     libGL
diff --git a/pkgs/by-name/de/deadpixi-sam-unstable/package.nix b/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
index e6139cade224..2fa162340ee2 100644
--- a/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
+++ b/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   freetype,
   libx11,
-  libXi,
+  libxi,
   libXt,
   libxft,
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
   makeFlags = [ "DESTDIR=$(out)" ];
   buildInputs = [
     libx11
-    libXi
+    libxi
     libXt
     libxft
   ];
diff --git a/pkgs/by-name/de/deskflow/package.nix b/pkgs/by-name/de/deskflow/package.nix
index f58e1c76d674..ac6fad358838 100644
--- a/pkgs/by-name/de/deskflow/package.nix
+++ b/pkgs/by-name/de/deskflow/package.nix
@@ -12,7 +12,7 @@
   libxkbfile,
   libXtst,
   libxinerama,
-  libXi,
+  libxi,
   libXrandr,
   libxkbcommon,
   pugixml,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxkbfile
     libxinerama
-    libXi
+    libxi
     libXrandr
     libXtst
     libxkbcommon
diff --git a/pkgs/by-name/ea/easyrpg-player/package.nix b/pkgs/by-name/ea/easyrpg-player/package.nix
index 16c96160224c..b842b2ba0e50 100644
--- a/pkgs/by-name/ea/easyrpg-player/package.nix
+++ b/pkgs/by-name/ea/easyrpg-player/package.nix
@@ -22,7 +22,7 @@
   libvorbis,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libxmp,
   libXrandr,
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     libxcursor
     libxext
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXScrnSaver
diff --git a/pkgs/by-name/em/emulsion/package.nix b/pkgs/by-name/em/emulsion/package.nix
index 2ad98596e347..d1283a16c706 100644
--- a/pkgs/by-name/em/emulsion/package.nix
+++ b/pkgs/by-name/em/emulsion/package.nix
@@ -10,7 +10,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libXrandr,
   libXxf86vm,
   libxcb,
@@ -22,7 +22,7 @@ let
     libGL
     libx11
     libxcursor
-    libXi
+    libxi
     libXrandr
     libXxf86vm
     libxcb
diff --git a/pkgs/by-name/es/espanso/package.nix b/pkgs/by-name/es/espanso/package.nix
index 5bda9dc369a4..7c694518394a 100644
--- a/pkgs/by-name/es/espanso/package.nix
+++ b/pkgs/by-name/es/espanso/package.nix
@@ -8,7 +8,7 @@
   dbus,
   libx11,
   libxcb,
-  libXi,
+  libxi,
   libXtst,
   libnotify,
   libxkbcommon,
@@ -82,7 +82,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     wl-clipboard
   ]
   ++ lib.optionals x11Support [
-    libXi
+    libxi
     libXtst
     libx11
     libxcb
diff --git a/pkgs/by-name/ex/extremetuxracer/package.nix b/pkgs/by-name/ex/extremetuxracer/package.nix
index 5fd3c1af1e4c..f281a820726b 100644
--- a/pkgs/by-name/ex/extremetuxracer/package.nix
+++ b/pkgs/by-name/ex/extremetuxracer/package.nix
@@ -10,7 +10,7 @@
   libglut,
   freetype,
   sfml_2,
-  libXi,
+  libxi,
   libXmu,
   libxext,
   libXt,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libglut
     freetype
     sfml_2
-    libXi
+    libxi
     libXmu
     libxext
     libXt
diff --git a/pkgs/by-name/fa/factorio/package.nix b/pkgs/by-name/fa/factorio/package.nix
index 018fb70d993f..83b4f5d3de25 100644
--- a/pkgs/by-name/fa/factorio/package.nix
+++ b/pkgs/by-name/fa/factorio/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libpulseaudio,
@@ -247,7 +247,7 @@ let
         libx11
         libxcursor
         libxext
-        libXi
+        libxi
         libxinerama
         libXrandr
         libpulseaudio
diff --git a/pkgs/by-name/fe/feishu/package.nix b/pkgs/by-name/fe/feishu/package.nix
index a449ca2f7cc8..a8a218bdf710 100644
--- a/pkgs/by-name/fe/feishu/package.nix
+++ b/pkgs/by-name/fe/feishu/package.nix
@@ -27,7 +27,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -102,7 +102,7 @@ let
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libXrender
     libXtst
diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index 9fc36f07778d..f6e803b3b1e3 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -16,7 +16,7 @@
   libx11,
   xorgproto,
   libxext,
-  libXi,
+  libxi,
   libXmu,
   libXt,
   simgear,
@@ -85,7 +85,7 @@ stdenv.mkDerivation rec {
     libx11
     xorgproto
     libxext
-    libXi
+    libxi
     libXmu
     libXt
     (simgear.override { openscenegraph = openscenegraph; })
diff --git a/pkgs/by-name/fo/foxotron/package.nix b/pkgs/by-name/fo/foxotron/package.nix
index 7d4ff8702b16..a333e9214ca8 100644
--- a/pkgs/by-name/fo/foxotron/package.nix
+++ b/pkgs/by-name/fo/foxotron/package.nix
@@ -12,7 +12,7 @@
   libXrandr,
   libxinerama,
   libxcursor,
-  libXi,
+  libxi,
   libxext,
   libGLU,
   alsa-lib,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     libxinerama
     libxcursor
-    libXi
+    libxi
     libxext
     alsa-lib
     fontconfig
diff --git a/pkgs/by-name/fr/freeglut/package.nix b/pkgs/by-name/fr/freeglut/package.nix
index 84f48f3f2f1f..3a29fcf0a770 100644
--- a/pkgs/by-name/fr/freeglut/package.nix
+++ b/pkgs/by-name/fr/freeglut/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libice,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   libXxf86vm,
   libGLX,
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libice
     libxext
-    libXi
+    libxi
     libXrandr
     libXxf86vm
     libGLU
diff --git a/pkgs/by-name/fr/freenect/package.nix b/pkgs/by-name/fr/freenect/package.nix
index 437aa1f39da1..c72af1226664 100644
--- a/pkgs/by-name/fr/freenect/package.nix
+++ b/pkgs/by-name/fr/freenect/package.nix
@@ -8,7 +8,7 @@
   libglut,
   libGLU,
   libGL,
-  libXi,
+  libxi,
   libXmu,
 }:
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
     libglut
     libGLU
     libGL
-    libXi
+    libxi
     libXmu
   ];
 
diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 0dcdee9dc482..64e59122d0cb 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -24,7 +24,7 @@
   libxdamage,
   libxdmcp,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -122,7 +122,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libxdmcp
     libxext
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/fv/fvwm3/package.nix b/pkgs/by-name/fv/fvwm3/package.nix
index 26c87cd68843..26044c18dcf1 100644
--- a/pkgs/by-name/fv/fvwm3/package.nix
+++ b/pkgs/by-name/fv/fvwm3/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libxcursor,
   libxft,
-  libXi,
+  libxi,
   libxinerama,
   libXpm,
   libXrandr,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxft
-    libXi
+    libxi
     libxinerama
     libXpm
     libXrandr
diff --git a/pkgs/by-name/fy/fyne/package.nix b/pkgs/by-name/fy/fyne/package.nix
index 77257bc426ae..8d1382cdd1ea 100644
--- a/pkgs/by-name/fy/fyne/package.nix
+++ b/pkgs/by-name/fy/fyne/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxcursor,
   libxinerama,
-  libXi,
+  libxi,
   libXrandr,
   libXxf86vm,
   pkg-config,
@@ -35,7 +35,7 @@ buildGoModule rec {
     libx11
     libxcursor
     libxinerama
-    libXi
+    libxi
     libXrandr
     libXxf86vm
   ];
diff --git a/pkgs/by-name/gc/gcs/package.nix b/pkgs/by-name/gc/gcs/package.nix
index 541bd2da8b62..8eab1bae048d 100644
--- a/pkgs/by-name/gc/gcs/package.nix
+++ b/pkgs/by-name/gc/gcs/package.nix
@@ -10,7 +10,7 @@
   libxcursor,
   libXrandr,
   libxinerama,
-  libXi,
+  libxi,
   libXxf86vm,
   mupdf,
   fontconfig,
@@ -46,7 +46,7 @@ buildGoModule rec {
     libxcursor
     libXrandr
     libxinerama
-    libXi
+    libxi
     libXxf86vm
     fontconfig
     freetype
diff --git a/pkgs/by-name/ge/genymotion/package.nix b/pkgs/by-name/ge/genymotion/package.nix
index 5e8f24ed50a1..2b012a017140 100644
--- a/pkgs/by-name/ge/genymotion/package.nix
+++ b/pkgs/by-name/ge/genymotion/package.nix
@@ -21,7 +21,7 @@
   pixman,
   # For glewinfo
   libXmu,
-  libXi,
+  libxi,
   libxext,
 }:
 
@@ -33,7 +33,7 @@ let
     libx11
     libxkbcommon
     libXmu
-    libXi
+    libxi
     libxext
     libGL
     libXrender
diff --git a/pkgs/by-name/gi/gitkraken/package.nix b/pkgs/by-name/gi/gitkraken/package.nix
index db6e953e4c7a..bb156277a1e9 100644
--- a/pkgs/by-name/gi/gitkraken/package.nix
+++ b/pkgs/by-name/gi/gitkraken/package.nix
@@ -33,7 +33,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -113,7 +113,7 @@ let
       libx11
       libxext
       libxcursor
-      libXi
+      libxi
       libxcb
       glib
       libXScrnSaver
diff --git a/pkgs/by-name/gl/glamoroustoolkit/package.nix b/pkgs/by-name/gl/glamoroustoolkit/package.nix
index 1cb619a36003..f7410c68d020 100644
--- a/pkgs/by-name/gl/glamoroustoolkit/package.nix
+++ b/pkgs/by-name/gl/glamoroustoolkit/package.nix
@@ -14,7 +14,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libxkbcommon,
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
         libx11
         libxcursor
         libxext
-        libXi
+        libxi
         libXrandr
         libXrender
         libxkbcommon
diff --git a/pkgs/by-name/gl/gle/package.nix b/pkgs/by-name/gl/gle/package.nix
index eed8f87bcb2a..5994eaa1fa4a 100644
--- a/pkgs/by-name/gl/gle/package.nix
+++ b/pkgs/by-name/gl/gle/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libXt,
   libXmu,
-  libXi,
+  libxi,
   libxext,
   libGL,
   libGLU,
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
     libx11
     libXt
     libXmu
-    libXi
+    libxi
     libxext
   ];
 
diff --git a/pkgs/by-name/gl/glew/package.nix b/pkgs/by-name/gl/glew/package.nix
index 2d8751fd64d6..834b6f739755 100644
--- a/pkgs/by-name/gl/glew/package.nix
+++ b/pkgs/by-name/gl/glew/package.nix
@@ -6,7 +6,7 @@
   cmake,
   libGLU,
   libXmu,
-  libXi,
+  libxi,
   libxext,
   enableEGL ? (!stdenv.hostPlatform.isDarwin),
   testers,
@@ -52,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [ cmake ];
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libXmu
-    libXi
+    libxi
     libxext
   ];
   propagatedBuildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ libGLU ]; # GL/glew.h includes GL/glu.h
diff --git a/pkgs/by-name/gl/glew_1_10/package.nix b/pkgs/by-name/gl/glew_1_10/package.nix
index 72fe881ac853..5f768ef4c161 100644
--- a/pkgs/by-name/gl/glew_1_10/package.nix
+++ b/pkgs/by-name/gl/glew_1_10/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libGLU,
   libXmu,
-  libXi,
+  libxi,
   libxext,
   testers,
   mesa,
@@ -21,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libXmu
-    libXi
+    libxi
     libxext
   ];
   propagatedBuildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ libGLU ]; # GL/glew.h includes GL/glu.h
diff --git a/pkgs/by-name/gl/glfw3/package.nix b/pkgs/by-name/gl/glfw3/package.nix
index c6a28aeddf1d..48b7022b3993 100644
--- a/pkgs/by-name/gl/glfw3/package.nix
+++ b/pkgs/by-name/gl/glfw3/package.nix
@@ -10,7 +10,7 @@
   libxinerama,
   libxcursor,
   libx11,
-  libXi,
+  libxi,
   libxext,
   libXxf86vm,
   fixDarwinDylibNames,
@@ -64,7 +64,7 @@ stdenv.mkDerivation {
     libXrandr
     libxinerama
     libxcursor
-    libXi
+    libxi
     libxext
     libXxf86vm
   ];
diff --git a/pkgs/by-name/gl/glslviewer/package.nix b/pkgs/by-name/gl/glslviewer/package.nix
index a7bfc5bda895..a023db74d3af 100644
--- a/pkgs/by-name/gl/glslviewer/package.nix
+++ b/pkgs/by-name/gl/glslviewer/package.nix
@@ -9,7 +9,7 @@
   libXrandr,
   libxinerama,
   libxcursor,
-  libXi,
+  libxi,
   libxext,
   libGLU,
   ffmpeg_7,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     libxinerama
     libxcursor
-    libXi
+    libxi
     libxext
     libGLU
     ncurses
diff --git a/pkgs/by-name/gl/glui/package.nix b/pkgs/by-name/gl/glui/package.nix
index b1230061975b..d9aa93257dda 100644
--- a/pkgs/by-name/gl/glui/package.nix
+++ b/pkgs/by-name/gl/glui/package.nix
@@ -7,7 +7,7 @@
   libGLU,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXmu,
 }:
 
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXmu
     libxext
     libx11
-    libXi
+    libxi
   ];
 
   installPhase = ''
diff --git a/pkgs/by-name/gn/gnome-shell/package.nix b/pkgs/by-name/gn/gnome-shell/package.nix
index 03ee33c0d7c0..4c1debd66865 100644
--- a/pkgs/by-name/gn/gnome-shell/package.nix
+++ b/pkgs/by-name/gn/gnome-shell/package.nix
@@ -61,7 +61,7 @@
   lcms2,
   libgbm,
   libGL,
-  libXi,
+  libxi,
   libx11,
   libxkbcommon,
   libsoup_3,
@@ -168,7 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
     lcms2 # required by mutter-clutter
     libgbm
     libGL # for egl, required by mutter-clutter
-    libXi # required by libmutter
+    libxi # required by libmutter
     libx11
     libxkbcommon
     libsoup_3
diff --git a/pkgs/by-name/go/google-chrome/package.nix b/pkgs/by-name/go/google-chrome/package.nix
index 76ff3d5ff276..da0a7e45e3a7 100644
--- a/pkgs/by-name/go/google-chrome/package.nix
+++ b/pkgs/by-name/go/google-chrome/package.nix
@@ -32,7 +32,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libxkbcommon,
   libXrandr,
   libXrender,
@@ -142,7 +142,7 @@ let
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libxkbcommon
     libXrandr
     libXrender
diff --git a/pkgs/by-name/go/gopher64/package.nix b/pkgs/by-name/go/gopher64/package.nix
index a95a7bd0882f..77353e284318 100644
--- a/pkgs/by-name/go/gopher64/package.nix
+++ b/pkgs/by-name/go/gopher64/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcursor,
   libxkbcommon,
-  libXi,
+  libxi,
   moltenvk,
   sdl3,
   wayland,
@@ -79,7 +79,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     # for X11
     libx11
     libxcursor
-    libXi
+    libxi
 
     # for wayland
     wayland
diff --git a/pkgs/by-name/go/gossip/package.nix b/pkgs/by-name/go/gossip/package.nix
index 5d37a9a13bf6..b4be0164798c 100644
--- a/pkgs/by-name/go/gossip/package.nix
+++ b/pkgs/by-name/go/gossip/package.nix
@@ -20,7 +20,7 @@
   libx11,
   libxcb,
   libxcursor,
-  libXi,
+  libxi,
   libXrandr,
 }:
 
@@ -70,7 +70,7 @@ rustPlatform.buildRustPackage rec {
     libx11
     libxcb
     libxcursor
-    libXi
+    libxi
     libXrandr
   ];
 
diff --git a/pkgs/by-name/gp/gpu-screen-recorder/package.nix b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
index e94b91ec3a60..0905a25f65ea 100644
--- a/pkgs/by-name/gp/gpu-screen-recorder/package.nix
+++ b/pkgs/by-name/gp/gpu-screen-recorder/package.nix
@@ -19,7 +19,7 @@
   libva,
   libglvnd,
   libxdamage,
-  libXi,
+  libxi,
   libXrandr,
   libxfixes,
   wrapperDir ? "/run/wrappers/bin",
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     libdrm
     libva
     libxdamage
-    libXi
+    libxi
     libXrandr
     libxfixes
   ];
diff --git a/pkgs/by-name/gp/gpustat/package.nix b/pkgs/by-name/gp/gpustat/package.nix
index 1c21ee37dbbe..b297fccacd28 100644
--- a/pkgs/by-name/gp/gpustat/package.nix
+++ b/pkgs/by-name/gp/gpustat/package.nix
@@ -7,7 +7,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libXrandr,
   cmake,
   libxkbcommon,
@@ -39,7 +39,7 @@ rustPlatform.buildRustPackage rec {
     libGL
     libx11
     libxcursor
-    libXi
+    libxi
     libXrandr
     libxkbcommon
     wayland
diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
index 7d531176d3a9..112ab5dc6e98 100644
--- a/pkgs/by-name/gt/gtk2/package.nix
+++ b/pkgs/by-name/gt/gtk2/package.nix
@@ -15,7 +15,7 @@
   libxcomposite,
   libxcursor,
   libxdamage,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -91,7 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals (stdenv.hostPlatform.isLinux || stdenv.hostPlatform.isDarwin) [
     libxcomposite
     libxcursor
-    libXi
+    libxi
     libXrandr
     libXrender
   ]
diff --git a/pkgs/by-name/hu/hugin/package.nix b/pkgs/by-name/hu/hugin/package.nix
index 89e039eba6f4..d2470c3da3c3 100644
--- a/pkgs/by-name/hu/hugin/package.nix
+++ b/pkgs/by-name/hu/hugin/package.nix
@@ -20,7 +20,7 @@
   libpng,
   libtiff,
   libx11,
-  libXi,
+  libxi,
   libXmu,
   libGLU,
   libGL,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libtiff
     libx11
-    libXi
+    libxi
     libXmu
     libGLU
     libGL
diff --git a/pkgs/by-name/hy/hyper/package.nix b/pkgs/by-name/hy/hyper/package.nix
index cb82cb1aefa8..512222e8781d 100644
--- a/pkgs/by-name/hy/hyper/package.nix
+++ b/pkgs/by-name/hy/hyper/package.nix
@@ -12,7 +12,7 @@
   freetype,
   fontconfig,
   dbus,
-  libXi,
+  libxi,
   libxcursor,
   libxdamage,
   libXrandr,
@@ -52,7 +52,7 @@ let
     freetype
     fontconfig
     dbus
-    libXi
+    libxi
     libxcursor
     libxdamage
     libXrandr
diff --git a/pkgs/by-name/hy/hyperspeedcube/package.nix b/pkgs/by-name/hy/hyperspeedcube/package.nix
index 0df752c29360..9e6e6f2c3828 100644
--- a/pkgs/by-name/hy/hyperspeedcube/package.nix
+++ b/pkgs/by-name/hy/hyperspeedcube/package.nix
@@ -17,7 +17,7 @@
   libx11,
   libxcb,
   libxcursor,
-  libXi,
+  libxi,
   libxkbcommon,
   libXrandr,
   makeWrapper,
@@ -88,7 +88,7 @@ rustPlatform.buildRustPackage rec {
     # WINIT_UNIX_BACKEND=x11
     libxcursor
     libXrandr
-    libXi
+    libxi
     libx11
 
     vulkan-headers
diff --git a/pkgs/by-name/ic/icesl/package.nix b/pkgs/by-name/ic/icesl/package.nix
index 152881e22c37..f4d4e0a9d2fa 100644
--- a/pkgs/by-name/ic/icesl/package.nix
+++ b/pkgs/by-name/ic/icesl/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
   libglut,
   libXmu,
-  libXi,
+  libxi,
   libx11,
   libice,
   libGLU,
@@ -22,7 +22,7 @@
 let
   lpath = lib.makeLibraryPath [
     libXmu
-    libXi
+    libxi
     libx11
     libglut
     libice
diff --git a/pkgs/by-name/im/imwheel/package.nix b/pkgs/by-name/im/imwheel/package.nix
index 10418ac8a57d..8f75082f28ee 100644
--- a/pkgs/by-name/im/imwheel/package.nix
+++ b/pkgs/by-name/im/imwheel/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXmu,
   libXt,
   libXtst,
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxext
-    libXi
+    libxi
     libXmu
     libXt
     libXtst
diff --git a/pkgs/by-name/ji/jitsi-meet-electron/package.nix b/pkgs/by-name/ji/jitsi-meet-electron/package.nix
index bb9ab466f7ef..5859102cec40 100644
--- a/pkgs/by-name/ji/jitsi-meet-electron/package.nix
+++ b/pkgs/by-name/ji/jitsi-meet-electron/package.nix
@@ -8,7 +8,7 @@
   makeWrapper,
   libpng,
   libx11,
-  libXi,
+  libxi,
   libXtst,
   zlib,
   electron,
@@ -36,7 +36,7 @@ buildNpmPackage rec {
   buildInputs = lib.optionals stdenv.hostPlatform.isLinux [
     libpng
     libx11
-    libXi
+    libxi
     libXtst
     zlib
   ];
diff --git a/pkgs/by-name/ka/kando/package.nix b/pkgs/by-name/ka/kando/package.nix
index 37caa8678b5b..7e1fed14bfe9 100644
--- a/pkgs/by-name/ka/kando/package.nix
+++ b/pkgs/by-name/ka/kando/package.nix
@@ -17,7 +17,7 @@
   libxkbcommon,
   libx11,
   libXtst,
-  libXi,
+  libxi,
   wayland,
 }:
 
@@ -55,7 +55,7 @@ buildNpmPackage.override { inherit nodejs; } rec {
     libxkbcommon
     libx11
     libXtst
-    libXi
+    libxi
     wayland
   ];
 
diff --git a/pkgs/by-name/ka/katawa-shoujo/package.nix b/pkgs/by-name/ka/katawa-shoujo/package.nix
index bd6983b525e1..f669d589d874 100644
--- a/pkgs/by-name/ka/katawa-shoujo/package.nix
+++ b/pkgs/by-name/ka/katawa-shoujo/package.nix
@@ -17,7 +17,7 @@
   libpng12,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXmu,
   runtimeShell,
   SDL_compat,
@@ -82,7 +82,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libxext
-    libXi
+    libxi
     libXmu
     libGL
     libGLU
diff --git a/pkgs/by-name/ke/keepassxc/package.nix b/pkgs/by-name/ke/keepassxc/package.nix
index 7e839cfc5d01..c311424b2ca3 100644
--- a/pkgs/by-name/ke/keepassxc/package.nix
+++ b/pkgs/by-name/ke/keepassxc/package.nix
@@ -10,7 +10,7 @@
   botan3,
   curl,
   darwinMinVersionHook,
-  libXi,
+  libxi,
   libXtst,
   libargon2,
   libusb1,
@@ -140,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     botan3
     curl
-    libXi
+    libxi
     libXtst
     libargon2
     libsForQt5.qtbase
diff --git a/pkgs/by-name/ke/keyleds/package.nix b/pkgs/by-name/ke/keyleds/package.nix
index 6c8f1ea00311..f330f549b258 100644
--- a/pkgs/by-name/ke/keyleds/package.nix
+++ b/pkgs/by-name/ke/keyleds/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   libuv,
   libx11,
-  libXi,
+  libxi,
   libyaml,
   luajit,
   udev,
@@ -45,7 +45,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libuv
     libx11
-    libXi
+    libxi
     libyaml
     luajit
     udev
diff --git a/pkgs/by-name/ke/keym/package.nix b/pkgs/by-name/ke/keym/package.nix
index d7f383bcc93c..604d6208e2c6 100644
--- a/pkgs/by-name/ke/keym/package.nix
+++ b/pkgs/by-name/ke/keym/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libx11,
   libXtst,
-  libXi,
+  libxi,
 }:
 
 stdenv.mkDerivation {
@@ -21,7 +21,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libx11
     libXtst
-    libXi
+    libxi
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/ke/keynav/package.nix b/pkgs/by-name/ke/keynav/package.nix
index ece20451c09d..5ca1f3f4733e 100644
--- a/pkgs/by-name/ke/keynav/package.nix
+++ b/pkgs/by-name/ke/keynav/package.nix
@@ -6,7 +6,7 @@
   libx11,
   xorgproto,
   libXtst,
-  libXi,
+  libxi,
   libxext,
   libxinerama,
   libXrandr,
@@ -34,7 +34,7 @@ stdenv.mkDerivation {
     libx11
     xorgproto
     libXtst
-    libXi
+    libxi
     libxext
     libxinerama
     libXrandr
diff --git a/pkgs/by-name/ki/kitty/package.nix b/pkgs/by-name/ki/kitty/package.nix
index eb1152003c51..f8d9a461f132 100644
--- a/pkgs/by-name/ki/kitty/package.nix
+++ b/pkgs/by-name/ki/kitty/package.nix
@@ -16,7 +16,7 @@
   libxinerama,
   libxcursor,
   libxkbcommon,
-  libXi,
+  libxi,
   libxext,
   wayland-protocols,
   wayland,
@@ -92,7 +92,7 @@ buildPythonApplication rec {
     libxinerama
     libxcursor
     libxkbcommon
-    libXi
+    libxi
     libxext
     wayland-protocols
     wayland
diff --git a/pkgs/by-name/ko/kodelife/package.nix b/pkgs/by-name/ko/kodelife/package.nix
index cd8f98c6c616..52c27346048c 100644
--- a/pkgs/by-name/ko/kodelife/package.nix
+++ b/pkgs/by-name/ko/kodelife/package.nix
@@ -13,7 +13,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -30,7 +30,7 @@ let
     libx11
     libxcursor
     libxext
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/ks/ksuperkey/package.nix b/pkgs/by-name/ks/ksuperkey/package.nix
index 5a4efc05298c..a0d240c6af2d 100644
--- a/pkgs/by-name/ks/ksuperkey/package.nix
+++ b/pkgs/by-name/ks/ksuperkey/package.nix
@@ -6,7 +6,7 @@
   libXtst,
   pkg-config,
   xorgproto,
-  libXi,
+  libxi,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXtst
     xorgproto
-    libXi
+    libxi
   ];
 
   meta = {
diff --git a/pkgs/by-name/li/libfakekey/package.nix b/pkgs/by-name/li/libfakekey/package.nix
index fb7e82943182..bad7e6e5a174 100644
--- a/pkgs/by-name/li/libfakekey/package.nix
+++ b/pkgs/by-name/li/libfakekey/package.nix
@@ -6,7 +6,7 @@
   autoconf,
   libtool,
   libx11,
-  libXi,
+  libxi,
   libXtst,
   pkg-config,
   xorgproto,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXi
+    libxi
     libXtst
     xorgproto
   ];
diff --git a/pkgs/by-name/lo/looking-glass-client/package.nix b/pkgs/by-name/lo/looking-glass-client/package.nix
index 7722ad7d788b..5479b58ae71f 100644
--- a/pkgs/by-name/lo/looking-glass-client/package.nix
+++ b/pkgs/by-name/lo/looking-glass-client/package.nix
@@ -18,7 +18,7 @@
   libxkbcommon,
   libxext,
   libXrandr,
-  libXi,
+  libxi,
   libXScrnSaver,
   libxinerama,
   libxcursor,
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals xorgSupport [
     libxkbcommon
-    libXi
+    libxi
     libXScrnSaver
     libxinerama
     libxcursor
diff --git a/pkgs/by-name/lo/lorien/package.nix b/pkgs/by-name/lo/lorien/package.nix
index 7aa7554180b2..15f5c3ec0f49 100644
--- a/pkgs/by-name/lo/lorien/package.nix
+++ b/pkgs/by-name/lo/lorien/package.nix
@@ -18,7 +18,7 @@
   libxcursor,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxext
     libxfixes
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/lu/ludusavi/package.nix b/pkgs/by-name/lu/ludusavi/package.nix
index 420ccd134815..02433c8169ac 100644
--- a/pkgs/by-name/lu/ludusavi/package.nix
+++ b/pkgs/by-name/lu/ludusavi/package.nix
@@ -15,7 +15,7 @@
   libx11,
   libxcursor,
   libXrandr,
-  libXi,
+  libxi,
   libxkbcommon,
   vulkan-loader,
   wayland,
@@ -60,7 +60,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libx11
     libxcursor
     libXrandr
-    libXi
+    libxi
     cairo
     pango
     atkmm
@@ -96,7 +96,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         libx11
         libxcursor
         libXrandr
-        libXi
+        libxi
         libxkbcommon
         vulkan-loader
         wayland
diff --git a/pkgs/by-name/ma/marvin/package.nix b/pkgs/by-name/ma/marvin/package.nix
index 8c08ff00f37e..181f1fee8f28 100644
--- a/pkgs/by-name/ma/marvin/package.nix
+++ b/pkgs/by-name/ma/marvin/package.nix
@@ -11,7 +11,7 @@
   openjdk17,
   freetype,
   fontconfig,
-  libXi,
+  libxi,
   libx11,
   libxext,
   libXtst,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     freetype
     fontconfig
-    libXi
+    libxi
     libx11
     libxext
     libXtst
diff --git a/pkgs/by-name/ma/material-maker/package.nix b/pkgs/by-name/ma/material-maker/package.nix
index f7bdc8626a77..a0180caf5f99 100644
--- a/pkgs/by-name/ma/material-maker/package.nix
+++ b/pkgs/by-name/ma/material-maker/package.nix
@@ -9,7 +9,7 @@
   libxcursor,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     libXrender
     libx11
-    libXi
+    libxi
     libxfixes
   ];
 
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 13c98060bd6d..8ec5b2f29539 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -32,7 +32,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libxkbcommon,
   libXrandr,
   libXrender,
@@ -129,7 +129,7 @@ let
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libxkbcommon
     libXrandr
     libXrender
diff --git a/pkgs/by-name/mi/mid2key/package.nix b/pkgs/by-name/mi/mid2key/package.nix
index 88cb11a4913a..2b36252d7e4d 100644
--- a/pkgs/by-name/mi/mid2key/package.nix
+++ b/pkgs/by-name/mi/mid2key/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   alsa-lib,
   libx11,
-  libXi,
+  libxi,
   libXtst,
   xorgproto,
 }:
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     alsa-lib
     libx11
-    libXi
+    libxi
     libXtst
     xorgproto
   ];
diff --git a/pkgs/by-name/mo/mouse-actions/package.nix b/pkgs/by-name/mo/mouse-actions/package.nix
index f8548d3c12fe..9c506da79844 100644
--- a/pkgs/by-name/mo/mouse-actions/package.nix
+++ b/pkgs/by-name/mo/mouse-actions/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
   pkg-config,
   libx11,
-  libXi,
+  libxi,
   libXtst,
   libevdev,
   udevCheckHook,
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage rec {
 
   buildInputs = [
     libx11
-    libXi
+    libxi
     libXtst
     libevdev
   ];
diff --git a/pkgs/by-name/mu/mupdf/package.nix b/pkgs/by-name/mu/mupdf/package.nix
index b6c1f9c075ba..5635bcea3d3a 100644
--- a/pkgs/by-name/mu/mupdf/package.nix
+++ b/pkgs/by-name/mu/mupdf/package.nix
@@ -19,7 +19,7 @@
   enableX11 ? (!stdenv.hostPlatform.isDarwin),
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   enableCurl ? true,
   curl,
@@ -162,7 +162,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals enableX11 [
     libx11
     libxext
-    libXi
+    libxi
     libXrandr
   ]
   ++ lib.optionals enableCurl [
diff --git a/pkgs/by-name/mu/muse-sounds-manager/package.nix b/pkgs/by-name/mu/muse-sounds-manager/package.nix
index 337919c4954a..8c77ba1bb529 100644
--- a/pkgs/by-name/mu/muse-sounds-manager/package.nix
+++ b/pkgs/by-name/mu/muse-sounds-manager/package.nix
@@ -8,7 +8,7 @@
   icu,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   libice,
   libsm,
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     icu
     libx11
     libxext
-    libXi
+    libxi
     libXrandr
     libice
     libsm
diff --git a/pkgs/by-name/mu/mutter/package.nix b/pkgs/by-name/mu/mutter/package.nix
index b9cf86f1afde..3d9358a05521 100644
--- a/pkgs/by-name/mu/mutter/package.nix
+++ b/pkgs/by-name/mu/mutter/package.nix
@@ -25,7 +25,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   xkeyboard_config,
   libxkbcommon,
   libxcb,
@@ -167,7 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     xkeyboard_config
     libxkbcommon
     libxcb
diff --git a/pkgs/by-name/mu/mutter48/package.nix b/pkgs/by-name/mu/mutter48/package.nix
index 4a6de245f9d5..ec2503676c6d 100644
--- a/pkgs/by-name/mu/mutter48/package.nix
+++ b/pkgs/by-name/mu/mutter48/package.nix
@@ -25,7 +25,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXtst,
   libxkbfile,
   xkeyboard_config,
@@ -165,7 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXtst
     libxkbfile
     xkeyboard_config
diff --git a/pkgs/by-name/oc/oculante/package.nix b/pkgs/by-name/oc/oculante/package.nix
index 7bc1f85ab401..675f0effcca4 100644
--- a/pkgs/by-name/oc/oculante/package.nix
+++ b/pkgs/by-name/oc/oculante/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcursor,
   libXrandr,
-  libXi,
+  libxi,
   libGL,
   libxkbcommon,
   wayland,
@@ -53,7 +53,7 @@ rustPlatform.buildRustPackage rec {
     libGL
     libx11
     libxcursor
-    libXi
+    libxi
     libXrandr
     gtk3
     libxkbcommon
diff --git a/pkgs/by-name/oh/oh-my-git/package.nix b/pkgs/by-name/oh/oh-my-git/package.nix
index c50b388fdfbb..cc22251fe297 100644
--- a/pkgs/by-name/oh/oh-my-git/package.nix
+++ b/pkgs/by-name/oh/oh-my-git/package.nix
@@ -15,7 +15,7 @@
   libxcursor,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxext
     libxfixes
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/ol/olvid/package.nix b/pkgs/by-name/ol/olvid/package.nix
index 4d94b46c05de..5f1e93294b6a 100644
--- a/pkgs/by-name/ol/olvid/package.nix
+++ b/pkgs/by-name/ol/olvid/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libXrender,
   libXtst,
-  libXi,
+  libxi,
   freetype,
   alsa-lib,
   jdk21,
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXrender
     libXtst
-    libXi
+    libxi
     freetype
     alsa-lib
   ];
diff --git a/pkgs/by-name/op/open-vm-tools/package.nix b/pkgs/by-name/op/open-vm-tools/package.nix
index 8e2c15cd0515..efa52abc7a2d 100644
--- a/pkgs/by-name/op/open-vm-tools/package.nix
+++ b/pkgs/by-name/op/open-vm-tools/package.nix
@@ -19,7 +19,7 @@
   libx11,
   libxext,
   libxinerama,
-  libXi,
+  libxi,
   libXrender,
   libXrandr,
   libXtst,
@@ -101,7 +101,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxinerama
-    libXi
+    libxi
     libXrender
     libXrandr
     libXtst
diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index 716ed5c3e22a..1b7a098ece01 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -12,7 +12,7 @@
   libGLU,
   libxext,
   libXmu,
-  libXi,
+  libxi,
   vtk,
   withVtk ? false,
 
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
     libGLU
     libxext
     libXmu
-    libXi
+    libxi
     rapidjson
   ]
   ++ lib.optional withVtk vtk;
diff --git a/pkgs/by-name/op/openutau/package.nix b/pkgs/by-name/op/openutau/package.nix
index f4d23ff32d6e..c6cd7004a650 100644
--- a/pkgs/by-name/op/openutau/package.nix
+++ b/pkgs/by-name/op/openutau/package.nix
@@ -8,7 +8,7 @@
   dbus,
   fontconfig,
   portaudio,
-  libXi,
+  libxi,
   copyDesktopItems,
   makeDesktopItem,
 }:
@@ -61,7 +61,7 @@ buildDotnetModule rec {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
     fontconfig
-    libXi
+    libxi
   ];
 
   dotnetInstallFlags = [ "-p:PublishReadyToRun=false" ];
diff --git a/pkgs/by-name/ou/outfly/package.nix b/pkgs/by-name/ou/outfly/package.nix
index f9609747c353..3844efbc6d03 100644
--- a/pkgs/by-name/ou/outfly/package.nix
+++ b/pkgs/by-name/ou/outfly/package.nix
@@ -12,7 +12,7 @@
   libXrandr,
   libxcursor,
   libx11,
-  libXi,
+  libxi,
 }:
 
 rustPlatform.buildRustPackage rec {
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage rec {
   buildInputs = [
     alsa-lib.dev
     libxcursor
-    libXi
+    libxi
     wayland
   ];
 
diff --git a/pkgs/by-name/pi/pixieditor/package.nix b/pkgs/by-name/pi/pixieditor/package.nix
index 5f33e77fcd62..3733269c46b7 100644
--- a/pkgs/by-name/pi/pixieditor/package.nix
+++ b/pkgs/by-name/pi/pixieditor/package.nix
@@ -16,7 +16,7 @@
   libx11,
   libice,
   libsm,
-  libXi,
+  libxi,
   libxcursor,
   libxext,
   libXrandr,
@@ -105,7 +105,7 @@ buildDotnetModule (finalAttrs: {
     libx11
     libice
     libsm
-    libXi
+    libxi
     libxcursor
     libxext
     libXrandr
diff --git a/pkgs/by-name/pl/plank/package.nix b/pkgs/by-name/pl/plank/package.nix
index f3eb76d716a1..f5f528ce2955 100644
--- a/pkgs/by-name/pl/plank/package.nix
+++ b/pkgs/by-name/pl/plank/package.nix
@@ -12,7 +12,7 @@
   libwnck,
   libx11,
   libxfixes,
-  libXi,
+  libxi,
   pango,
   gettext,
   pkg-config,
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     gtk3
     libx11
     libxfixes
-    libXi
+    libxi
     libdbusmenu-gtk3
     libgee
     libwnck
diff --git a/pkgs/by-name/pl/plib/package.nix b/pkgs/by-name/pl/plib/package.nix
index c7a049a625be..fbfd475afcb9 100644
--- a/pkgs/by-name/pl/plib/package.nix
+++ b/pkgs/by-name/pl/plib/package.nix
@@ -7,7 +7,7 @@
   libGL,
   libglut,
   SDL,
-  libXi,
+  libxi,
   libsm,
   libXmu,
   libxext,
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     SDL
 
     # The following libs ought to be propagated build inputs of Mesa.
-    libXi
+    libxi
     libsm
     libXmu
     libxext
diff --git a/pkgs/by-name/po/polar-bookshelf/package.nix b/pkgs/by-name/po/polar-bookshelf/package.nix
index a72d03cf1eea..76f3688857d1 100644
--- a/pkgs/by-name/po/polar-bookshelf/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf/package.nix
@@ -16,7 +16,7 @@
   dbus,
   libx11,
   libxcb,
-  libXi,
+  libxi,
   libxcursor,
   libxdamage,
   libXrandr,
@@ -66,7 +66,7 @@ stdenv.mkDerivation rec {
     dbus
     libx11
     libxcb
-    libXi
+    libxi
     libxcursor
     libxdamage
     libXrandr
diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index 6a28a45d9310..0c326f16f500 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -25,7 +25,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -69,7 +69,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libXrender
     libXtst
diff --git a/pkgs/by-name/po/postman/linux.nix b/pkgs/by-name/po/postman/linux.nix
index 8ca7c81c5a43..f8b0933b81ec 100644
--- a/pkgs/by-name/po/postman/linux.nix
+++ b/pkgs/by-name/po/postman/linux.nix
@@ -23,7 +23,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXScrnSaver,
@@ -131,7 +131,7 @@ stdenv.mkDerivation {
           libxdamage
           libxext
           libxfixes
-          libXi
+          libxi
           libXrandr
           libXrender
           libXScrnSaver
diff --git a/pkgs/by-name/pr/premid/package.nix b/pkgs/by-name/pr/premid/package.nix
index cff2d302b84a..fe136977a426 100644
--- a/pkgs/by-name/pr/premid/package.nix
+++ b/pkgs/by-name/pr/premid/package.nix
@@ -31,7 +31,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -108,7 +108,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libXrender
     libXtst
diff --git a/pkgs/by-name/pw/pwsafe/package.nix b/pkgs/by-name/pw/pwsafe/package.nix
index c1923fafd316..2b7baf83dcbc 100644
--- a/pkgs/by-name/pw/pwsafe/package.nix
+++ b/pkgs/by-name/pw/pwsafe/package.nix
@@ -9,7 +9,7 @@
   perl,
   wxGTK32,
   libxext,
-  libXi,
+  libxi,
   libXt,
   libXtst,
   xercesc,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libxext
-    libXi
+    libxi
     libXt
     libXtst
     libuuid
diff --git a/pkgs/by-name/ra/radiance-vj/package.nix b/pkgs/by-name/ra/radiance-vj/package.nix
index 85b60c9e6024..90efbd67b2f8 100644
--- a/pkgs/by-name/ra/radiance-vj/package.nix
+++ b/pkgs/by-name/ra/radiance-vj/package.nix
@@ -11,7 +11,7 @@
   wayland,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libXrandr,
   libxinerama,
   libXpresent,
@@ -46,7 +46,7 @@ rustPlatform.buildRustPackage rec {
     wayland
     libx11
     libxcursor
-    libXi
+    libxi
     libXrandr
     libxinerama
     libXpresent
@@ -66,7 +66,7 @@ rustPlatform.buildRustPackage rec {
           libxkbcommon
           libx11
           libxcursor
-          libXi
+          libxi
           libXrandr
           libxinerama
           libXpresent
diff --git a/pkgs/by-name/ra/ratpoison/package.nix b/pkgs/by-name/ra/ratpoison/package.nix
index ff4e5572b2a4..0eda1872de03 100644
--- a/pkgs/by-name/ra/ratpoison/package.nix
+++ b/pkgs/by-name/ra/ratpoison/package.nix
@@ -7,7 +7,7 @@
   freetype,
   libx11,
   libxft,
-  libXi,
+  libxi,
   libXpm,
   libXrandr,
   libXt,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     libx11
     libxft
-    libXi
+    libxi
     libXpm
     libXrandr
     libXt
diff --git a/pkgs/by-name/re/remote-touchpad/package.nix b/pkgs/by-name/re/remote-touchpad/package.nix
index 5bc82b6f3844..c9075e53b0fa 100644
--- a/pkgs/by-name/re/remote-touchpad/package.nix
+++ b/pkgs/by-name/re/remote-touchpad/package.nix
@@ -2,7 +2,7 @@
   buildGoModule,
   fetchFromGitHub,
   lib,
-  libXi,
+  libxi,
   libXrandr,
   libXt,
   libXtst,
@@ -20,7 +20,7 @@ buildGoModule rec {
   };
 
   buildInputs = [
-    libXi
+    libxi
     libXrandr
     libXt
     libXtst
diff --git a/pkgs/by-name/ri/rio/package.nix b/pkgs/by-name/ri/rio/package.nix
index beb56a4ccd45..3317bc65ebee 100644
--- a/pkgs/by-name/ri/rio/package.nix
+++ b/pkgs/by-name/ri/rio/package.nix
@@ -20,7 +20,7 @@
   withX11 ? !stdenv.hostPlatform.isDarwin,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libXrandr,
   libxcb,
   withWayland ? !stdenv.hostPlatform.isDarwin,
@@ -40,7 +40,7 @@ let
     ++ lib.optionals withX11 [
       libx11
       libxcursor
-      libXi
+      libxi
       libXrandr
       libxcb
     ]
diff --git a/pkgs/by-name/ro/roam-research/linux.nix b/pkgs/by-name/ro/roam-research/linux.nix
index febb165c4ff1..733056ae9f1d 100644
--- a/pkgs/by-name/ro/roam-research/linux.nix
+++ b/pkgs/by-name/ro/roam-research/linux.nix
@@ -19,7 +19,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -53,7 +53,7 @@ let
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libdrm
     libxcb
diff --git a/pkgs/by-name/ru/ruffle/package.nix b/pkgs/by-name/ru/ruffle/package.nix
index 1274a09c9dbb..15662525b797 100644
--- a/pkgs/by-name/ru/ruffle/package.nix
+++ b/pkgs/by-name/ru/ruffle/package.nix
@@ -10,7 +10,7 @@
   wayland,
   libxcursor,
   libXrandr,
-  libXi,
+  libxi,
   libx11,
   libxcb,
   vulkan-loader,
@@ -89,7 +89,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ++ lib.optionals withX11 [
       libxcursor
       libXrandr
-      libXi
+      libxi
       libx11
       libxcb
     ]
diff --git a/pkgs/by-name/ry/ryubing/package.nix b/pkgs/by-name/ry/ryubing/package.nix
index 2608c9b511a9..7e71a5f6bb3a 100644
--- a/pkgs/by-name/ry/ryubing/package.nix
+++ b/pkgs/by-name/ry/ryubing/package.nix
@@ -21,7 +21,7 @@
   libsm,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
   udev,
   SDL2,
@@ -74,7 +74,7 @@ buildDotnetModule rec {
     libsm
     libxcursor
     libxext
-    libXi
+    libxi
     libXrandr
     gtk3
 
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index 78ca24935564..ef99c861be79 100644
--- a/pkgs/by-name/sa/saleae-logic/package.nix
+++ b/pkgs/by-name/sa/saleae-logic/package.nix
@@ -21,7 +21,7 @@
   libXrender,
   libxfixes,
   libx11,
-  libXi,
+  libxi,
   libXrandr,
   libxcursor,
   freetype,
@@ -49,7 +49,7 @@ let
     libXrender
     libxfixes
     libx11
-    libXi
+    libxi
     libXrandr
     libxcursor
     freetype
diff --git a/pkgs/by-name/sd/sdl3/package.nix b/pkgs/by-name/sd/sdl3/package.nix
index e1746f41aef7..26be0e3aacfa 100644
--- a/pkgs/by-name/sd/sdl3/package.nix
+++ b/pkgs/by-name/sd/sdl3/package.nix
@@ -23,7 +23,7 @@
   libxcursor,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libxtst,
   ninja,
@@ -151,7 +151,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxcursor
       libxext
       libxfixes
-      libXi
+      libxi
       libXrandr
       libxtst
     ]
diff --git a/pkgs/by-name/sf/sfml/package.nix b/pkgs/by-name/sf/sfml/package.nix
index 56e9fb276e77..0961d45ee3a9 100644
--- a/pkgs/by-name/sf/sfml/package.nix
+++ b/pkgs/by-name/sf/sfml/package.nix
@@ -15,7 +15,7 @@
   libvorbis,
   miniaudio,
   udev,
-  libXi,
+  libxi,
   libx11,
   libxcursor,
   libXrandr,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional stdenv.hostPlatform.isLinux udev
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libx11
-    libXi
+    libxi
     libxcursor
     libXrandr
     libXrender
diff --git a/pkgs/by-name/si/signal-desktop-bin/generic.nix b/pkgs/by-name/si/signal-desktop-bin/generic.nix
index 808542bdaef6..e90e430d35c6 100644
--- a/pkgs/by-name/si/signal-desktop-bin/generic.nix
+++ b/pkgs/by-name/si/signal-desktop-bin/generic.nix
@@ -25,7 +25,7 @@
   libx11,
   libxshmfence,
   libxcb,
-  libXi,
+  libxi,
   libxcursor,
   libxdamage,
   libXrandr,
@@ -175,7 +175,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libXrender
     libXtst
diff --git a/pkgs/by-name/si/simgear/package.nix b/pkgs/by-name/si/simgear/package.nix
index 0c6effbcd91e..b3d067cff1ff 100644
--- a/pkgs/by-name/si/simgear/package.nix
+++ b/pkgs/by-name/si/simgear/package.nix
@@ -7,7 +7,7 @@
   xorgproto,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libice,
   libsm,
   libXt,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorgproto
     libx11
     libxext
-    libXi
+    libxi
     libice
     libsm
     libXt
diff --git a/pkgs/by-name/sk/skyemu/package.nix b/pkgs/by-name/sk/skyemu/package.nix
index d7556d4d81d3..e4d13f1a453b 100644
--- a/pkgs/by-name/sk/skyemu/package.nix
+++ b/pkgs/by-name/sk/skyemu/package.nix
@@ -12,7 +12,7 @@
   libGL,
   libGLU,
   libx11,
-  libXi,
+  libxi,
   libxcursor,
   lua,
   makeDesktopItem,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
-    libXi
+    libxi
     libxcursor
     lua
   ];
diff --git a/pkgs/by-name/sn/snapmaker-luban/package.nix b/pkgs/by-name/sn/snapmaker-luban/package.nix
index 45f0860dc75f..17999c81a52e 100644
--- a/pkgs/by-name/sn/snapmaker-luban/package.nix
+++ b/pkgs/by-name/sn/snapmaker-luban/package.nix
@@ -26,7 +26,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -93,7 +93,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libXrender
     libXtst
diff --git a/pkgs/by-name/sn/sndpeek/package.nix b/pkgs/by-name/sn/sndpeek/package.nix
index f768abfd6a37..7506bf3e5763 100644
--- a/pkgs/by-name/sn/sndpeek/package.nix
+++ b/pkgs/by-name/sn/sndpeek/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libXmu,
   libxext,
-  libXi,
+  libxi,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXmu
     libxext
-    libXi
+    libxi
   ];
   buildFlags = [ "linux-alsa" ];
 
diff --git a/pkgs/by-name/so/sourcegit/package.nix b/pkgs/by-name/so/sourcegit/package.nix
index 8d474ec9b300..7ac4f3ffc5f8 100644
--- a/pkgs/by-name/so/sourcegit/package.nix
+++ b/pkgs/by-name/so/sourcegit/package.nix
@@ -10,7 +10,7 @@
 
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
 
   git,
@@ -52,12 +52,12 @@ buildDotnetModule (finalAttrs: {
   ];
 
   # these are dlopen-ed at runtime
-  # libXi is needed for right-click support
+  # libxi is needed for right-click support
   # not sure about what the other ones are needed for, but I'll include them anyways
   runtimeDeps = [
     libxcursor
     libxext
-    libXi
+    libxi
     libXrandr
   ];
 
diff --git a/pkgs/by-name/sp/space-station-14-launcher/package.nix b/pkgs/by-name/sp/space-station-14-launcher/package.nix
index fcaa10d776c7..fcd4cb1a0f85 100644
--- a/pkgs/by-name/sp/space-station-14-launcher/package.nix
+++ b/pkgs/by-name/sp/space-station-14-launcher/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libice,
   libsm,
-  libXi,
+  libxi,
   libxcursor,
   libxext,
   libXrandr,
@@ -89,7 +89,7 @@ buildDotnetModule rec {
     libx11
     libice
     libsm
-    libXi
+    libxi
     libxcursor
     libxext
     libXrandr
diff --git a/pkgs/by-name/sp/speed-dreams/package.nix b/pkgs/by-name/sp/speed-dreams/package.nix
index 863f37e763bb..ea417cb78f02 100644
--- a/pkgs/by-name/sp/speed-dreams/package.nix
+++ b/pkgs/by-name/sp/speed-dreams/package.nix
@@ -13,7 +13,7 @@
   libxext,
   libsm,
   libice,
-  libXi,
+  libxi,
   libXt,
   libXrender,
   libXxf86vm,
@@ -53,7 +53,7 @@ let
     libxext
     libsm
     libice
-    libXi
+    libxi
     libXt
     libXrender
     libXxf86vm
@@ -142,7 +142,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libsm
     libice
-    libXi
+    libxi
     libXt
     libXrender
     libXxf86vm
diff --git a/pkgs/by-name/st/stardust/package.nix b/pkgs/by-name/st/stardust/package.nix
index 5ac77cf02e46..bdd705804248 100644
--- a/pkgs/by-name/st/stardust/package.nix
+++ b/pkgs/by-name/st/stardust/package.nix
@@ -7,7 +7,7 @@
   libxml2,
   SDL_compat,
   libx11,
-  libXi,
+  libxi,
   libXmu,
   libxext,
   libGLU,
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxml2
     SDL_compat
     libx11
-    libXi
+    libxi
     libXmu
     libxext
     libGLU
diff --git a/pkgs/by-name/st/styluslabs-write-bin/package.nix b/pkgs/by-name/st/styluslabs-write-bin/package.nix
index 59d701e7945b..f54141952fe9 100644
--- a/pkgs/by-name/st/styluslabs-write-bin/package.nix
+++ b/pkgs/by-name/st/styluslabs-write-bin/package.nix
@@ -4,7 +4,7 @@
   libsForQt5,
   libglvnd,
   libx11,
-  libXi,
+  libxi,
   fetchurl,
   makeDesktopItem,
 }:
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
         (lib.getLib stdenv.cc.cc) # libstdc++.so.6
         libglvnd # libGL.so.1
         libx11 # libX11.so.6
-        libXi # libXi.so.6
+        libxi # libXi.so.6
       ];
     in
     ''
diff --git a/pkgs/by-name/su/sunvox/package.nix b/pkgs/by-name/su/sunvox/package.nix
index 46b91a8d121a..56168f88a970 100644
--- a/pkgs/by-name/su/sunvox/package.nix
+++ b/pkgs/by-name/su/sunvox/package.nix
@@ -8,7 +8,7 @@
   libglvnd,
   libjack2,
   libx11,
-  libXi,
+  libxi,
   makeDesktopItem,
   makeWrapper,
   SDL2,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     libglvnd
     libx11
-    libXi
+    libxi
     SDL2
   ];
 
diff --git a/pkgs/by-name/su/surfer/package.nix b/pkgs/by-name/su/surfer/package.nix
index e1b573cf5be3..85cc79dfe20b 100644
--- a/pkgs/by-name/su/surfer/package.nix
+++ b/pkgs/by-name/su/surfer/package.nix
@@ -10,7 +10,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   stdenv,
   makeWrapper,
   zenity,
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libGL
     libx11
     libxcursor
-    libXi
+    libxi
   ];
 
   cargoHash = "sha256-E+9u7t6bLzORL2HiG4iT5pT4nGftyOgO2/eXHuQK4pQ=";
diff --git a/pkgs/by-name/sv/svkbd/package.nix b/pkgs/by-name/sv/svkbd/package.nix
index 7292d9f97a88..9aad04b1c49d 100644
--- a/pkgs/by-name/sv/svkbd/package.nix
+++ b/pkgs/by-name/sv/svkbd/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   libx11,
   libxft,
-  libXi,
+  libxi,
   libxinerama,
   libXtst,
   layout ? "mobile-intl",
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxft
-    libXi
+    libxi
     libxinerama
     libXtst
   ];
diff --git a/pkgs/by-name/sy/synergy/package.nix b/pkgs/by-name/sy/synergy/package.nix
index 6d2c02b7e279..62d88180f748 100644
--- a/pkgs/by-name/sy/synergy/package.nix
+++ b/pkgs/by-name/sy/synergy/package.nix
@@ -17,7 +17,7 @@
   libsm,
   libx11,
   libxkbfile,
-  libXi,
+  libxi,
   libXtst,
   libXrandr,
   libxinerama,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libsm
     libx11
-    libXi
+    libxi
     libXtst
     libXrandr
     libxinerama
diff --git a/pkgs/by-name/tk/tkmm/package.nix b/pkgs/by-name/tk/tkmm/package.nix
index 11a07d01a78a..def3a55abc33 100644
--- a/pkgs/by-name/tk/tkmm/package.nix
+++ b/pkgs/by-name/tk/tkmm/package.nix
@@ -12,7 +12,7 @@
   libsm,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXrandr,
 }:
 buildDotnetModule (finalAttrs: {
@@ -54,7 +54,7 @@ buildDotnetModule (finalAttrs: {
     libsm
     libxcursor
     libxext
-    libXi
+    libxi
     libXrandr
   ];
 
diff --git a/pkgs/by-name/to/todesk/package.nix b/pkgs/by-name/to/todesk/package.nix
index 67bf667a555b..8543629d7ee1 100644
--- a/pkgs/by-name/to/todesk/package.nix
+++ b/pkgs/by-name/to/todesk/package.nix
@@ -19,7 +19,7 @@
   libva,
   libdrm,
   coreutils,
-  libXi,
+  libxi,
   libGL,
   bash,
   libxcomposite,
@@ -78,7 +78,7 @@ buildFHSEnv {
     pulseaudio
     nspr
     kmod
-    libXi
+    libxi
     systemdMinimal
     glib
     libz
diff --git a/pkgs/by-name/to/touchosc/package.nix b/pkgs/by-name/to/touchosc/package.nix
index 21ea8fb2fd4d..496bfc58430e 100644
--- a/pkgs/by-name/to/touchosc/package.nix
+++ b/pkgs/by-name/to/touchosc/package.nix
@@ -13,7 +13,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -31,7 +31,7 @@ let
     libx11
     libxcursor
     libxext
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/un/unclutter-xfixes/package.nix b/pkgs/by-name/un/unclutter-xfixes/package.nix
index 72d1e5ad137e..7d8940ef8154 100644
--- a/pkgs/by-name/un/unclutter-xfixes/package.nix
+++ b/pkgs/by-name/un/unclutter-xfixes/package.nix
@@ -5,7 +5,7 @@
   libev,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libxfixes,
   pkg-config,
   asciidoc,
@@ -36,7 +36,7 @@ stdenv.mkDerivation {
     libev
     libx11
     libxext
-    libXi
+    libxi
     libxfixes
   ];
 
diff --git a/pkgs/by-name/up/upwork/package.nix b/pkgs/by-name/up/upwork/package.nix
index e4548aef02c9..4a6746231dd4 100644
--- a/pkgs/by-name/up/upwork/package.nix
+++ b/pkgs/by-name/up/upwork/package.nix
@@ -30,7 +30,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXScrnSaver,
@@ -87,7 +87,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libXrender
     libXScrnSaver
diff --git a/pkgs/by-name/va/vatprism/package.nix b/pkgs/by-name/va/vatprism/package.nix
index 30704c327fdf..6a8c67d8b99f 100644
--- a/pkgs/by-name/va/vatprism/package.nix
+++ b/pkgs/by-name/va/vatprism/package.nix
@@ -11,7 +11,7 @@
   fontconfig,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libXrandr,
   libXxf86vm,
   libXtst,
@@ -25,7 +25,7 @@ let
     wayland
     libx11
     libxcursor
-    libXi
+    libxi
     libXrandr
     libXxf86vm
     libXtst
diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
index 12aa2cb7c0d9..ffc47e3715f4 100644
--- a/pkgs/by-name/ve/veloren/package.nix
+++ b/pkgs/by-name/ve/veloren/package.nix
@@ -11,7 +11,7 @@
   libxkbcommon,
   autoPatchelfHook,
   libx11,
-  libXi,
+  libxi,
   libxcursor,
   libXrandr,
   wayland,
@@ -96,7 +96,7 @@ rustPlatform.buildRustPackage {
     (lib.makeLibraryPath (
       [
         libx11
-        libXi
+        libxi
         libxcursor
         libXrandr
         vulkan-loader
diff --git a/pkgs/by-name/vi/virtual-ans/package.nix b/pkgs/by-name/vi/virtual-ans/package.nix
index f473b179609b..4bf5860f28b2 100644
--- a/pkgs/by-name/vi/virtual-ans/package.nix
+++ b/pkgs/by-name/vi/virtual-ans/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchzip,
   libx11,
-  libXi,
+  libxi,
   libGL,
   alsa-lib,
   SDL2,
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     (lib.getLib stdenv.cc.cc)
     libx11
-    libXi
+    libxi
     libGL
     alsa-lib
     SDL2
diff --git a/pkgs/by-name/vi/virtualglLib/package.nix b/pkgs/by-name/vi/virtualglLib/package.nix
index 3160ac60d939..9ffad7de7a07 100644
--- a/pkgs/by-name/vi/virtualglLib/package.nix
+++ b/pkgs/by-name/vi/virtualglLib/package.nix
@@ -7,7 +7,7 @@
   libGLU,
   libXv,
   libXtst,
-  libXi,
+  libxi,
   libjpeg_turbo,
   fltk_1_3,
   libxcb-keysyms,
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     fltk_1_3
     libXv
     libXtst
-    libXi
+    libxi
     libxcb-keysyms
     opencl-headers
     opencl-clhpp
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index 7ae66f5c7ea8..5d506f971a85 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -12,7 +12,7 @@
   libxshmfence,
   libxfixes,
   libXt,
-  libXi,
+  libxi,
   libxcursor,
   libXScrnSaver,
   libxcomposite,
@@ -112,7 +112,7 @@ stdenv.mkDerivation rec {
     libxcb
     libxkbcommon
     libxshmfence
-    libXi
+    libxi
     libxft
     libxcursor
     libxfixes
diff --git a/pkgs/by-name/wa/warpd/package.nix b/pkgs/by-name/wa/warpd/package.nix
index 887947fa2474..1f23c726d7f1 100644
--- a/pkgs/by-name/wa/warpd/package.nix
+++ b/pkgs/by-name/wa/warpd/package.nix
@@ -8,7 +8,7 @@
   libxkbcommon,
   wayland,
   withX ? true,
-  libXi,
+  libxi,
   libxinerama,
   libxft,
   libxfixes,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
       wayland
     ]
     ++ lib.optionals withX [
-      libXi
+      libxi
       libxinerama
       libxft
       libxfixes
diff --git a/pkgs/by-name/we/webex/package.nix b/pkgs/by-name/we/webex/package.nix
index 28446c075cb1..ec24d8f3cb1f 100644
--- a/pkgs/by-name/we/webex/package.nix
+++ b/pkgs/by-name/we/webex/package.nix
@@ -39,7 +39,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXrandr,
   libXrender,
   libXtst,
@@ -105,7 +105,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libxext
     libxfixes
-    libXi
+    libxi
     libXrandr
     libXrender
     libXtst
diff --git a/pkgs/by-name/x2/x2x/package.nix b/pkgs/by-name/x2/x2x/package.nix
index a8703d09ba4f..ef1106953510 100644
--- a/pkgs/by-name/x2/x2x/package.nix
+++ b/pkgs/by-name/x2/x2x/package.nix
@@ -7,7 +7,7 @@
   fetchFromGitHub,
   autoreconfHook,
   pkg-config,
-  libXi,
+  libxi,
 }:
 
 stdenv.mkDerivation {
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     libx11
     libXtst
     libxext
-    libXi
+    libxi
   ];
 
   meta = {
diff --git a/pkgs/by-name/xa/xautocfg/package.nix b/pkgs/by-name/xa/xautocfg/package.nix
index a0d8551ba0d3..836bcd4bafff 100644
--- a/pkgs/by-name/xa/xautocfg/package.nix
+++ b/pkgs/by-name/xa/xautocfg/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXi,
+  libxi,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -19,7 +19,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXi
+    libxi
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/xa/xautomation/package.nix b/pkgs/by-name/xa/xautomation/package.nix
index cc3eac075c56..7f2338105768 100644
--- a/pkgs/by-name/xa/xautomation/package.nix
+++ b/pkgs/by-name/xa/xautomation/package.nix
@@ -6,7 +6,7 @@
   libpng,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXtst,
 }:
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libx11
     libxext
-    libXi
+    libxi
     libXtst
   ];
 
diff --git a/pkgs/by-name/xb/xbanish/package.nix b/pkgs/by-name/xb/xbanish/package.nix
index 53985f567903..8f86637ca745 100644
--- a/pkgs/by-name/xb/xbanish/package.nix
+++ b/pkgs/by-name/xb/xbanish/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXi,
+  libxi,
   libXt,
   libxfixes,
   libxext,
@@ -15,7 +15,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXi
+    libxi
     libXt
     libxfixes
     libxext
diff --git a/pkgs/by-name/xc/xcape/package.nix b/pkgs/by-name/xc/xcape/package.nix
index c48ca3521ff8..c7262f88b4b6 100644
--- a/pkgs/by-name/xc/xcape/package.nix
+++ b/pkgs/by-name/xc/xcape/package.nix
@@ -6,7 +6,7 @@
   libx11,
   libXtst,
   xorgproto,
-  libXi,
+  libxi,
 }:
 
 stdenv.mkDerivation {
@@ -26,7 +26,7 @@ stdenv.mkDerivation {
     libx11
     libXtst
     xorgproto
-    libXi
+    libxi
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/xd/xdotool/package.nix b/pkgs/by-name/xd/xdotool/package.nix
index 99b000d2909b..906902c6ae06 100644
--- a/pkgs/by-name/xd/xdotool/package.nix
+++ b/pkgs/by-name/xd/xdotool/package.nix
@@ -7,7 +7,7 @@
   perl,
   libXtst,
   xorgproto,
-  libXi,
+  libxi,
   libxinerama,
   libxkbcommon,
   libxext,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXtst
     xorgproto
-    libXi
+    libxi
     libxinerama
     libxkbcommon
     libxext
diff --git a/pkgs/by-name/xf/xf86-input-wacom/package.nix b/pkgs/by-name/xf/xf86-input-wacom/package.nix
index 19e6c34111f0..c0d8b165f57b 100644
--- a/pkgs/by-name/xf/xf86-input-wacom/package.nix
+++ b/pkgs/by-name/xf/xf86-input-wacom/package.nix
@@ -6,7 +6,7 @@
   xorgproto,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxext
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix b/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix
index 107bcb575ee7..f4b41cf177fc 100644
--- a/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix
+++ b/pkgs/by-name/xf/xfce4-docklike-plugin/package.nix
@@ -11,7 +11,7 @@
   gtk3,
   gtk-layer-shell,
   libx11,
-  libXi,
+  libxi,
   libxfce4ui,
   libxfce4util,
   libxfce4windowing,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     gtk-layer-shell
     libx11
-    libXi
+    libxi
     libxfce4ui
     libxfce4util
     libxfce4windowing
diff --git a/pkgs/by-name/xf/xfig/package.nix b/pkgs/by-name/xf/xfig/package.nix
index 7e929641c408..eee5f458b65a 100644
--- a/pkgs/by-name/xf/xfig/package.nix
+++ b/pkgs/by-name/xf/xfig/package.nix
@@ -7,7 +7,7 @@
   imagemagick,
   libXpm,
   libXmu,
-  libXi,
+  libxi,
   libXp,
   Xaw3d,
   libxaw,
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libXpm
     libXmu
-    libXi
+    libxi
     libXp
     Xaw3d
     libxaw
diff --git a/pkgs/by-name/xi/xine-ui/package.nix b/pkgs/by-name/xi/xine-ui/package.nix
index bd214133fb3a..f47901b93d75 100644
--- a/pkgs/by-name/xi/xine-ui/package.nix
+++ b/pkgs/by-name/xi/xine-ui/package.nix
@@ -5,7 +5,7 @@
   fetchhg,
   libxext,
   libxft,
-  libXi,
+  libxi,
   libxinerama,
   libXtst,
   libXv,
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     libxext
     libxft
-    libXi
+    libxi
     libxinerama
     libXtst
     libXv
diff --git a/pkgs/by-name/xk/xkbd/package.nix b/pkgs/by-name/xk/xkbd/package.nix
index 1a40a98111b8..2933c4913fc2 100644
--- a/pkgs/by-name/xk/xkbd/package.nix
+++ b/pkgs/by-name/xk/xkbd/package.nix
@@ -7,7 +7,7 @@
   libxft,
   xorgproto,
   xinput,
-  libXi,
+  libxi,
   libxext,
   libXtst,
   libXpm,
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     libXtst
     libXpm
     libx11
-    libXi
+    libxi
     xorgproto
     xinput
   ];
diff --git a/pkgs/by-name/xl/xlibinput-calibrator/package.nix b/pkgs/by-name/xl/xlibinput-calibrator/package.nix
index 894cde7df771..49c4abeb7431 100644
--- a/pkgs/by-name/xl/xlibinput-calibrator/package.nix
+++ b/pkgs/by-name/xl/xlibinput-calibrator/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   libx11,
-  libXi,
+  libxi,
   libXrandr,
   txt2man,
 }:
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXi
+    libxi
     libXrandr
   ];
 
diff --git a/pkgs/by-name/xm/xmacro/package.nix b/pkgs/by-name/xm/xmacro/package.nix
index 4d0230162a04..6c7f5dcf46f5 100644
--- a/pkgs/by-name/xm/xmacro/package.nix
+++ b/pkgs/by-name/xm/xmacro/package.nix
@@ -5,7 +5,7 @@
   libx11,
   libXtst,
   xorgproto,
-  libXi,
+  libxi,
 }:
 
 stdenv.mkDerivation rec {
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     libx11
     libXtst
     xorgproto
-    libXi
+    libxi
   ];
 
   meta = {
diff --git a/pkgs/by-name/xn/xnee/package.nix b/pkgs/by-name/xn/xnee/package.nix
index cfe6cccd0ae6..6212bc11b858 100644
--- a/pkgs/by-name/xn/xnee/package.nix
+++ b/pkgs/by-name/xn/xnee/package.nix
@@ -9,7 +9,7 @@
   gtk2,
   libx11,
   libxext,
-  libXi,
+  libxi,
   libXtst,
   texinfo,
   xorgproto,
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk2
     libx11
     libxext
-    libXi
+    libxi
     libXtst
     texinfo
     xorgproto
@@ -78,7 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   makeFlags = [
     # `cnee' is linked without `-lXi' and as a consequence has a RUNPATH that
-    # lacks libXi.
+    # lacks libxi.
     "LDFLAGS=-lXi"
   ];
 
diff --git a/pkgs/by-name/xp/xpipe/package.nix b/pkgs/by-name/xp/xpipe/package.nix
index ef9bc2f3f53b..a68c74c43b9d 100644
--- a/pkgs/by-name/xp/xpipe/package.nix
+++ b/pkgs/by-name/xp/xpipe/package.nix
@@ -18,7 +18,7 @@
   libxcb,
   libxcomposite,
   libxcursor,
-  libXi,
+  libxi,
   libXrender,
   libXtst,
   libXxf86vm,
@@ -78,7 +78,7 @@ stdenvNoCC.mkDerivation rec {
     libxcb
     libxcomposite
     libxcursor
-    libXi
+    libxi
     libXrender
     libXtst
     libXxf86vm
diff --git a/pkgs/by-name/xs/xscreensaver/package.nix b/pkgs/by-name/xs/xscreensaver/package.nix
index ad905b5405c8..75128bf257ec 100644
--- a/pkgs/by-name/xs/xscreensaver/package.nix
+++ b/pkgs/by-name/xs/xscreensaver/package.nix
@@ -14,7 +14,7 @@
   libx11,
   libxext,
   libxft,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXt,
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxft
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXt
diff --git a/pkgs/by-name/xv/xvkbd/package.nix b/pkgs/by-name/xv/xvkbd/package.nix
index 5547a86b0ce1..4b103b1ced74 100644
--- a/pkgs/by-name/xv/xvkbd/package.nix
+++ b/pkgs/by-name/xv/xvkbd/package.nix
@@ -5,7 +5,7 @@
   libXt,
   libxaw,
   libXtst,
-  libXi,
+  libxi,
   libXpm,
   pkg-config,
   xorgproto,
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxaw
     libXtst
     xorgproto
-    libXi
+    libxi
     Xaw3d
     libXpm
   ];
diff --git a/pkgs/by-name/ya/yarg/package.nix b/pkgs/by-name/ya/yarg/package.nix
index 8f6f3626258d..59a1d84334e7 100644
--- a/pkgs/by-name/ya/yarg/package.nix
+++ b/pkgs/by-name/ya/yarg/package.nix
@@ -11,7 +11,7 @@
   libGL,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libxinerama,
   libxkbcommon,
   libXrandr,
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libxcursor
     libxext
-    libXi
+    libxi
     libxinerama
     libxkbcommon
     libXrandr
diff --git a/pkgs/development/compilers/fpc/lazarus.nix b/pkgs/development/compilers/fpc/lazarus.nix
index 0cbf9a6f1864..884f0b4b82a0 100644
--- a/pkgs/development/compilers/fpc/lazarus.nix
+++ b/pkgs/development/compilers/fpc/lazarus.nix
@@ -10,7 +10,7 @@
   pango,
   atk,
   gdk-pixbuf,
-  libXi,
+  libxi,
   xorgproto,
   libx11,
   libxext,
@@ -63,7 +63,7 @@ stdenv.mkDerivation rec {
     fpc
     gtk2
     glib
-    libXi
+    libxi
     xorgproto
     libx11
     libxext
diff --git a/pkgs/development/compilers/gcl/default.nix b/pkgs/development/compilers/gcl/default.nix
index 3af68edc7466..46e36ce591e5 100644
--- a/pkgs/development/compilers/gcl/default.nix
+++ b/pkgs/development/compilers/gcl/default.nix
@@ -11,7 +11,7 @@
   texinfo,
   libx11,
   xorgproto,
-  libXi,
+  libxi,
   gmp,
   libxext,
   libXt,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     gmp
     libx11
     xorgproto
-    libXi
+    libxi
     libxext
     libXt
     libxaw
diff --git a/pkgs/development/compilers/jetbrains-jdk/default.nix b/pkgs/development/compilers/jetbrains-jdk/default.nix
index 9e64d198b688..8144d2e278f7 100644
--- a/pkgs/development/compilers/jetbrains-jdk/default.nix
+++ b/pkgs/development/compilers/jetbrains-jdk/default.nix
@@ -14,7 +14,7 @@
   libxdamage,
   libXxf86vm,
   libXrandr,
-  libXi,
+  libxi,
   libxcursor,
   libXrender,
   libx11,
@@ -138,7 +138,7 @@ jdk.overrideAttrs (oldAttrs: rec {
         libxdamage
         libXxf86vm
         libXrandr
-        libXi
+        libxi
         libxcursor
         libXrender
         libx11
diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 3298d1d947e0..8318e81b52e3 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -35,7 +35,7 @@
   libXrender,
   libXtst,
   libXt,
-  libXi,
+  libxi,
   libxinerama,
   libxcursor,
   libXrandr,
@@ -282,7 +282,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrender
     libXtst
     libXt
-    libXi
+    libxi
     libxinerama
     libxcursor
     libXrandr
diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index bb9d411a3f80..7981e61b65c0 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -24,7 +24,7 @@
   libxdmcp,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libXpm,
   libXt,
   libXxf86dga,
@@ -97,7 +97,7 @@ stdenv.mkDerivation rec {
     libxdmcp
     libxext
     libxfixes
-    libXi
+    libxi
     libXpm
     libXt
     libXxf86dga
diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
index a4195bcff7ff..d1e731bd882e 100644
--- a/pkgs/development/libraries/gstreamer/base/default.nix
+++ b/pkgs/development/libraries/gstreamer/base/default.nix
@@ -26,7 +26,7 @@
   gobject-introspection,
   enableX11 ? stdenv.hostPlatform.isLinux,
   libxext,
-  libXi,
+  libxi,
   libXv,
   libdrm,
   enableWayland ? stdenv.hostPlatform.isLinux,
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals enableX11 [
     libxext
-    libXi
+    libxi
     libXv
   ]
   ++ lib.optionals enableWayland [
diff --git a/pkgs/development/libraries/libwnck/default.nix b/pkgs/development/libraries/libwnck/default.nix
index e63825d016f0..8a246a8ac033 100644
--- a/pkgs/development/libraries/libwnck/default.nix
+++ b/pkgs/development/libraries/libwnck/default.nix
@@ -15,7 +15,7 @@
   pango,
   cairo,
   libXres,
-  libXi,
+  libxi,
   libstartup_notification,
   gettext,
   gobject-introspection,
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     pango
     cairo
     libXres
-    libXi
+    libxi
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/libraries/qt-5/modules/qtbase.nix b/pkgs/development/libraries/qt-5/modules/qtbase.nix
index fd7880ae248e..57b24a997137 100644
--- a/pkgs/development/libraries/qt-5/modules/qtbase.nix
+++ b/pkgs/development/libraries/qt-5/modules/qtbase.nix
@@ -30,7 +30,7 @@
   libxcomposite,
   libxcursor,
   libxext,
-  libXi,
+  libxi,
   libXrender,
   libjpeg,
   libpng,
@@ -127,7 +127,7 @@ stdenv.mkDerivation (
           libx11
           libxcomposite
           libxext
-          libXi
+          libxi
           libXrender
           libxcb
           libxkbcommon
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index 4e833a92e1f4..758e8a2f5c5e 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -44,7 +44,7 @@
   libx11,
   libxcomposite,
   libxext,
-  libXi,
+  libxi,
   libXrender,
   libjpeg,
   libpng,
@@ -149,7 +149,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcomposite
     libxext
-    libXi
+    libxi
     libXrender
     libxcb
     libxkbcommon
diff --git a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
index e00cdce5e186..58dda899d098 100644
--- a/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtwebengine/default.nix
@@ -26,7 +26,7 @@
   libXrandr,
   libXtst,
   libxshmfence,
-  libXi,
+  libxi,
   cups,
   fontconfig,
   freetype,
@@ -270,7 +270,7 @@ qtModule {
     libdrm
     libxkbfile
     libxshmfence
-    libXi
+    libxi
     libxext
 
     # Pipewire
diff --git a/pkgs/development/ocaml-modules/raylib/default.nix b/pkgs/development/ocaml-modules/raylib/default.nix
index fdef8003c22b..e6bf450474b1 100644
--- a/pkgs/development/ocaml-modules/raylib/default.nix
+++ b/pkgs/development/ocaml-modules/raylib/default.nix
@@ -10,7 +10,7 @@
   libGL,
   libx11,
   libxcursor,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
 }:
@@ -47,7 +47,7 @@ buildDunePackage rec {
     libGL
     libx11
     libxcursor
-    libXi
+    libxi
     libxinerama
     libXrandr
   ];
diff --git a/pkgs/development/tools/godot/3/default.nix b/pkgs/development/tools/godot/3/default.nix
index e964051a4ca3..afad36a1b05d 100644
--- a/pkgs/development/tools/godot/3/default.nix
+++ b/pkgs/development/tools/godot/3/default.nix
@@ -13,7 +13,7 @@
   libxcursor,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libxinerama,
   libXrandr,
   libXrender,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (self: {
     libxcursor
     libxext
     libxfixes
-    libXi
+    libxi
     libxinerama
     libXrandr
     libXrender
diff --git a/pkgs/development/tools/godot/common.nix b/pkgs/development/tools/godot/common.nix
index a1d63f2602b6..65f837a59641 100644
--- a/pkgs/development/tools/godot/common.nix
+++ b/pkgs/development/tools/godot/common.nix
@@ -33,7 +33,7 @@
   libxcursor,
   libxext,
   libxfixes,
-  libXi,
+  libxi,
   libxinerama,
   libxkbcommon,
   libXrandr,
@@ -326,7 +326,7 @@ let
                         libx11
                         libxcursor
                         libxext
-                        libXi
+                        libxi
                         libXrandr
                         vulkan-loader
                       ]
@@ -591,7 +591,7 @@ let
             libxcursor
             libxext
             libxfixes
-            libXi
+            libxi
             libxinerama
             libXrandr
             libXrender
diff --git a/pkgs/development/tools/rgp/default.nix b/pkgs/development/tools/rgp/default.nix
index 4c7e24fac755..e88d88f234ce 100644
--- a/pkgs/development/tools/rgp/default.nix
+++ b/pkgs/development/tools/rgp/default.nix
@@ -17,7 +17,7 @@
   libsm,
   libx11,
   libxcb,
-  libXi,
+  libxi,
   libxkbcommon,
   libxml2_13,
   ncurses,
@@ -58,7 +58,7 @@ stdenv.mkDerivation {
     libsm
     libx11
     libxcb
-    libXi
+    libxi
     libxkbcommon
     libxml2_13
     ncurses
diff --git a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
index 352e23fc6adf..efcb03d1196b 100644
--- a/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
+++ b/pkgs/os-specific/linux/xp-pen-drivers/deco-01-v2/default.nix
@@ -11,7 +11,7 @@
   autoPatchelfHook,
   libx11,
   libXtst,
-  libXi,
+  libxi,
   libXrandr,
   libxinerama,
 }:
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     libusb1
     libx11
     libXtst
-    libXi
+    libxi
     libXrandr
     libxinerama
     glibc
