From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] treewide: rename all references to xorg.libXdmcp to libxdmcp
Date: Sat, 10 Jan 2026 21:52:25 +0000
Message-ID: <478832.patch.e06fc969cd84@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/e06fc969cd84d73f7992af9ee87ae7a1364be0d4
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/audio/mmlgui/default.nix               | 4 ++--
 pkgs/applications/graphics/rawtherapee/default.nix       | 4 ++--
 pkgs/applications/misc/input-leap/default.nix            | 4 ++--
 pkgs/applications/misc/maliit-framework/default.nix      | 3 ++-
 pkgs/applications/misc/opencpn/default.nix               | 3 ++-
 pkgs/applications/office/libreoffice/default.nix         | 3 ++-
 pkgs/applications/video/kodi/unwrapped.nix               | 4 ++--
 pkgs/applications/video/natron/default.nix               | 4 ++--
 pkgs/applications/video/obs-studio/default.nix           | 4 ++--
 .../video/obs-studio/plugins/input-overlay.nix           | 3 ++-
 .../video/obs-studio/plugins/obs-vkcapture.nix           | 4 ++--
 pkgs/applications/window-managers/awesome/default.nix    | 3 ++-
 .../applications/window-managers/hyprwm/hypr/default.nix | 4 ++--
 pkgs/applications/window-managers/jwm/default.nix        | 4 ++--
 pkgs/by-name/ai/airwin2rack/package.nix                  | 3 ++-
 pkgs/by-name/an/ansel/package.nix                        | 4 ++--
 pkgs/by-name/ar/arcan/package.nix                        | 4 ++--
 pkgs/by-name/ar/argyllcms/package.nix                    | 4 ++--
 pkgs/by-name/ar/art/package.nix                          | 4 ++--
 pkgs/by-name/ar/artyFX/package.nix                       | 4 ++--
 pkgs/by-name/au/audacity/package.nix                     | 4 ++--
 pkgs/by-name/bb/bb/package.nix                           | 4 ++--
 pkgs/by-name/be/bemenu/package.nix                       | 3 ++-
 pkgs/by-name/bo/bottles/package.nix                      | 2 +-
 pkgs/by-name/cd/cdesktopenv/package.nix                  | 4 ++--
 pkgs/by-name/ce/celestegame/package.nix                  | 2 +-
 pkgs/by-name/ch/chow-phaser/package.nix                  | 4 ++--
 pkgs/by-name/ch/chow-tape-model/package.nix              | 4 ++--
 pkgs/by-name/cl/clightd/package.nix                      | 4 ++--
 pkgs/by-name/cp/cpu-x/package.nix                        | 4 ++--
 pkgs/by-name/cr/crossfire-client/package.nix             | 4 ++--
 pkgs/by-name/ct/ctagdrc/package.nix                      | 4 ++--
 pkgs/by-name/da/darktable/package.nix                    | 4 ++--
 pkgs/by-name/di/dillo-plus/package.nix                   | 4 ++--
 pkgs/by-name/do/dolphin-emu-primehack/package.nix        | 4 ++--
 pkgs/by-name/do/dolphin-emu/package.nix                  | 4 ++--
 pkgs/by-name/en/entangle/package.nix                     | 3 ++-
 pkgs/by-name/eq/eq10q/package.nix                        | 4 ++--
 pkgs/by-name/fa/fastfetch/package.nix                    | 3 ++-
 pkgs/by-name/fc/fceux/package.nix                        | 4 ++--
 pkgs/by-name/fr/freerdp/package.nix                      | 4 ++--
 pkgs/by-name/fr/fricas/package.nix                       | 4 ++--
 pkgs/by-name/gd/gdm/package.nix                          | 4 ++--
 pkgs/by-name/gr/gromit-mpx/package.nix                   | 4 ++--
 pkgs/by-name/ha/hardinfo2/package.nix                    | 4 ++--
 pkgs/by-name/he/herbstluftwm/package.nix                 | 4 ++--
 pkgs/by-name/hy/hybridreverb2/package.nix                | 4 ++--
 pkgs/by-name/hy/hyprland/package.nix                     | 3 ++-
 pkgs/by-name/hy/hyprpicker/package.nix                   | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                        | 4 ++--
 pkgs/by-name/in/infamousPlugins/package.nix              | 4 ++--
 pkgs/by-name/in/intel-media-sdk/package.nix              | 4 ++--
 pkgs/by-name/io/io/package.nix                           | 4 ++--
 pkgs/by-name/ju/juce/package.nix                         | 4 ++--
 pkgs/by-name/ki/kicad/base.nix                           | 4 ++--
 pkgs/by-name/kn/knobkraft-orm/package.nix                | 3 ++-
 pkgs/by-name/le/legends-of-equestria/package.nix         | 3 ++-
 pkgs/by-name/li/libclipboard/package.nix                 | 4 ++--
 pkgs/by-name/li/libgaminggear/package.nix                | 4 ++--
 pkgs/by-name/li/libuiohook/package.nix                   | 3 ++-
 pkgs/by-name/li/libvdpau-va-gl/package.nix               | 4 ++--
 pkgs/by-name/li/lightdm-enso-os-greeter/package.nix      | 4 ++--
 pkgs/by-name/li/lightdm/package.nix                      | 4 ++--
 pkgs/by-name/li/linux-wallpaperengine/package.nix        | 4 ++--
 pkgs/by-name/lo/looking-glass-client/package.nix         | 4 ++--
 pkgs/by-name/lu/luastatus/package.nix                    | 4 ++--
 pkgs/by-name/lu/lutris/package.nix                       | 2 +-
 pkgs/by-name/mo/monado/package.nix                       | 4 ++--
 pkgs/by-name/mu/multivnc/package.nix                     | 3 ++-
 pkgs/by-name/nx/nx-libs/package.nix                      | 3 ++-
 pkgs/by-name/op/openscad-unstable/package.nix            | 4 ++--
 pkgs/by-name/op/opentrack/package.nix                    | 4 ++--
 pkgs/by-name/pl/plugdata/package.nix                     | 3 ++-
 pkgs/by-name/pl/pluginval/package.nix                    | 4 ++--
 pkgs/by-name/po/polybar/package.nix                      | 4 ++--
 pkgs/by-name/qd/qdelay/package.nix                       | 4 ++--
 pkgs/by-name/qm/qmplay2/package.nix                      | 4 ++--
 pkgs/by-name/qt/qtox/package.nix                         | 4 ++--
 pkgs/by-name/qu/quartus-prime-lite/package.nix           | 2 +-
 pkgs/by-name/re/remmina/package.nix                      | 4 ++--
 pkgs/by-name/re/renderdoc/package.nix                    | 4 ++--
 pkgs/by-name/re/retroarch-bare/package.nix               | 4 ++--
 pkgs/by-name/ro/roxterm/package.nix                      | 4 ++--
 pkgs/by-name/sf/sfizz-ui/package.nix                     | 3 ++-
 pkgs/by-name/sf/sfizz/package.nix                        | 3 ++-
 pkgs/by-name/sg/sg-323/package.nix                       | 4 ++--
 pkgs/by-name/sl/slstatus/package.nix                     | 4 ++--
 pkgs/by-name/sn/snes9x/package.nix                       | 4 ++--
 pkgs/by-name/so/socalabs-papu/package.nix                | 4 ++--
 pkgs/by-name/so/socalabs-rp2a03/package.nix              | 4 ++--
 pkgs/by-name/so/socalabs-sid/package.nix                 | 3 ++-
 pkgs/by-name/so/socalabs-sn76489/package.nix             | 4 ++--
 pkgs/by-name/so/socalabs-voc/package.nix                 | 4 ++--
 pkgs/by-name/so/solvespace/package.nix                   | 3 ++-
 pkgs/by-name/st/strawberry/package.nix                   | 4 ++--
 pkgs/by-name/su/sunshine/package.nix                     | 3 ++-
 pkgs/by-name/te/tenacity/package.nix                     | 4 ++--
 pkgs/by-name/te/tetraproc/package.nix                    | 3 ++-
 pkgs/by-name/ti/tint2/package.nix                        | 4 ++--
 pkgs/by-name/to/touchegg/package.nix                     | 3 ++-
 pkgs/by-name/vl/vlang/package.nix                        | 4 ++--
 pkgs/by-name/vm/vmware-workstation/package.nix           | 3 ++-
 pkgs/by-name/vu/vulkan-cts/package.nix                   | 4 ++--
 pkgs/by-name/vu/vulkan-tools-lunarg/package.nix          | 4 ++--
 pkgs/by-name/vu/vulkan-tools/package.nix                 | 4 ++--
 pkgs/by-name/vu/vulkan-validation-layers/package.nix     | 4 ++--
 pkgs/by-name/wa/wasistlos/package.nix                    | 3 ++-
 pkgs/by-name/wl/wlay/package.nix                         | 4 ++--
 pkgs/by-name/xa/xarcan/package.nix                       | 4 ++--
 pkgs/by-name/xl/xlockmore/package.nix                    | 4 ++--
 pkgs/by-name/xs/xss-lock/package.nix                     | 4 ++--
 pkgs/by-name/xw/xwayland/package.nix                     | 4 ++--
 pkgs/by-name/yo/yoshimi/package.nix                      | 4 ++--
 pkgs/by-name/ze/zeal/package.nix                         | 4 ++--
 pkgs/data/themes/qtcurve/default.nix                     | 4 ++--
 pkgs/desktops/lxqt/libfm-qt/default.nix                  | 4 ++--
 pkgs/desktops/lxqt/lximage-qt/default.nix                | 4 ++--
 pkgs/desktops/lxqt/lxqt-config/default.nix               | 4 ++--
 pkgs/desktops/lxqt/lxqt-panel/default.nix                | 4 ++--
 pkgs/desktops/lxqt/lxqt-session/default.nix              | 4 ++--
 pkgs/desktops/lxqt/obconf-qt/default.nix                 | 4 ++--
 pkgs/desktops/lxqt/screengrab/default.nix                | 4 ++--
 pkgs/development/haskell-modules/configuration-nix.nix   | 2 +-
 pkgs/development/libraries/allegro/5.nix                 | 4 ++--
 .../libraries/kde-frameworks/kglobalaccel.nix            | 4 ++--
 .../libraries/kde-frameworks/kwindowsystem/default.nix   | 4 ++--
 .../libraries/qt-6/modules/qtbase/default.nix            | 3 ++-
 pkgs/development/libraries/qwlroots/default.nix          | 3 ++-
 pkgs/development/r-modules/default.nix                   | 4 ++--
 pkgs/development/ruby-modules/gem-config/default.nix     | 9 +++++----
 pkgs/tools/admin/turbovnc/default.nix                    | 3 ++-
 pkgs/tools/inputmethods/fcitx5/default.nix               | 4 ++--
 pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix            | 4 ++--
 pkgs/tools/misc/ckb-next/default.nix                     | 4 ++--
 134 files changed, 266 insertions(+), 237 deletions(-)

diff --git a/pkgs/applications/audio/mmlgui/default.nix b/pkgs/applications/audio/mmlgui/default.nix
index 335c5eeb82a1..40ef6fa5ae23 100644
--- a/pkgs/applications/audio/mmlgui/default.nix
+++ b/pkgs/applications/audio/mmlgui/default.nix
@@ -8,7 +8,7 @@
   libvgm,
   libx11,
   libxau,
-  libXdmcp,
+  libxdmcp,
   cppunit,
 }:
 
@@ -57,7 +57,7 @@ stdenv.mkDerivation {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libxau
-    libXdmcp
+    libxdmcp
   ];
 
   checkInputs = [
diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
index 25a39b95fed5..5740b79c544c 100644
--- a/pkgs/applications/graphics/rawtherapee/default.nix
+++ b/pkgs/applications/graphics/rawtherapee/default.nix
@@ -19,7 +19,7 @@
   libpthread-stubs,
   gtkmm3,
   libxau,
-  libXdmcp,
+  libxdmcp,
   lcms2,
   libiptcdata,
   fftw,
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
     libpthread-stubs
     gtkmm3
     libxau
-    libXdmcp
+    libxdmcp
     lcms2
     libiptcdata
     fftw
diff --git a/pkgs/applications/misc/input-leap/default.nix b/pkgs/applications/misc/input-leap/default.nix
index d4711489a54d..3fb753c2f7c2 100644
--- a/pkgs/applications/misc/input-leap/default.nix
+++ b/pkgs/applications/misc/input-leap/default.nix
@@ -11,7 +11,7 @@
   libice,
   libsm,
   libx11,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXinerama,
   libXrandr,
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     libXtst
     libXinerama
     libXrandr
-    libXdmcp
+    libxdmcp
     libice
     libsm
   ]
diff --git a/pkgs/applications/misc/maliit-framework/default.nix b/pkgs/applications/misc/maliit-framework/default.nix
index 6bcc95825548..d80e8db43610 100644
--- a/pkgs/applications/misc/maliit-framework/default.nix
+++ b/pkgs/applications/misc/maliit-framework/default.nix
@@ -18,6 +18,7 @@
   util-linux,
   wayland,
   xorg,
+  libxdmcp,
 
   cmake,
   doxygen,
@@ -49,7 +50,7 @@ mkDerivation {
     pcre
     util-linux
     wayland
-    xorg.libXdmcp
+    libxdmcp
     xorg.libXtst
   ];
 
diff --git a/pkgs/applications/misc/opencpn/default.nix b/pkgs/applications/misc/opencpn/default.nix
index 84433d5492f4..1ec43b4f586c 100644
--- a/pkgs/applications/misc/opencpn/default.nix
+++ b/pkgs/applications/misc/opencpn/default.nix
@@ -44,6 +44,7 @@
   util-linux,
   wxGTK32,
   xorg,
+  libxdmcp,
   xz,
 }:
 
@@ -119,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
     libselinux
     libsepol
     util-linux
-    xorg.libXdmcp
+    libxdmcp
     xorg.libXtst
   ]
   ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform elfutils) [
diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 7f3fdd50345a..939085acc166 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -39,6 +39,7 @@
   ant,
   cups,
   xorg,
+  libxdmcp,
   libxaw,
   libx11,
   libpthread-stubs,
@@ -439,7 +440,7 @@ stdenv.mkDerivation (finalAttrs: {
       libtool
       libx11
       libxaw
-      xorg.libXdmcp
+      libxdmcp
       xorg.libXext
       xorg.libXi
       xorg.libXinerama
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 4c189f075ad5..f68b53e7ed03 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -102,7 +102,7 @@
   libXtst,
   libXfixes,
   xdpyinfo,
-  libXdmcp,
+  libxdmcp,
   dbusSupport ? true,
   dbus,
   joystickSupport ? true,
@@ -355,7 +355,7 @@ stdenv.mkDerivation (
       libXt
       libXmu
       libXext.dev
-      libXdmcp
+      libxdmcp
       libXinerama
       libXrandr.dev
       libXtst
diff --git a/pkgs/applications/video/natron/default.nix b/pkgs/applications/video/natron/default.nix
index a79bb1e575ae..7889794a06c1 100644
--- a/pkgs/applications/video/natron/default.nix
+++ b/pkgs/applications/video/natron/default.nix
@@ -12,7 +12,7 @@
   expat,
   extra-cmake-modules,
   glog,
-  libXdmcp,
+  libxdmcp,
   python312,
   wayland,
 }:
@@ -76,7 +76,7 @@ stdenv.mkDerivation {
     wayland
     glog
     ceres-solver
-    libXdmcp
+    libxdmcp
   ];
 
   postInstall = ''
diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 8509abe841b4..d336c02105c6 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -18,7 +18,7 @@
   libjack2,
   libxkbcommon,
   libpthread-stubs,
-  libXdmcp,
+  libxdmcp,
   qtbase,
   qtsvg,
   speex,
@@ -140,7 +140,7 @@ stdenv.mkDerivation (finalAttrs: {
     libv4l
     libxkbcommon
     libpthread-stubs
-    libXdmcp
+    libxdmcp
     qtbase
     qtsvg
     speex
diff --git a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
index 2aa52f51c24e..7c5f7d40bf1d 100644
--- a/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
+++ b/pkgs/applications/video/obs-studio/plugins/input-overlay.nix
@@ -8,6 +8,7 @@
   obs-studio,
   qtbase,
   xorg,
+  libxdmcp,
   libxau,
   libx11,
   libxkbcommon,
@@ -39,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     sdl3
     libx11
     libxau
-    xorg.libXdmcp
+    libxdmcp
     xorg.libXtst
     xorg.libXext
     xorg.libXi
diff --git a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
index 871e13c15b50..b4546c885f8e 100644
--- a/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
+++ b/pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix
@@ -11,7 +11,7 @@
   libffi,
   libx11,
   libxau,
-  libXdmcp,
+  libxdmcp,
   libxcb,
   vulkan-headers,
   vulkan-loader,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libffi
     libx11
     libxau
-    libXdmcp
+    libxdmcp
     libxcb
     vulkan-headers
     vulkan-loader
diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index 2fc41a669408..95fb40a17e7d 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -11,6 +11,7 @@
   pkg-config,
   gdk-pixbuf,
   xorg,
+  libxdmcp,
   libxau,
   libxshmfence,
   libxcb,
@@ -126,7 +127,7 @@ stdenv.mkDerivation rec {
     pango
     xcb-util-cursor
     libxau
-    xorg.libXdmcp
+    libxdmcp
     libxcb
     libxshmfence
     xorg.xcbutil
diff --git a/pkgs/applications/window-managers/hyprwm/hypr/default.nix b/pkgs/applications/window-managers/hyprwm/hypr/default.nix
index e447b45445a6..662e330df9a2 100644
--- a/pkgs/applications/window-managers/hyprwm/hypr/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hypr/default.nix
@@ -8,7 +8,7 @@
   gtkmm3,
   harfbuzz,
   libx11,
-  libXdmcp,
+  libxdmcp,
   libxcb,
   makeWrapper,
   pcre2,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtkmm3
     harfbuzz
     libx11
-    libXdmcp
+    libxdmcp
     libxcb
     pcre2
     xcbutilcursor
diff --git a/pkgs/applications/window-managers/jwm/default.nix b/pkgs/applications/window-managers/jwm/default.nix
index 7002704ee329..44b779c5588c 100644
--- a/pkgs/applications/window-managers/jwm/default.nix
+++ b/pkgs/applications/window-managers/jwm/default.nix
@@ -10,7 +10,7 @@
   gettext,
   libx11,
   libxau,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXft,
   libXinerama,
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     freetype
     libx11
     libxau
-    libXdmcp
+    libxdmcp
     libXext
     libXft
     libXinerama
diff --git a/pkgs/by-name/ai/airwin2rack/package.nix b/pkgs/by-name/ai/airwin2rack/package.nix
index b08d28fe71fc..63d63e5764f4 100644
--- a/pkgs/by-name/ai/airwin2rack/package.nix
+++ b/pkgs/by-name/ai/airwin2rack/package.nix
@@ -9,6 +9,7 @@
   pkg-config,
   alsa-lib,
   xorg,
+  libxdmcp,
   libxcursor,
   libxcomposite,
   libx11,
@@ -109,7 +110,7 @@ stdenv.mkDerivation {
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
-    xorg.libXdmcp
+    libxdmcp
     libGLU
     libjack2
     freetype
diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 771643576542..7077277d0d9c 100644
--- a/pkgs/by-name/an/ansel/package.nix
+++ b/pkgs/by-name/an/ansel/package.nix
@@ -41,7 +41,7 @@
   libsysprof-capture,
   libthai,
   libwebp,
-  libXdmcp,
+  libxdmcp,
   libxkbcommon,
   libxml2,
   libXtst,
@@ -149,7 +149,7 @@ stdenv.mkDerivation {
     libsysprof-capture
     libthai
     libwebp
-    libXdmcp
+    libxdmcp
     libxkbcommon
     libxml2
     libXtst
diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
index 403e07a8c44a..2199e1804114 100644
--- a/pkgs/by-name/ar/arcan/package.nix
+++ b/pkgs/by-name/ar/arcan/package.nix
@@ -16,7 +16,7 @@
   libx11,
   libxau,
   libxcomposite,
-  libXdmcp,
+  libxdmcp,
   libXfixes,
   libdrm,
   libffi,
@@ -84,7 +84,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxau
     libxcomposite
-    libXdmcp
+    libxdmcp
     libXfixes
     libdrm
     libffi
diff --git a/pkgs/by-name/ar/argyllcms/package.nix b/pkgs/by-name/ar/argyllcms/package.nix
index 9cb572b3190b..ba366abe9a84 100644
--- a/pkgs/by-name/ar/argyllcms/package.nix
+++ b/pkgs/by-name/ar/argyllcms/package.nix
@@ -14,7 +14,7 @@
   libpng,
   libXScrnSaver,
   writeText,
-  libXdmcp,
+  libxdmcp,
   libxau,
   lib,
   openssl,
@@ -143,7 +143,7 @@ stdenv.mkDerivation rec {
     libXext
     libXrender
     libXScrnSaver
-    libXdmcp
+    libxdmcp
     libxau
     openssl
   ];
diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
index 25b0efa9a24d..41cdc2b316bc 100644
--- a/pkgs/by-name/ar/art/package.nix
+++ b/pkgs/by-name/ar/art/package.nix
@@ -18,7 +18,7 @@
   libpthread-stubs,
   gtkmm3,
   libxau,
-  libXdmcp,
+  libxdmcp,
   lcms2,
   libraw,
   libiptcdata,
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     libpthread-stubs
     gtkmm3
     libxau
-    libXdmcp
+    libxdmcp
     lcms2
     libraw
     libiptcdata
diff --git a/pkgs/by-name/ar/artyFX/package.nix b/pkgs/by-name/ar/artyFX/package.nix
index e0e737fad9c5..5146c33ef49f 100644
--- a/pkgs/by-name/ar/artyFX/package.nix
+++ b/pkgs/by-name/ar/artyFX/package.nix
@@ -6,7 +6,7 @@
   cmake,
   libjack2,
   libpthread-stubs,
-  libXdmcp,
+  libxdmcp,
   libxshmfence,
   libsndfile,
   lv2,
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
     cairomm
     libjack2
     libpthread-stubs
-    libXdmcp
+    libxdmcp
     libxshmfence
     libsndfile
     lv2
diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index 89b4349b79e8..1bf497fe70f1 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -41,7 +41,7 @@
   at-spi2-core,
   dbus,
   libepoxy,
-  libXdmcp,
+  libxdmcp,
   libXtst,
   libpthread-stubs,
   libsbsms_2_3_0,
@@ -135,7 +135,7 @@ stdenv.mkDerivation (finalAttrs: {
     at-spi2-core
     dbus
     libepoxy
-    libXdmcp
+    libxdmcp
     libXtst
     libpthread-stubs
     libxkbcommon
diff --git a/pkgs/by-name/bb/bb/package.nix b/pkgs/by-name/bb/bb/package.nix
index 55777e53c5f9..2041e2bbe59b 100644
--- a/pkgs/by-name/bb/bb/package.nix
+++ b/pkgs/by-name/bb/bb/package.nix
@@ -5,7 +5,7 @@
   autoreconfHook,
   aalib,
   ncurses,
-  xorg,
+  libxdmcp,
   libxau,
   libx11,
   libmikmod,
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     ncurses
     libmikmod
     libxau
-    xorg.libXdmcp
+    libxdmcp
     libx11
   ];
 
diff --git a/pkgs/by-name/be/bemenu/package.nix b/pkgs/by-name/be/bemenu/package.nix
index 6829a54a11cb..5fe1bbf2b9a2 100644
--- a/pkgs/by-name/be/bemenu/package.nix
+++ b/pkgs/by-name/be/bemenu/package.nix
@@ -18,6 +18,7 @@
   wayland-scanner,
   x11Support ? stdenv.hostPlatform.isLinux,
   xorg,
+  libxdmcp,
   libx11,
   libpthread-stubs,
   libxcb,
@@ -62,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     xorg.libXinerama
     xorg.libXft
-    xorg.libXdmcp
+    libxdmcp
     libpthread-stubs
     libxcb
   ];
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index 6bf6ff42f1d3..abc08e0172cc 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -35,7 +35,7 @@ let
             libxcb
             libxcomposite
             libxcursor
-            xorg.libXdmcp
+            libxdmcp
             xorg.libXext
             xorg.libXi
             xorg.libXinerama
diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index 9e51b3202771..25e6f97c1b12 100644
--- a/pkgs/by-name/cd/cdesktopenv/package.nix
+++ b/pkgs/by-name/cd/cdesktopenv/package.nix
@@ -15,7 +15,7 @@
   xbitmaps,
   libjpeg,
   libXmu,
-  libXdmcp,
+  libxdmcp,
   libXScrnSaver,
   bdftopcf,
   ncompress,
@@ -78,7 +78,7 @@ stdenv.mkDerivation rec {
     xbitmaps
     libjpeg
     libXmu
-    libXdmcp
+    libxdmcp
     libXScrnSaver
     tcl
     libxaw
diff --git a/pkgs/by-name/ce/celestegame/package.nix b/pkgs/by-name/ce/celestegame/package.nix
index 1f3f8f6cf271..bedf360da8f7 100644
--- a/pkgs/by-name/ce/celestegame/package.nix
+++ b/pkgs/by-name/ce/celestegame/package.nix
@@ -145,7 +145,7 @@ buildFHSEnv {
       xorg.libXScrnSaver
       xorg.libXxf86vm
       libxau
-      xorg.libXdmcp
+      libxdmcp
     ];
 
   targetPkgs = pkgs: [ celeste ];
diff --git a/pkgs/by-name/ch/chow-phaser/package.nix b/pkgs/by-name/ch/chow-phaser/package.nix
index 003074637f0a..1c9629bbc1a2 100644
--- a/pkgs/by-name/ch/chow-phaser/package.nix
+++ b/pkgs/by-name/ch/chow-phaser/package.nix
@@ -13,7 +13,7 @@
   lib,
   libGL,
   libxcursor,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXinerama,
   libXrandr,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libGL
     libxcursor
-    libXdmcp
+    libxdmcp
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/ch/chow-tape-model/package.nix b/pkgs/by-name/ch/chow-tape-model/package.nix
index 2a795100bba5..a549100a8a0f 100644
--- a/pkgs/by-name/ch/chow-tape-model/package.nix
+++ b/pkgs/by-name/ch/chow-tape-model/package.nix
@@ -12,7 +12,7 @@
   lib,
   libGL,
   libxcursor,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXinerama,
   libXrandr,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     libGL
     libxcursor
-    libXdmcp
+    libxdmcp
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/cl/clightd/package.nix b/pkgs/by-name/cl/clightd/package.nix
index 33fa4c4fd91f..b135c8e0a661 100644
--- a/pkgs/by-name/cl/clightd/package.nix
+++ b/pkgs/by-name/cl/clightd/package.nix
@@ -12,7 +12,7 @@
   libusb1,
   libjpeg,
   libmodule,
-  libXdmcp,
+  libxdmcp,
   util-linux,
   libpthread-stubs,
   enableDdc ? true,
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     libmodule
     libiio
 
-    libXdmcp
+    libxdmcp
     util-linux
     libpthread-stubs
   ]
diff --git a/pkgs/by-name/cp/cpu-x/package.nix b/pkgs/by-name/cp/cpu-x/package.nix
index 0817e99d435e..5d376f293378 100644
--- a/pkgs/by-name/cp/cpu-x/package.nix
+++ b/pkgs/by-name/cp/cpu-x/package.nix
@@ -17,7 +17,7 @@
   vulkan-headers,
   vulkan-loader,
   glfw,
-  libXdmcp,
+  libxdmcp,
   pcre,
   util-linux,
   libselinux,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     glfw
     opencl-headers
     ocl-icd
-    libXdmcp
+    libxdmcp
     pcre
     util-linux
     libselinux
diff --git a/pkgs/by-name/cr/crossfire-client/package.nix b/pkgs/by-name/cr/crossfire-client/package.nix
index 320ab72ee149..79ac50a254c0 100644
--- a/pkgs/by-name/cr/crossfire-client/package.nix
+++ b/pkgs/by-name/cr/crossfire-client/package.nix
@@ -14,7 +14,7 @@
   libpng,
   fribidi,
   harfbuzzFull,
-  xorg,
+  libxdmcp,
   libpthread-stubs,
   util-linux,
   curl,
@@ -51,7 +51,7 @@ stdenv.mkDerivation {
     fribidi
     harfbuzzFull
     libpthread-stubs
-    xorg.libXdmcp
+    libxdmcp
     curl
     SDL2
     SDL2_image
diff --git a/pkgs/by-name/ct/ctagdrc/package.nix b/pkgs/by-name/ct/ctagdrc/package.nix
index ed7e45507553..003df3512169 100644
--- a/pkgs/by-name/ct/ctagdrc/package.nix
+++ b/pkgs/by-name/ct/ctagdrc/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXinerama,
   libXrandr,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcursor
-    libXdmcp
+    libxdmcp
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/da/darktable/package.nix b/pkgs/by-name/da/darktable/package.nix
index 972eaa77ba5f..8639e7d21d08 100644
--- a/pkgs/by-name/da/darktable/package.nix
+++ b/pkgs/by-name/da/darktable/package.nix
@@ -68,7 +68,7 @@
   libselinux,
   libsepol,
   libx11,
-  libXdmcp,
+  libxdmcp,
   libxkbcommon,
   libXtst,
   ocl-icd,
@@ -154,7 +154,7 @@ stdenv.mkDerivation rec {
     libselinux
     libsepol
     libx11
-    libXdmcp
+    libxdmcp
     libxkbcommon
     libXtst
     ocl-icd
diff --git a/pkgs/by-name/di/dillo-plus/package.nix b/pkgs/by-name/di/dillo-plus/package.nix
index e6032ba38c95..f1caa7955ea2 100644
--- a/pkgs/by-name/di/dillo-plus/package.nix
+++ b/pkgs/by-name/di/dillo-plus/package.nix
@@ -6,7 +6,7 @@
   giflib,
   libjpeg,
   libpng,
-  libXdmcp,
+  libxdmcp,
   openssl,
   pkg-config,
   wget,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     giflib
     libjpeg
     libpng
-    libXdmcp
+    libxdmcp
     openssl
   ];
 
diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
index a15859c43049..de7b8e9790a5 100644
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -17,7 +17,7 @@
   libGL,
   libGLU,
   libsm,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXinerama,
   libXrandr,
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libGLU
     libsm
-    libXdmcp
+    libxdmcp
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/do/dolphin-emu/package.nix b/pkgs/by-name/do/dolphin-emu/package.nix
index 3edb8c1be552..1243a9a420d9 100644
--- a/pkgs/by-name/do/dolphin-emu/package.nix
+++ b/pkgs/by-name/do/dolphin-emu/package.nix
@@ -21,7 +21,7 @@
   glslang,
   gtest,
   hidapi,
-  libXdmcp,
+  libxdmcp,
   libpulseaudio,
   libspng,
   libusb1,
@@ -94,7 +94,7 @@ stdenv.mkDerivation (finalAttrs: {
     glslang
     gtest
     hidapi
-    libXdmcp
+    libxdmcp
     libpulseaudio
     libspng
     libusb1
diff --git a/pkgs/by-name/en/entangle/package.nix b/pkgs/by-name/en/entangle/package.nix
index 88826ecb4d3e..025ad1924c8b 100644
--- a/pkgs/by-name/en/entangle/package.nix
+++ b/pkgs/by-name/en/entangle/package.nix
@@ -36,6 +36,7 @@
   udev,
   util-linux,
   xorg,
+  libxdmcp,
   zstd,
 }:
 
@@ -107,7 +108,7 @@ stdenv.mkDerivation (finalAttrs: {
     udev
     util-linux
     zstd
-    xorg.libXdmcp
+    libxdmcp
     xorg.libXtst
   ];
 
diff --git a/pkgs/by-name/eq/eq10q/package.nix b/pkgs/by-name/eq/eq10q/package.nix
index 8e79a5961419..377268ae9e49 100644
--- a/pkgs/by-name/eq/eq10q/package.nix
+++ b/pkgs/by-name/eq/eq10q/package.nix
@@ -9,7 +9,7 @@
   libxcb,
   lv2,
   pkg-config,
-  xorg,
+  libxdmcp,
   libpthread-stubs,
   libxshmfence,
 }:
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     libxcb
     lv2
     libpthread-stubs
-    xorg.libXdmcp
+    libxdmcp
     libxshmfence
   ];
 
diff --git a/pkgs/by-name/fa/fastfetch/package.nix b/pkgs/by-name/fa/fastfetch/package.nix
index 8c2618019815..7fb8d7a33b28 100644
--- a/pkgs/by-name/fa/fastfetch/package.nix
+++ b/pkgs/by-name/fa/fastfetch/package.nix
@@ -36,6 +36,7 @@
   wayland,
   xfconf,
   xorg,
+  libxdmcp,
   libxau,
   yyjson,
   zlib,
@@ -171,7 +172,7 @@ stdenv.mkDerivation (finalAttrs: {
           libxcb
           # Required by libxcb messages
           libxau
-          xorg.libXdmcp
+          libxdmcp
           xorg.libXext
         ]
         ++ lib.optionals xfceSupport [
diff --git a/pkgs/by-name/fc/fceux/package.nix b/pkgs/by-name/fc/fceux/package.nix
index 755c78accc83..bc75054d3b11 100644
--- a/pkgs/by-name/fc/fceux/package.nix
+++ b/pkgs/by-name/fc/fceux/package.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   ffmpeg,
   libx11,
-  libXdmcp,
+  libxdmcp,
   libxcb,
   lua5_1,
   minizip,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL2
     ffmpeg
     libx11
-    libXdmcp
+    libxdmcp
     libxcb
     lua5_1
     minizip
diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index 02f610487fd9..5f7f073500c9 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -22,7 +22,7 @@
   libx11,
   libxcursor,
   libxdamage,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXi,
   libXinerama,
@@ -120,7 +120,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcursor
     libxdamage
-    libXdmcp
+    libxdmcp
     libXext
     libXi
     libXinerama
diff --git a/pkgs/by-name/fr/fricas/package.nix b/pkgs/by-name/fr/fricas/package.nix
index c94191a758a4..902a22e656d0 100644
--- a/pkgs/by-name/fr/fricas/package.nix
+++ b/pkgs/by-name/fr/fricas/package.nix
@@ -9,7 +9,7 @@
   libsm,
   libXt,
   libxau,
-  libXdmcp,
+  libxdmcp,
 }:
 
 stdenv.mkDerivation rec {
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
     libsm
     libXt
     libxau
-    libXdmcp
+    libxdmcp
   ];
 
   # Remove when updating to next version
diff --git a/pkgs/by-name/gd/gdm/package.nix b/pkgs/by-name/gd/gdm/package.nix
index cec264895489..72a3fe6d97e4 100644
--- a/pkgs/by-name/gd/gdm/package.nix
+++ b/pkgs/by-name/gd/gdm/package.nix
@@ -12,7 +12,7 @@
   itstool,
   accountsservice,
   libx11,
-  libXdmcp,
+  libxdmcp,
   libxcb,
   gnome,
   systemd,
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     keyutils
     libx11
-    libXdmcp
+    libxdmcp
     libxcb
     libgudev
     libselinux
diff --git a/pkgs/by-name/gr/gromit-mpx/package.nix b/pkgs/by-name/gr/gromit-mpx/package.nix
index fa1c855b8bcf..ea65d36cb5f2 100644
--- a/pkgs/by-name/gr/gromit-mpx/package.nix
+++ b/pkgs/by-name/gr/gromit-mpx/package.nix
@@ -8,7 +8,7 @@
   glib,
   libappindicator-gtk3,
   libpthread-stubs,
-  xorg,
+  libxdmcp,
   libxkbcommon,
   libepoxy,
   at-spi2-core,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     libappindicator-gtk3
     libpthread-stubs
-    xorg.libXdmcp
+    libxdmcp
     libxkbcommon
     libepoxy
     at-spi2-core
diff --git a/pkgs/by-name/ha/hardinfo2/package.nix b/pkgs/by-name/ha/hardinfo2/package.nix
index 63c8658cdc9f..140e5798987a 100644
--- a/pkgs/by-name/ha/hardinfo2/package.nix
+++ b/pkgs/by-name/ha/hardinfo2/package.nix
@@ -25,7 +25,7 @@
   libsysprof-capture,
   libthai,
   libxkbcommon,
-  libXdmcp,
+  libxdmcp,
   libXtst,
   pcre2,
   sqlite,
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
     pcre2
     sqlite
     util-linux
-    libXdmcp
+    libxdmcp
     libXtst
     vulkan-headers
     wayland
diff --git a/pkgs/by-name/he/herbstluftwm/package.nix b/pkgs/by-name/he/herbstluftwm/package.nix
index f20b0571fc2f..5282effe3300 100644
--- a/pkgs/by-name/he/herbstluftwm/package.nix
+++ b/pkgs/by-name/he/herbstluftwm/package.nix
@@ -11,7 +11,7 @@
   libXrandr,
   libXft,
   libXrender,
-  libXdmcp,
+  libxdmcp,
   libXfixes,
   freetype,
   asciidoc,
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     libXrandr
     libXft
     libXrender
-    libXdmcp
+    libxdmcp
     libXfixes
     freetype
   ];
diff --git a/pkgs/by-name/hy/hybridreverb2/package.nix b/pkgs/by-name/hy/hybridreverb2/package.nix
index d080e06472cb..af49089fd471 100644
--- a/pkgs/by-name/hy/hybridreverb2/package.nix
+++ b/pkgs/by-name/hy/hybridreverb2/package.nix
@@ -12,7 +12,7 @@
   gtk3,
   pcre,
   libpthread-stubs,
-  libXdmcp,
+  libxdmcp,
   libxkbcommon,
   libepoxy,
   at-spi2-core,
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     gtk3
     pcre
     libpthread-stubs
-    libXdmcp
+    libxdmcp
     libxkbcommon
     libepoxy
     at-spi2-core
diff --git a/pkgs/by-name/hy/hyprland/package.nix b/pkgs/by-name/hy/hyprland/package.nix
index b5484317a4e3..46a4a47889c3 100644
--- a/pkgs/by-name/hy/hyprland/package.nix
+++ b/pkgs/by-name/hy/hyprland/package.nix
@@ -40,6 +40,7 @@
   wayland-protocols,
   wayland-scanner,
   xorg,
+  libxdmcp,
   libxcursor,
   libxcb,
   xwayland,
@@ -178,7 +179,7 @@ customStdenv.mkDerivation (finalAttrs: {
     (optionals customStdenv.hostPlatform.isMusl [ libexecinfo ])
     (optionals enableXWayland [
       libxcb
-      xorg.libXdmcp
+      libxdmcp
       xorg.xcbutilerrors
       xorg.xcbutilwm
       xwayland
diff --git a/pkgs/by-name/hy/hyprpicker/package.nix b/pkgs/by-name/hy/hyprpicker/package.nix
index e640542cd6d1..147def6b9ac3 100644
--- a/pkgs/by-name/hy/hyprpicker/package.nix
+++ b/pkgs/by-name/hy/hyprpicker/package.nix
@@ -15,7 +15,7 @@
   wayland,
   wayland-protocols,
   wayland-scanner,
-  libXdmcp,
+  libxdmcp,
   debug ? false,
 }:
 gcc15Stdenv.mkDerivation (finalAttrs: {
@@ -47,7 +47,7 @@ gcc15Stdenv.mkDerivation (finalAttrs: {
     wayland
     wayland-protocols
     wayland-scanner
-    libXdmcp
+    libxdmcp
   ];
 
   postInstall = ''
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index 8ef0a89696c1..feaa9377dde4 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -19,7 +19,7 @@
   libx11,
   libxcomposite,
   libxdamage,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXfixes,
   libXft,
@@ -76,7 +76,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxdamage
-    libXdmcp
+    libxdmcp
     libXext
     libXfixes
     libXft
diff --git a/pkgs/by-name/in/infamousPlugins/package.nix b/pkgs/by-name/in/infamousPlugins/package.nix
index c67de23fa57c..cec8c32215b7 100644
--- a/pkgs/by-name/in/infamousPlugins/package.nix
+++ b/pkgs/by-name/in/infamousPlugins/package.nix
@@ -7,7 +7,7 @@
   cmake,
   lv2,
   libpthread-stubs,
-  libXdmcp,
+  libxdmcp,
   libXft,
   ntk,
   pcre,
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     cairomm
     lv2
     libpthread-stubs
-    libXdmcp
+    libxdmcp
     libXft
     ntk
     pcre
diff --git a/pkgs/by-name/in/intel-media-sdk/package.nix b/pkgs/by-name/in/intel-media-sdk/package.nix
index d1e20d59cc56..18509b93aa2d 100644
--- a/pkgs/by-name/in/intel-media-sdk/package.nix
+++ b/pkgs/by-name/in/intel-media-sdk/package.nix
@@ -10,7 +10,7 @@
   libva,
   libx11,
   libxau,
-  libXdmcp,
+  libxdmcp,
   libpthread-stubs,
   fetchpatch,
 }:
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     libpciaccess
     libx11
     libxau
-    libXdmcp
+    libxdmcp
     libpthread-stubs
   ];
   nativeCheckInputs = [ gtest ];
diff --git a/pkgs/by-name/io/io/package.nix b/pkgs/by-name/io/io/package.nix
index 1bce2be773cb..8155d0e95f6c 100644
--- a/pkgs/by-name/io/io/package.nix
+++ b/pkgs/by-name/io/io/package.nix
@@ -30,7 +30,7 @@
   glfw,
   pkg-config,
   libpthread-stubs,
-  libXdmcp,
+  libxdmcp,
   libmemcached,
 }:
 
@@ -88,7 +88,7 @@ stdenv.mkDerivation {
     glfw
     openssl
     libpthread-stubs
-    libXdmcp
+    libxdmcp
     libmemcached
     python3
   ];
diff --git a/pkgs/by-name/ju/juce/package.nix b/pkgs/by-name/ju/juce/package.nix
index f57300ec78f8..3fef559f70f5 100644
--- a/pkgs/by-name/ju/juce/package.nix
+++ b/pkgs/by-name/ju/juce/package.nix
@@ -21,7 +21,7 @@
   libsepol,
   libthai,
   libdatrie,
-  libXdmcp,
+  libxdmcp,
   lerc,
   libxkbcommon,
   libepoxy,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     util-linuxMinimal
     libselinux
     libsepol
-    libXdmcp
+    libxdmcp
     libxkbcommon
     libXtst
   ];
diff --git a/pkgs/by-name/ki/kicad/base.nix b/pkgs/by-name/ki/kicad/base.nix
index 5fa7b320281d..c18f75c5b24b 100644
--- a/pkgs/by-name/ki/kicad/base.nix
+++ b/pkgs/by-name/ki/kicad/base.nix
@@ -19,7 +19,7 @@
   doxygen,
   graphviz,
   libpthread-stubs,
-  libXdmcp,
+  libxdmcp,
   unixODBC,
   libgit2,
   libsecret,
@@ -160,7 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     wxGTK
     gtk3
-    libXdmcp
+    libxdmcp
     gettext
     glew
     glm
diff --git a/pkgs/by-name/kn/knobkraft-orm/package.nix b/pkgs/by-name/kn/knobkraft-orm/package.nix
index c33071a73b34..b90917531b13 100644
--- a/pkgs/by-name/kn/knobkraft-orm/package.nix
+++ b/pkgs/by-name/kn/knobkraft-orm/package.nix
@@ -24,6 +24,7 @@
   libthai,
   libdatrie,
   xorg,
+  libxdmcp,
   lerc,
   libxkbcommon,
   libepoxy,
@@ -71,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsepol
     libthai
     libdatrie
-    xorg.libXdmcp
+    libxdmcp
     lerc
     libxkbcommon
     libepoxy
diff --git a/pkgs/by-name/le/legends-of-equestria/package.nix b/pkgs/by-name/le/legends-of-equestria/package.nix
index cefa6dbf2ce3..97ba732cc6cb 100644
--- a/pkgs/by-name/le/legends-of-equestria/package.nix
+++ b/pkgs/by-name/le/legends-of-equestria/package.nix
@@ -28,6 +28,7 @@
   libasyncns,
   pango,
   xorg,
+  libxdmcp,
   libxcursor,
   libxau,
   libx11,
@@ -73,7 +74,7 @@ let
     libx11
     libxcb
     libxau
-    xorg.libXdmcp
+    libxdmcp
     xorg.libXext
     libxcursor
     xorg.libXrender
diff --git a/pkgs/by-name/li/libclipboard/package.nix b/pkgs/by-name/li/libclipboard/package.nix
index 3b7818d0ebc0..b24ba87672e3 100644
--- a/pkgs/by-name/li/libclipboard/package.nix
+++ b/pkgs/by-name/li/libclipboard/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libxcb,
   libxau,
-  libXdmcp,
+  libxdmcp,
   lib,
 }:
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libxcb
     libxau
-    libXdmcp
+    libxdmcp
   ];
   nativeBuildInputs = [
     cmake
diff --git a/pkgs/by-name/li/libgaminggear/package.nix b/pkgs/by-name/li/libgaminggear/package.nix
index 7fdd25de5465..5d11ff8a1de0 100644
--- a/pkgs/by-name/li/libgaminggear/package.nix
+++ b/pkgs/by-name/li/libgaminggear/package.nix
@@ -11,7 +11,7 @@
   libnotify,
   pcre,
   sqlite,
-  xorg,
+  libxdmcp,
   libpthread-stubs,
   harfbuzz,
 }:
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     libnotify
     pcre
     sqlite
-    xorg.libXdmcp
+    libxdmcp
     libpthread-stubs
   ];
 
diff --git a/pkgs/by-name/li/libuiohook/package.nix b/pkgs/by-name/li/libuiohook/package.nix
index 7f6998dfc8bc..28cbf021d4f7 100644
--- a/pkgs/by-name/li/libuiohook/package.nix
+++ b/pkgs/by-name/li/libuiohook/package.nix
@@ -10,6 +10,7 @@
   libxkbcommon,
   xinput,
   xorg,
+  libxdmcp,
   libxau,
   libxkbfile,
 }:
@@ -36,7 +37,7 @@ stdenv.mkDerivation rec {
     libxkbcommon
     xinput
     libxau
-    xorg.libXdmcp
+    libxdmcp
     xorg.libXi
     xorg.libXinerama
     xorg.libXt
diff --git a/pkgs/by-name/li/libvdpau-va-gl/package.nix b/pkgs/by-name/li/libvdpau-va-gl/package.nix
index 443f6c46a877..eee184294228 100644
--- a/pkgs/by-name/li/libvdpau-va-gl/package.nix
+++ b/pkgs/by-name/li/libvdpau-va-gl/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libpthread-stubs,
   libxau,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libvdpau,
   glib,
@@ -35,7 +35,7 @@ stdenv.mkDerivation {
     libx11
     libpthread-stubs
     libxau
-    libXdmcp
+    libxdmcp
     libXext
     libvdpau
     glib
diff --git a/pkgs/by-name/li/lightdm-enso-os-greeter/package.nix b/pkgs/by-name/li/lightdm-enso-os-greeter/package.nix
index a3f8ce781be7..91bbedc0e5dd 100644
--- a/pkgs/by-name/li/lightdm-enso-os-greeter/package.nix
+++ b/pkgs/by-name/li/lightdm-enso-os-greeter/package.nix
@@ -8,7 +8,7 @@
   dbus,
   pcre,
   libepoxy,
-  xorg,
+  libxdmcp,
   libx11,
   libpthread-stubs,
   at-spi2-core,
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
     libgee
     libx11
     lightdm
-    xorg.libXdmcp
+    libxdmcp
     gdk-pixbuf
     clutter-gtk
     libxklavier
diff --git a/pkgs/by-name/li/lightdm/package.nix b/pkgs/by-name/li/lightdm/package.nix
index 49931a0ba5ed..3b250902fc43 100644
--- a/pkgs/by-name/li/lightdm/package.nix
+++ b/pkgs/by-name/li/lightdm/package.nix
@@ -13,7 +13,7 @@
   libtool,
   libxcb,
   glib,
-  libXdmcp,
+  libxdmcp,
   itstool,
   intltool,
   libxklavier,
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     accountsservice
     audit
     glib
-    libXdmcp
+    libxdmcp
     libgcrypt
     libxcb
     libxklavier
diff --git a/pkgs/by-name/li/linux-wallpaperengine/package.nix b/pkgs/by-name/li/linux-wallpaperengine/package.nix
index 6278671279c9..02991e80a35e 100644
--- a/pkgs/by-name/li/linux-wallpaperengine/package.nix
+++ b/pkgs/by-name/li/linux-wallpaperengine/package.nix
@@ -19,7 +19,7 @@
   gmp,
   kissfftFloat,
   libxau,
-  libXdmcp,
+  libxdmcp,
   libXpm,
   libXrandr,
   libXxf86vm,
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     gmp
     kissfftFloat
     libxau
-    libXdmcp
+    libxdmcp
     libXpm
     libXrandr
     libXxf86vm
diff --git a/pkgs/by-name/lo/looking-glass-client/package.nix b/pkgs/by-name/lo/looking-glass-client/package.nix
index 52d4588dedd2..cb8f4cade421 100644
--- a/pkgs/by-name/lo/looking-glass-client/package.nix
+++ b/pkgs/by-name/lo/looking-glass-client/package.nix
@@ -23,7 +23,7 @@
   libXinerama,
   libxcursor,
   libXpresent,
-  libXdmcp,
+  libxdmcp,
 
   wayland,
   wayland-protocols,
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXpresent
     libXext
     libXrandr
-    libXdmcp
+    libxdmcp
   ]
   ++ lib.optionals waylandSupport [
     libxkbcommon
diff --git a/pkgs/by-name/lu/luastatus/package.nix b/pkgs/by-name/lu/luastatus/package.nix
index 524d39ea84ce..435f20069fe8 100644
--- a/pkgs/by-name/lu/luastatus/package.nix
+++ b/pkgs/by-name/lu/luastatus/package.nix
@@ -14,7 +14,7 @@
   libnl,
   udev,
   libxau,
-  libXdmcp,
+  libxdmcp,
   pcre2,
   pcre,
   util-linux,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     xcbutil
     xcbutilwm
-    libXdmcp
+    libxdmcp
     libxau
     libpulseaudio
     libnl
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 529772bc7a77..f31e74c1b765 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -33,7 +33,7 @@ let
       xorg.libXmu
       libpthread-stubs
       xorg.libXext
-      xorg.libXdmcp
+      libxdmcp
       xorg.libXxf86vm
       xorg.libXinerama
       libsm
diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 3a51699e9f10..ea44d2aada06 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -29,7 +29,7 @@
   libv4l,
   libxau,
   libxcb,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXrandr,
   nix-update-script,
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     libv4l
     libxau
     libxcb
-    libXdmcp
+    libxdmcp
     libXext
     libXrandr
     onnxruntime
diff --git a/pkgs/by-name/mu/multivnc/package.nix b/pkgs/by-name/mu/multivnc/package.nix
index a17e323628c1..ac5ef0b50b92 100644
--- a/pkgs/by-name/mu/multivnc/package.nix
+++ b/pkgs/by-name/mu/multivnc/package.nix
@@ -18,6 +18,7 @@
   libthai,
   libdatrie,
   xorg,
+  libxdmcp,
   lerc,
   libxkbcommon,
   libepoxy,
@@ -84,7 +85,7 @@ stdenv.mkDerivation {
     lerc
     libxkbcommon
     libepoxy
-    xorg.libXdmcp
+    libxdmcp
     xorg.libXtst
   ];
 
diff --git a/pkgs/by-name/nx/nx-libs/package.nix b/pkgs/by-name/nx/nx-libs/package.nix
index f779a551ab43..0bc3c8a7ff30 100644
--- a/pkgs/by-name/nx/nx-libs/package.nix
+++ b/pkgs/by-name/nx/nx-libs/package.nix
@@ -12,6 +12,7 @@
   pkg-config,
   which,
   xorg,
+  libxdmcp,
   libxdamage,
   libxcomposite,
   font-util,
@@ -55,7 +56,7 @@ stdenv.mkDerivation rec {
     font-util
     libxcomposite
     libxdamage
-    xorg.libXdmcp
+    libxdmcp
     xorg.libXext
     xorg.libXfont2
     xorg.libXinerama
diff --git a/pkgs/by-name/op/openscad-unstable/package.nix b/pkgs/by-name/op/openscad-unstable/package.nix
index 48d47c9c87c0..fad9219bd2f2 100644
--- a/pkgs/by-name/op/openscad-unstable/package.nix
+++ b/pkgs/by-name/op/openscad-unstable/package.nix
@@ -38,7 +38,7 @@
   wayland,
   wayland-protocols,
   wrapGAppsHook3,
-  xorg,
+  libxdmcp,
   mimalloc,
   opencsg,
   ctestCheckHook,
@@ -106,7 +106,7 @@ clangStdenv.mkDerivation rec {
       qtmultimedia
     ]
     ++ lib.optionals clangStdenv.hostPlatform.isLinux [
-      xorg.libXdmcp
+      libxdmcp
       libice
       libsm
       wayland
diff --git a/pkgs/by-name/op/opentrack/package.nix b/pkgs/by-name/op/opentrack/package.nix
index ff563f2c97bb..3f0e59c1947a 100644
--- a/pkgs/by-name/op/opentrack/package.nix
+++ b/pkgs/by-name/op/opentrack/package.nix
@@ -12,7 +12,7 @@
   opencv4,
   procps,
   eigen,
-  libXdmcp,
+  libxdmcp,
   libevdev,
   makeDesktopItem,
   wineWowPackages,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     finalAttrs.aruco
     eigen
-    libXdmcp
+    libxdmcp
     libevdev
     onnxruntime
     opencv4
diff --git a/pkgs/by-name/pl/plugdata/package.nix b/pkgs/by-name/pl/plugdata/package.nix
index 72ce961f91c4..cce5ecfa8574 100644
--- a/pkgs/by-name/pl/plugdata/package.nix
+++ b/pkgs/by-name/pl/plugdata/package.nix
@@ -13,6 +13,7 @@
   zenity,
   curl,
   xorg,
+  libxdmcp,
   libxcursor,
   libx11,
   xvfb,
@@ -69,7 +70,7 @@ stdenv.mkDerivation {
     xorg.libXinerama
     xorg.libXrender
     xorg.libXrandr
-    xorg.libXdmcp
+    libxdmcp
     xorg.libXtst
     xvfb
     libsysprof-capture
diff --git a/pkgs/by-name/pl/pluginval/package.nix b/pkgs/by-name/pl/pluginval/package.nix
index 51fb091d43d0..cae045d5d1ab 100644
--- a/pkgs/by-name/pl/pluginval/package.nix
+++ b/pkgs/by-name/pl/pluginval/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXinerama,
   libXrandr,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcursor
-    libXdmcp
+    libxdmcp
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/po/polybar/package.nix b/pkgs/by-name/po/polybar/package.nix
index 3344c9cded83..45b8256b9a19 100644
--- a/pkgs/by-name/po/polybar/package.nix
+++ b/pkgs/by-name/po/polybar/package.nix
@@ -5,7 +5,7 @@
   fetchFromGitHub,
   fetchpatch,
   libuv,
-  libXdmcp,
+  libxdmcp,
   libpthread-stubs,
   libxcb,
   pcre,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     cairo
     libuv
-    libXdmcp
+    libxdmcp
     libpthread-stubs
     libxcb
     pcre
diff --git a/pkgs/by-name/qd/qdelay/package.nix b/pkgs/by-name/qd/qdelay/package.nix
index 1c76c828e24c..00c1db6cc60f 100644
--- a/pkgs/by-name/qd/qdelay/package.nix
+++ b/pkgs/by-name/qd/qdelay/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXinerama,
   libXrandr,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcursor
-    libXdmcp
+    libxdmcp
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/qm/qmplay2/package.nix b/pkgs/by-name/qm/qmplay2/package.nix
index 383cd0c4a0ff..b244cca806e8 100644
--- a/pkgs/by-name/qm/qmplay2/package.nix
+++ b/pkgs/by-name/qm/qmplay2/package.nix
@@ -7,7 +7,7 @@
   ffmpeg,
   fribidi,
   game-music-emu,
-  libXdmcp,
+  libxdmcp,
   libXv,
   libass,
   libcddb,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg
     fribidi
     game-music-emu
-    libXdmcp
+    libxdmcp
     libXv
     libass
     libcddb
diff --git a/pkgs/by-name/qt/qtox/package.nix b/pkgs/by-name/qt/qtox/package.nix
index cb404120325d..e78d0c027d30 100644
--- a/pkgs/by-name/qt/qtox/package.nix
+++ b/pkgs/by-name/qt/qtox/package.nix
@@ -8,7 +8,7 @@
   kdePackages,
   libtoxcore,
   libpthread-stubs,
-  libXdmcp,
+  libxdmcp,
   libXScrnSaver,
   ffmpeg,
   filter-audio,
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
     kdePackages.sonnet
     libtoxcore
     libpthread-stubs
-    libXdmcp
+    libxdmcp
     libXScrnSaver
     ffmpeg
     filter-audio
diff --git a/pkgs/by-name/qu/quartus-prime-lite/package.nix b/pkgs/by-name/qu/quartus-prime-lite/package.nix
index 2afe13a60058..6489ad69d0da 100644
--- a/pkgs/by-name/qu/quartus-prime-lite/package.nix
+++ b/pkgs/by-name/qu/quartus-prime-lite/package.nix
@@ -53,7 +53,7 @@ buildFHSEnv rec {
       libice
       libsm
       libxau
-      xorg.libXdmcp
+      libxdmcp
       xorg.libXScrnSaver
       libudev0-shim
       bzip2
diff --git a/pkgs/by-name/re/remmina/package.nix b/pkgs/by-name/re/remmina/package.nix
index afe92d338bf0..e11909347633 100644
--- a/pkgs/by-name/re/remmina/package.nix
+++ b/pkgs/by-name/re/remmina/package.nix
@@ -24,7 +24,7 @@
   libappindicator-gtk3,
   libvncserver,
   libpthread-stubs,
-  libXdmcp,
+  libxdmcp,
   libxkbcommon,
   libsecret,
   libsoup_3,
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     pcre2
     libvncserver
     libpthread-stubs
-    libXdmcp
+    libxdmcp
     libxkbcommon
     libsoup_3
     spice-protocol
diff --git a/pkgs/by-name/re/renderdoc/package.nix b/pkgs/by-name/re/renderdoc/package.nix
index 5eb038d83252..aba66916b67b 100644
--- a/pkgs/by-name/re/renderdoc/package.nix
+++ b/pkgs/by-name/re/renderdoc/package.nix
@@ -7,7 +7,7 @@
   cmake,
   fetchFromGitHub,
   fetchpatch,
-  libXdmcp,
+  libxdmcp,
   libglvnd,
   libpthread-stubs,
   makeWrapper,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libXdmcp
+    libxdmcp
     libpthread-stubs
     python312Packages.pyside2
     python312Packages.pyside2-tools
diff --git a/pkgs/by-name/re/retroarch-bare/package.nix b/pkgs/by-name/re/retroarch-bare/package.nix
index 5fa81fcf5a71..54a74ccc3e6e 100644
--- a/pkgs/by-name/re/retroarch-bare/package.nix
+++ b/pkgs/by-name/re/retroarch-bare/package.nix
@@ -16,7 +16,7 @@
   libpulseaudio,
   libv4l,
   libx11,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libxkbcommon,
   libxml2,
@@ -100,7 +100,7 @@ stdenv.mkDerivation rec {
     alsa-lib
     dbus
     libx11
-    libXdmcp
+    libxdmcp
     libXext
     libXxf86vm
     libdrm
diff --git a/pkgs/by-name/ro/roxterm/package.nix b/pkgs/by-name/ro/roxterm/package.nix
index 0c0a7f281104..91b4a14716db 100644
--- a/pkgs/by-name/ro/roxterm/package.nix
+++ b/pkgs/by-name/ro/roxterm/package.nix
@@ -9,7 +9,7 @@
   gtk3,
   harfbuzz,
   lib,
-  libXdmcp,
+  libxdmcp,
   libXtst,
   libepoxy,
   libpthread-stubs,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     glib
     gtk3
     harfbuzz
-    libXdmcp
+    libxdmcp
     libXtst
     libepoxy
     libpthread-stubs
diff --git a/pkgs/by-name/sf/sfizz-ui/package.nix b/pkgs/by-name/sf/sfizz-ui/package.nix
index a007401f3b05..34c47b1d2953 100644
--- a/pkgs/by-name/sf/sfizz-ui/package.nix
+++ b/pkgs/by-name/sf/sfizz-ui/package.nix
@@ -5,6 +5,7 @@
   libjack2,
   libsndfile,
   xorg,
+  libxdmcp,
   libxau,
   libx11,
   libxcb,
@@ -51,7 +52,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxau
     libxcb
-    xorg.libXdmcp
+    libxdmcp
     xorg.xcbutil
     xorg.xcbutilcursor
     xorg.xcbutilimage
diff --git a/pkgs/by-name/sf/sfizz/package.nix b/pkgs/by-name/sf/sfizz/package.nix
index e09be6d73bd7..55d73d269e58 100644
--- a/pkgs/by-name/sf/sfizz/package.nix
+++ b/pkgs/by-name/sf/sfizz/package.nix
@@ -5,6 +5,7 @@
   libjack2,
   libsndfile,
   xorg,
+  libxdmcp,
   libxau,
   libx11,
   libxcb,
@@ -45,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcb
     libxau
-    xorg.libXdmcp
+    libxdmcp
     xorg.xcbutil
     xorg.xcbutilcursor
     xorg.xcbutilrenderutil
diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
index af6e658007dd..d0a0adcdd529 100644
--- a/pkgs/by-name/sg/sg-323/package.nix
+++ b/pkgs/by-name/sg/sg-323/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXinerama,
   libXrandr,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcursor
-    libXdmcp
+    libxdmcp
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/sl/slstatus/package.nix b/pkgs/by-name/sl/slstatus/package.nix
index cc2a2faf72e5..1bf9c9330cf1 100644
--- a/pkgs/by-name/sl/slstatus/package.nix
+++ b/pkgs/by-name/sl/slstatus/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxcb,
   libxau,
-  libXdmcp,
+  libxdmcp,
   config,
   conf ? config.slstatus.conf or null,
   patches ? config.slstatus.patches or [ ],
@@ -42,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcb
     libxau
-    libXdmcp
+    libxdmcp
   ]
   ++ extraLibs;
 
diff --git a/pkgs/by-name/sn/snes9x/package.nix b/pkgs/by-name/sn/snes9x/package.nix
index 86c53fc769a0..765ee5284568 100644
--- a/pkgs/by-name/sn/snes9x/package.nix
+++ b/pkgs/by-name/sn/snes9x/package.nix
@@ -7,7 +7,7 @@
   gtkmm3,
   libGLX,
   libx11,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXinerama,
   libXrandr,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals withGtk [
     gtkmm3
     libepoxy
-    libXdmcp
+    libxdmcp
     libXrandr
     pcre2
     portaudio
diff --git a/pkgs/by-name/so/socalabs-papu/package.nix b/pkgs/by-name/so/socalabs-papu/package.nix
index f9654263d687..77bf2069f73e 100644
--- a/pkgs/by-name/so/socalabs-papu/package.nix
+++ b/pkgs/by-name/so/socalabs-papu/package.nix
@@ -13,7 +13,7 @@
   libXinerama,
   libXrandr,
   libXtst,
-  libXdmcp,
+  libxdmcp,
   libXext,
   xvfb,
   freetype,
@@ -71,7 +71,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXinerama
     libXrandr
     libXtst
-    libXdmcp
+    libxdmcp
     libXext
     xvfb
     libGL
diff --git a/pkgs/by-name/so/socalabs-rp2a03/package.nix b/pkgs/by-name/so/socalabs-rp2a03/package.nix
index c088cc2941e9..e872cbfce67e 100644
--- a/pkgs/by-name/so/socalabs-rp2a03/package.nix
+++ b/pkgs/by-name/so/socalabs-rp2a03/package.nix
@@ -13,7 +13,7 @@
   libXinerama,
   libXrandr,
   libXtst,
-  libXdmcp,
+  libxdmcp,
   libXext,
   xvfb,
   freetype,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXinerama
     libXrandr
     libXtst
-    libXdmcp
+    libxdmcp
     libXext
     xvfb
     libGL
diff --git a/pkgs/by-name/so/socalabs-sid/package.nix b/pkgs/by-name/so/socalabs-sid/package.nix
index ae85f204e52c..75865539ce37 100644
--- a/pkgs/by-name/so/socalabs-sid/package.nix
+++ b/pkgs/by-name/so/socalabs-sid/package.nix
@@ -8,6 +8,7 @@
   copyDesktopItems,
   makeDesktopItem,
   xorg,
+  libxdmcp,
   libxcursor,
   libxcomposite,
   libx11,
@@ -81,7 +82,7 @@ stdenv.mkDerivation {
     xorg.libXinerama
     xorg.libXrandr
     xorg.libXtst
-    xorg.libXdmcp
+    libxdmcp
     xvfb
     libGL
     libjack2
diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
index 42367c870850..53416d7fc01e 100644
--- a/pkgs/by-name/so/socalabs-sn76489/package.nix
+++ b/pkgs/by-name/so/socalabs-sn76489/package.nix
@@ -13,7 +13,7 @@
   libXinerama,
   libXrandr,
   libXtst,
-  libXdmcp,
+  libxdmcp,
   libXext,
   xvfb,
   freetype,
@@ -80,7 +80,7 @@ stdenv.mkDerivation {
     libXinerama
     libXrandr
     libXtst
-    libXdmcp
+    libxdmcp
     libXext
     xvfb
     libGL
diff --git a/pkgs/by-name/so/socalabs-voc/package.nix b/pkgs/by-name/so/socalabs-voc/package.nix
index a5ba7a53837c..f225623aaed5 100644
--- a/pkgs/by-name/so/socalabs-voc/package.nix
+++ b/pkgs/by-name/so/socalabs-voc/package.nix
@@ -13,7 +13,7 @@
   libXinerama,
   libXrandr,
   libXtst,
-  libXdmcp,
+  libxdmcp,
   libXext,
   xvfb,
   freetype,
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXinerama
     libXrandr
     libXtst
-    libXdmcp
+    libxdmcp
     libXext
     xvfb
     libGL
diff --git a/pkgs/by-name/so/solvespace/package.nix b/pkgs/by-name/so/solvespace/package.nix
index 00aa7b165cb9..a472e6059634 100644
--- a/pkgs/by-name/so/solvespace/package.nix
+++ b/pkgs/by-name/so/solvespace/package.nix
@@ -27,6 +27,7 @@
   pcre,
   util-linuxMinimal, # provides libmount
   xorg,
+  libxdmcp,
   libpthread-stubs,
   zlib,
 }:
@@ -72,7 +73,7 @@ stdenv.mkDerivation rec {
     pcre
     util-linuxMinimal
     libpthread-stubs
-    xorg.libXdmcp
+    libxdmcp
     xorg.libXtst
     zlib
   ];
diff --git a/pkgs/by-name/st/strawberry/package.nix b/pkgs/by-name/st/strawberry/package.nix
index 59e4e7025513..2dabd20aa1ac 100644
--- a/pkgs/by-name/st/strawberry/package.nix
+++ b/pkgs/by-name/st/strawberry/package.nix
@@ -10,7 +10,7 @@
   gst_all_1,
   kdsingleapplication,
   lib,
-  libXdmcp,
+  libxdmcp,
   libcdio,
   libebur128,
   libidn2,
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     fftw
     gnutls
     kdsingleapplication
-    libXdmcp
+    libxdmcp
     libcdio
     libebur128
     libidn2
diff --git a/pkgs/by-name/su/sunshine/package.nix b/pkgs/by-name/su/sunshine/package.nix
index df3b5fa6d0bf..001701f74995 100644
--- a/pkgs/by-name/su/sunshine/package.nix
+++ b/pkgs/by-name/su/sunshine/package.nix
@@ -12,6 +12,7 @@
   libevdev,
   libpulseaudio,
   xorg,
+  libxdmcp,
   libx11,
   libxcb,
   openssl,
@@ -154,7 +155,7 @@ stdenv'.mkDerivation (finalAttrs: {
     libsepol
     libthai
     libdatrie
-    xorg.libXdmcp
+    libxdmcp
     libxkbcommon
     libepoxy
     libva
diff --git a/pkgs/by-name/te/tenacity/package.nix b/pkgs/by-name/te/tenacity/package.nix
index 0c217be181d9..7de6a801598e 100644
--- a/pkgs/by-name/te/tenacity/package.nix
+++ b/pkgs/by-name/te/tenacity/package.nix
@@ -39,7 +39,7 @@
   at-spi2-core,
   dbus,
   libepoxy,
-  libXdmcp,
+  libxdmcp,
   libXtst,
   libpthread-stubs,
   libselinux,
@@ -167,7 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
     at-spi2-core
     dbus
     libepoxy
-    libXdmcp
+    libxdmcp
     libXtst
     libpthread-stubs
     libxkbcommon
diff --git a/pkgs/by-name/te/tetraproc/package.nix b/pkgs/by-name/te/tetraproc/package.nix
index e2188d828d3f..6e640280dc2e 100644
--- a/pkgs/by-name/te/tetraproc/package.nix
+++ b/pkgs/by-name/te/tetraproc/package.nix
@@ -14,6 +14,7 @@
   libsndfile,
   libxcb,
   xorg,
+  libxdmcp,
   libxau,
   libx11,
 }:
@@ -41,7 +42,7 @@ stdenv.mkDerivation rec {
     libxcb
     libx11
     libxau
-    xorg.libXdmcp
+    libxdmcp
     xorg.libXft
     xorg.libXrender
   ];
diff --git a/pkgs/by-name/ti/tint2/package.nix b/pkgs/by-name/ti/tint2/package.nix
index d29a57b9ea33..3cf1bd11b867 100644
--- a/pkgs/by-name/ti/tint2/package.nix
+++ b/pkgs/by-name/ti/tint2/package.nix
@@ -19,7 +19,7 @@
   libXrandr,
   librsvg,
   libpthread-stubs,
-  libXdmcp,
+  libxdmcp,
   libstartup_notification,
   wrapGAppsHook3,
   versionCheckHook,
@@ -72,7 +72,7 @@ stdenv.mkDerivation rec {
     libXrandr
     librsvg
     libpthread-stubs
-    libXdmcp
+    libxdmcp
     libstartup_notification
   ];
 
diff --git a/pkgs/by-name/to/touchegg/package.nix b/pkgs/by-name/to/touchegg/package.nix
index b51fa0622eaa..b42c71493794 100644
--- a/pkgs/by-name/to/touchegg/package.nix
+++ b/pkgs/by-name/to/touchegg/package.nix
@@ -9,6 +9,7 @@
   pugixml,
   cairo,
   xorg,
+  libxdmcp,
   libx11,
   libpthread-stubs,
   libxcb,
@@ -67,7 +68,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXtst
     xorg.libXrandr
     xorg.libXi
-    xorg.libXdmcp
+    libxdmcp
     libpthread-stubs
     libxcb
   ];
diff --git a/pkgs/by-name/vl/vlang/package.nix b/pkgs/by-name/vl/vlang/package.nix
index 54bdc4b978de..ef330235d743 100644
--- a/pkgs/by-name/vl/vlang/package.nix
+++ b/pkgs/by-name/vl/vlang/package.nix
@@ -8,7 +8,7 @@
   makeWrapper,
   upx,
   boehmgc,
-  xorg,
+  libxdmcp,
   libxau,
   libx11,
   xorgproto,
@@ -81,7 +81,7 @@ stdenv.mkDerivation {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libxau
-    xorg.libXdmcp
+    libxdmcp
     xorgproto
   ];
 
diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index 513208f91afb..678629a6358e 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -20,6 +20,7 @@
   libGL,
   numactl,
   xorg,
+  libxdmcp,
   libxdamage,
   libxcursor,
   libxcomposite,
@@ -116,7 +117,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcomposite
     libxcursor
     libxdamage
-    xorg.libXdmcp
+    libxdmcp
     xorg.libXext
     xorg.libXfixes
     xorg.libXft
diff --git a/pkgs/by-name/vu/vulkan-cts/package.nix b/pkgs/by-name/vu/vulkan-cts/package.nix
index ba53fb8ddd14..ab390744efa4 100644
--- a/pkgs/by-name/vu/vulkan-cts/package.nix
+++ b/pkgs/by-name/vu/vulkan-cts/package.nix
@@ -13,7 +13,7 @@
   libpng,
   libx11,
   libxau,
-  libXdmcp,
+  libxdmcp,
   libxcb,
   makeWrapper,
   mesa,
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpng
     libx11
     libxau
-    libXdmcp
+    libxdmcp
     libxcb
     vulkan-headers
     vulkan-utility-libraries
diff --git a/pkgs/by-name/vu/vulkan-tools-lunarg/package.nix b/pkgs/by-name/vu/vulkan-tools-lunarg/package.nix
index f56cdd9750f6..fd6322c59255 100644
--- a/pkgs/by-name/vu/vulkan-tools-lunarg/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools-lunarg/package.nix
@@ -8,7 +8,7 @@
   expat,
   jsoncpp,
   libx11,
-  libXdmcp,
+  libxdmcp,
   libXrandr,
   libffi,
   libxcb,
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     expat
     jsoncpp
     libx11
-    libXdmcp
+    libxdmcp
     libXrandr
     libffi
     libxcb
diff --git a/pkgs/by-name/vu/vulkan-tools/package.nix b/pkgs/by-name/vu/vulkan-tools/package.nix
index 841e6a093f3e..fff354c8abeb 100644
--- a/pkgs/by-name/vu/vulkan-tools/package.nix
+++ b/pkgs/by-name/vu/vulkan-tools/package.nix
@@ -11,7 +11,7 @@
   libx11,
   libxau,
   libxcb,
-  libXdmcp,
+  libxdmcp,
   libXrandr,
   vulkan-headers,
   vulkan-loader,
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     libx11
     libxau
     libxcb
-    libXdmcp
+    libxdmcp
     libXrandr
     wayland
     wayland-protocols
diff --git a/pkgs/by-name/vu/vulkan-validation-layers/package.nix b/pkgs/by-name/vu/vulkan-validation-layers/package.nix
index 370281833b4c..33f82a3a0abe 100644
--- a/pkgs/by-name/vu/vulkan-validation-layers/package.nix
+++ b/pkgs/by-name/vu/vulkan-validation-layers/package.nix
@@ -12,7 +12,7 @@
   libx11,
   libxau,
   libxcb,
-  libXdmcp,
+  libxdmcp,
   libXrandr,
   spirv-headers,
   spirv-tools,
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libxau
-    libXdmcp
+    libxdmcp
     libXrandr
     libffi
     libxcb
diff --git a/pkgs/by-name/wa/wasistlos/package.nix b/pkgs/by-name/wa/wasistlos/package.nix
index 3b5ae22e2e00..bb6a78e6a06a 100644
--- a/pkgs/by-name/wa/wasistlos/package.nix
+++ b/pkgs/by-name/wa/wasistlos/package.nix
@@ -24,6 +24,7 @@
   webkitgtk_4_1,
   wrapGAppsHook3,
   xorg,
+  libxdmcp,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -65,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     pcre2
     sqlite
     webkitgtk_4_1
-    xorg.libXdmcp
+    libxdmcp
     xorg.libXtst
   ];
 
diff --git a/pkgs/by-name/wl/wlay/package.nix b/pkgs/by-name/wl/wlay/package.nix
index e4bf50cc8194..2bacf54729d9 100644
--- a/pkgs/by-name/wl/wlay/package.nix
+++ b/pkgs/by-name/wl/wlay/package.nix
@@ -7,7 +7,7 @@
   glfw3,
   libx11,
   libxau,
-  libXdmcp,
+  libxdmcp,
   libepoxy,
   libffi,
   libxcb,
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
     glfw3
     libx11
     libxau
-    libXdmcp
+    libxdmcp
     libepoxy
     libffi
     libxcb
diff --git a/pkgs/by-name/xa/xarcan/package.nix b/pkgs/by-name/xa/xarcan/package.nix
index cb556064e3be..d02bddc19934 100644
--- a/pkgs/by-name/xa/xarcan/package.nix
+++ b/pkgs/by-name/xa/xarcan/package.nix
@@ -11,7 +11,7 @@
   libGL,
   libx11,
   libxau,
-  libXdmcp,
+  libxdmcp,
   libXfont2,
   libdrm,
   libgcrypt,
@@ -68,7 +68,7 @@ stdenv.mkDerivation (finalPackages: rec {
     libGL
     libx11
     libxau
-    libXdmcp
+    libxdmcp
     libXfont2
     libdrm
     libgcrypt
diff --git a/pkgs/by-name/xl/xlockmore/package.nix b/pkgs/by-name/xl/xlockmore/package.nix
index 7a3bacbbfb50..06f22158a31f 100644
--- a/pkgs/by-name/xl/xlockmore/package.nix
+++ b/pkgs/by-name/xl/xlockmore/package.nix
@@ -6,7 +6,7 @@
   libx11,
   libXext,
   libXinerama,
-  libXdmcp,
+  libxdmcp,
   libXt,
   autoreconfHook,
 }:
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     libx11
     libXext.dev
     libXinerama
-    libXdmcp
+    libxdmcp
     libXt
   ];
   nativeBuildInputs = [ autoreconfHook ];
diff --git a/pkgs/by-name/xs/xss-lock/package.nix b/pkgs/by-name/xs/xss-lock/package.nix
index 7274a84980f0..0b890a7c4470 100644
--- a/pkgs/by-name/xs/xss-lock/package.nix
+++ b/pkgs/by-name/xs/xss-lock/package.nix
@@ -8,7 +8,7 @@
   glib,
   libpthread-stubs,
   libxau,
-  libXdmcp,
+  libxdmcp,
   xcbutil,
   nixosTests,
 }:
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
     glib
     libpthread-stubs
     libxau
-    libXdmcp
+    libxdmcp
     xcbutil
   ];
 
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index 98ee44f80f24..e799379e8dd4 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -14,7 +14,7 @@
   libx11,
   libxau,
   libxaw,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXfixes,
   libXfont2,
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
     libx11
     libxau
     libxaw
-    libXdmcp
+    libxdmcp
     libXext
     libXfixes
     libXfont2
diff --git a/pkgs/by-name/yo/yoshimi/package.nix b/pkgs/by-name/yo/yoshimi/package.nix
index 902e3f3b75c5..dbabc2edc926 100644
--- a/pkgs/by-name/yo/yoshimi/package.nix
+++ b/pkgs/by-name/yo/yoshimi/package.nix
@@ -11,7 +11,7 @@
   libGLU,
   libjack2,
   libsndfile,
-  libXdmcp,
+  libxdmcp,
   lv2,
   minixml,
   pcre,
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     libGLU
     libjack2
     libsndfile
-    libXdmcp
+    libxdmcp
     lv2
     minixml
     pcre
diff --git a/pkgs/by-name/ze/zeal/package.nix b/pkgs/by-name/ze/zeal/package.nix
index 74623664194b..a8c1d170286b 100644
--- a/pkgs/by-name/ze/zeal/package.nix
+++ b/pkgs/by-name/ze/zeal/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   httplib,
   libarchive,
-  libXdmcp,
+  libxdmcp,
   libpthread-stubs,
   xcbutilkeysyms,
   qt6,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     httplib
-    libXdmcp
+    libxdmcp
     libarchive
     libpthread-stubs
     qt6.qtbase
diff --git a/pkgs/data/themes/qtcurve/default.nix b/pkgs/data/themes/qtcurve/default.nix
index df15b5379b9a..86b2590685de 100644
--- a/pkgs/data/themes/qtcurve/default.nix
+++ b/pkgs/data/themes/qtcurve/default.nix
@@ -22,7 +22,7 @@
   kiconthemes,
   libpthread-stubs,
   pcre,
-  libXdmcp,
+  libxdmcp,
   libx11,
   libxau, # X11 dependencies
   fetchpatch,
@@ -78,7 +78,7 @@ mkDerivation rec {
     frameworkintegration
     libpthread-stubs
     pcre
-    libXdmcp
+    libxdmcp
     libx11
     libxau
   ]
diff --git a/pkgs/desktops/lxqt/libfm-qt/default.nix b/pkgs/desktops/lxqt/libfm-qt/default.nix
index 19e005ac9e1d..f0c2c46d9c87 100644
--- a/pkgs/desktops/lxqt/libfm-qt/default.nix
+++ b/pkgs/desktops/lxqt/libfm-qt/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  libXdmcp,
+  libxdmcp,
   libexif,
   libfm,
   libpthread-stubs,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libXdmcp
+    libxdmcp
     libexif
     libfm
     libpthread-stubs
diff --git a/pkgs/desktops/lxqt/lximage-qt/default.nix b/pkgs/desktops/lxqt/lximage-qt/default.nix
index b6d0eb7cfe1e..72030d8d5df8 100644
--- a/pkgs/desktops/lxqt/lximage-qt/default.nix
+++ b/pkgs/desktops/lxqt/lximage-qt/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   pkg-config,
-  libXdmcp,
+  libxdmcp,
   libexif,
   libfm-qt,
   libpthread-stubs,
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    libXdmcp
+    libxdmcp
     libexif
     libfm-qt
     libpthread-stubs
diff --git a/pkgs/desktops/lxqt/lxqt-config/default.nix b/pkgs/desktops/lxqt/lxqt-config/default.nix
index fa22c3cb415d..8a67b7a2744e 100644
--- a/pkgs/desktops/lxqt/lxqt-config/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-config/default.nix
@@ -7,7 +7,7 @@
   kwindowsystem,
   libXScrnSaver,
   libxcursor,
-  libXdmcp,
+  libxdmcp,
   libkscreen,
   liblxqt,
   libpthread-stubs,
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
     kwindowsystem
     libXScrnSaver
     libxcursor
-    libXdmcp
+    libxdmcp
     libkscreen
     liblxqt
     libpthread-stubs
diff --git a/pkgs/desktops/lxqt/lxqt-panel/default.nix b/pkgs/desktops/lxqt/lxqt-panel/default.nix
index b09b1a7df3e7..f6c9b21750ab 100644
--- a/pkgs/desktops/lxqt/lxqt-panel/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-panel/default.nix
@@ -10,7 +10,7 @@
   kwindowsystem,
   layer-shell-qt,
   libxdamage,
-  libXdmcp,
+  libxdmcp,
   libXtst,
   libdbusmenu,
   liblxqt,
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
     kwindowsystem
     layer-shell-qt
     libxdamage
-    libXdmcp
+    libxdmcp
     libXtst
     libdbusmenu
     liblxqt
diff --git a/pkgs/desktops/lxqt/lxqt-session/default.nix b/pkgs/desktops/lxqt/lxqt-session/default.nix
index e3f885ffcd1e..1026c8fbdb98 100644
--- a/pkgs/desktops/lxqt/lxqt-session/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-session/default.nix
@@ -5,7 +5,7 @@
   cmake,
   kwindowsystem,
   layer-shell-qt,
-  libXdmcp,
+  libxdmcp,
   liblxqt,
   libpthread-stubs,
   libqtxdg,
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     kwindowsystem
     layer-shell-qt
-    libXdmcp
+    libxdmcp
     liblxqt
     libpthread-stubs
     libqtxdg
diff --git a/pkgs/desktops/lxqt/obconf-qt/default.nix b/pkgs/desktops/lxqt/obconf-qt/default.nix
index 8f77173f9c7a..31f2ef03909e 100644
--- a/pkgs/desktops/lxqt/obconf-qt/default.nix
+++ b/pkgs/desktops/lxqt/obconf-qt/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cmake,
   libsm,
-  libXdmcp,
+  libxdmcp,
   libpthread-stubs,
   lxqt-build-tools,
   openbox,
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libsm
-    libXdmcp
+    libxdmcp
     libpthread-stubs
     openbox
     pcre
diff --git a/pkgs/desktops/lxqt/screengrab/default.nix b/pkgs/desktops/lxqt/screengrab/default.nix
index 1414ed9973e4..caa8717adc43 100644
--- a/pkgs/desktops/lxqt/screengrab/default.nix
+++ b/pkgs/desktops/lxqt/screengrab/default.nix
@@ -7,7 +7,7 @@
   gitUpdater,
   kwindowsystem,
   layer-shell-qt,
-  libXdmcp,
+  libxdmcp,
   libpthread-stubs,
   libqtxdg,
   lxqt-build-tools,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     kwindowsystem
     layer-shell-qt
-    libXdmcp
+    libxdmcp
     libpthread-stubs
     libqtxdg
     qtbase
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
index 59d514fb1616..edd1a6ad5d01 100644
--- a/pkgs/development/haskell-modules/configuration-nix.nix
+++ b/pkgs/development/haskell-modules/configuration-nix.nix
@@ -715,7 +715,7 @@ builtins.intersectAttrs super {
   pcap = addExtraLibrary pkgs.libpcap super.pcap;
 
   # https://github.com/NixOS/nixpkgs/issues/53336
-  greenclip = addExtraLibrary pkgs.xorg.libXdmcp super.greenclip;
+  greenclip = addExtraLibrary pkgs.libxdmcp super.greenclip;
 
   # The cabal files for these libraries do not list the required system dependencies.
   libjwt-typed = addExtraLibrary pkgs.libjwt super.libjwt-typed;
diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index 4e4b1db84c0d..f2c7ce842a0a 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -21,7 +21,7 @@
   libwebp,
   libx11,
   libxcursor,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXfixes,
   libXi,
@@ -94,7 +94,7 @@ stdenv.mkDerivation rec {
     libpulseaudio
     libx11
     libxcursor
-    libXdmcp
+    libxdmcp
     libXext
     libXfixes
     libXi
diff --git a/pkgs/development/libraries/kde-frameworks/kglobalaccel.nix b/pkgs/development/libraries/kde-frameworks/kglobalaccel.nix
index 147dd2ebd0aa..766bc3dec3ed 100644
--- a/pkgs/development/libraries/kde-frameworks/kglobalaccel.nix
+++ b/pkgs/development/libraries/kde-frameworks/kglobalaccel.nix
@@ -10,7 +10,7 @@
   qtbase,
   qttools,
   qtx11extras,
-  libXdmcp,
+  libxdmcp,
 }:
 
 mkDerivation {
@@ -25,7 +25,7 @@ mkDerivation {
     kwindowsystem
     qttools
     qtx11extras
-    libXdmcp
+    libxdmcp
   ];
   outputs = [
     "out"
diff --git a/pkgs/development/libraries/kde-frameworks/kwindowsystem/default.nix b/pkgs/development/libraries/kde-frameworks/kwindowsystem/default.nix
index ff5da40077aa..dd94f7131e7c 100644
--- a/pkgs/development/libraries/kde-frameworks/kwindowsystem/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/kwindowsystem/default.nix
@@ -2,7 +2,7 @@
   mkDerivation,
   extra-cmake-modules,
   libpthread-stubs,
-  libXdmcp,
+  libxdmcp,
   qtbase,
   qttools,
   qtx11extras,
@@ -13,7 +13,7 @@ mkDerivation {
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [
     libpthread-stubs
-    libXdmcp
+    libxdmcp
     qttools
     qtx11extras
   ];
diff --git a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
index badb62f20fe2..09a1c494eae5 100644
--- a/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtbase/default.nix
@@ -14,6 +14,7 @@
   ninja,
   libproxy,
   xorg,
+  libxdmcp,
   zstd,
   double-conversion,
   util-linux,
@@ -156,7 +157,7 @@ stdenv.mkDerivation rec {
     xcbutilkeysyms
     xcbutilrenderutil
     xcbutilwm
-    xorg.libXdmcp
+    libxdmcp
     xorg.libXtst
     xorg.xcbutilcursor
     libepoxy
diff --git a/pkgs/development/libraries/qwlroots/default.nix b/pkgs/development/libraries/qwlroots/default.nix
index eab87539f1d9..27a791cc845d 100644
--- a/pkgs/development/libraries/qwlroots/default.nix
+++ b/pkgs/development/libraries/qwlroots/default.nix
@@ -15,6 +15,7 @@
   vulkan-loader,
   libinput,
   xorg,
+  libxdmcp,
   seatd,
   wlroots,
 }:
@@ -45,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgbm
     vulkan-loader
     libinput
-    xorg.libXdmcp
+    libxdmcp
     xorg.xcbutilerrors
     seatd
   ];
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 84293f4680d0..5f4e3d2040f1 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -541,7 +541,7 @@ let
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         expat
-        xorg.libXdmcp
+        libxdmcp
       ];
     GeneralizedWendland = [ pkgs.gsl ];
     ggiraph = [ pkgs.libpng.dev ];
@@ -1540,7 +1540,7 @@ let
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         expat
-        xorg.libXdmcp
+        libxdmcp
       ];
     HilbertVisGUI = [ pkgs.gtkmm2.dev ];
     textshaping = with pkgs; [
diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index 0f3b378cf6d6..e475eb427428 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -66,6 +66,7 @@
   lxc,
   libpcap,
   xorg,
+  libxdmcp,
   libpthread-stubs,
   gtk3,
   lerc,
@@ -182,7 +183,7 @@ in
       libsysprof-capture
       pcre2
       libpthread-stubs
-      xorg.libXdmcp
+      libxdmcp
     ];
   };
 
@@ -194,7 +195,7 @@ in
       libsysprof-capture
       pcre2
       libpthread-stubs
-      xorg.libXdmcp
+      libxdmcp
     ];
   };
 
@@ -565,7 +566,7 @@ in
       libthai
       pcre2
       libpthread-stubs
-      xorg.libXdmcp
+      libxdmcp
       xorg.libXtst
       libxkbcommon
       libepoxy
@@ -871,7 +872,7 @@ in
       libsysprof-capture
       pcre2
       libpthread-stubs
-      xorg.libXdmcp
+      libxdmcp
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
       libselinux
diff --git a/pkgs/tools/admin/turbovnc/default.nix b/pkgs/tools/admin/turbovnc/default.nix
index 666f17db39e1..e5cebec1029f 100644
--- a/pkgs/tools/admin/turbovnc/default.nix
+++ b/pkgs/tools/admin/turbovnc/default.nix
@@ -26,6 +26,7 @@
   xkbcomp,
   xkeyboard_config,
   xorg,
+  libxdmcp,
   libxdamage,
   libx11,
   libsm,
@@ -88,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libx11
     libxdamage # for -DTVNC_SYSTEMX11=1
-    xorg.libXdmcp # for -DTVNC_SYSTEMX11=1
+    libxdmcp # for -DTVNC_SYSTEMX11=1
     xorg.libXext
     xorg.libXfont2 # for -DTVNC_SYSTEMX11=1
     libxkbfile # for -DTVNC_SYSTEMX11=1
diff --git a/pkgs/tools/inputmethods/fcitx5/default.nix b/pkgs/tools/inputmethods/fcitx5/default.nix
index 4287ee5e00f6..55e190cef9e5 100644
--- a/pkgs/tools/inputmethods/fcitx5/default.nix
+++ b/pkgs/tools/inputmethods/fcitx5/default.nix
@@ -23,7 +23,7 @@
   libGL,
   libuuid,
   libselinux,
-  libXdmcp,
+  libxdmcp,
   libsepol,
   libxkbcommon,
   libthai,
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
     libuuid
     libselinux
     libsepol
-    libXdmcp
+    libxdmcp
     libxkbcommon
     xcbutil
     xcbutilwm
diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
index 3d7725904916..3ed12a347bfc 100644
--- a/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
+++ b/pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix
@@ -17,7 +17,7 @@
   libsepol,
   libthai,
   libdatrie,
-  libXdmcp,
+  libxdmcp,
   libxkbcommon,
   libepoxy,
   dbus,
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
     libsepol
     libthai
     libdatrie
-    libXdmcp
+    libxdmcp
     libxkbcommon
     libepoxy
     dbus
diff --git a/pkgs/tools/misc/ckb-next/default.nix b/pkgs/tools/misc/ckb-next/default.nix
index 61682c9b017c..ef05e041315c 100644
--- a/pkgs/tools/misc/ckb-next/default.nix
+++ b/pkgs/tools/misc/ckb-next/default.nix
@@ -10,7 +10,7 @@
   cmake,
   zlib,
   kmod,
-  libXdmcp,
+  libxdmcp,
   qttools,
   qtx11extras,
   libdbusmenu,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     udev
     qtbase
     zlib
-    libXdmcp
+    libxdmcp
     qttools
     qtx11extras
     libdbusmenu
