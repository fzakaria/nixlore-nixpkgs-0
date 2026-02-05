From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/31] various: rename references from libXdmcp to libxdmcp
Date: Thu, 05 Feb 2026 21:16:02 +0000
Message-ID: <487427.patch.2963d8870899@nixpkgs.nixlore.dev>
In-Reply-To: <487427@nixpkgs.nixlore.dev>
References: <487427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487427/commits/2963d8870899489514ed6248c6db7d70d2fa13b3
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/audio/mmlgui/default.nix                    | 4 ++--
 pkgs/applications/graphics/rawtherapee/default.nix            | 4 ++--
 pkgs/applications/video/kodi/unwrapped.nix                    | 4 ++--
 pkgs/applications/video/natron/default.nix                    | 4 ++--
 pkgs/applications/video/obs-studio/default.nix                | 4 ++--
 pkgs/applications/video/obs-studio/plugins/obs-vkcapture.nix  | 4 ++--
 pkgs/applications/window-managers/hyprwm/hypr/default.nix     | 4 ++--
 pkgs/applications/window-managers/jwm/default.nix             | 4 ++--
 pkgs/by-name/an/ansel/package.nix                             | 4 ++--
 pkgs/by-name/ar/arcan/package.nix                             | 4 ++--
 pkgs/by-name/ar/argyllcms/package.nix                         | 4 ++--
 pkgs/by-name/ar/art/package.nix                               | 4 ++--
 pkgs/by-name/ar/artyFX/package.nix                            | 4 ++--
 pkgs/by-name/au/audacity/package.nix                          | 4 ++--
 pkgs/by-name/cd/cdesktopenv/package.nix                       | 4 ++--
 pkgs/by-name/ch/chow-phaser/package.nix                       | 4 ++--
 pkgs/by-name/ch/chow-tape-model/package.nix                   | 4 ++--
 pkgs/by-name/ck/ckb-next/package.nix                          | 4 ++--
 pkgs/by-name/cl/clightd/package.nix                           | 4 ++--
 pkgs/by-name/cp/cpu-x/package.nix                             | 4 ++--
 pkgs/by-name/ct/ctagdrc/package.nix                           | 4 ++--
 pkgs/by-name/da/darktable/package.nix                         | 4 ++--
 pkgs/by-name/di/dillo-plus/package.nix                        | 4 ++--
 pkgs/by-name/do/dolphin-emu-primehack/package.nix             | 4 ++--
 pkgs/by-name/do/dolphin-emu/package.nix                       | 4 ++--
 pkgs/by-name/fc/fceux/package.nix                             | 4 ++--
 pkgs/by-name/fi/filtr/package.nix                             | 4 ++--
 pkgs/by-name/fr/freerdp/package.nix                           | 4 ++--
 pkgs/by-name/fr/fricas/package.nix                            | 4 ++--
 pkgs/by-name/ga/gate12/package.nix                            | 4 ++--
 pkgs/by-name/gd/gdm/package.nix                               | 4 ++--
 pkgs/by-name/ha/hardinfo2/package.nix                         | 4 ++--
 pkgs/by-name/he/herbstluftwm/package.nix                      | 4 ++--
 pkgs/by-name/hy/hybridreverb2/package.nix                     | 4 ++--
 pkgs/by-name/hy/hyprpicker/package.nix                        | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                             | 4 ++--
 pkgs/by-name/in/infamousPlugins/package.nix                   | 4 ++--
 pkgs/by-name/in/input-leap/package.nix                        | 4 ++--
 pkgs/by-name/in/intel-media-sdk/package.nix                   | 4 ++--
 pkgs/by-name/io/io/package.nix                                | 4 ++--
 pkgs/by-name/ju/juce/package.nix                              | 4 ++--
 pkgs/by-name/ki/kicad/base.nix                                | 4 ++--
 pkgs/by-name/li/libclipboard/package.nix                      | 4 ++--
 pkgs/by-name/li/libvdpau-va-gl/package.nix                    | 4 ++--
 pkgs/by-name/li/lightdm/package.nix                           | 4 ++--
 pkgs/by-name/li/linux-wallpaperengine/package.nix             | 4 ++--
 pkgs/by-name/lo/looking-glass-client/package.nix              | 4 ++--
 pkgs/by-name/lu/luastatus/package.nix                         | 4 ++--
 pkgs/by-name/mo/monado/package.nix                            | 4 ++--
 pkgs/by-name/op/opentrack/package.nix                         | 4 ++--
 pkgs/by-name/pl/plugdata/package.nix                          | 4 ++--
 pkgs/by-name/pl/pluginval/package.nix                         | 4 ++--
 pkgs/by-name/po/polybar/package.nix                           | 4 ++--
 pkgs/by-name/qd/qdelay/package.nix                            | 4 ++--
 pkgs/by-name/qm/qmplay2/package.nix                           | 4 ++--
 pkgs/by-name/qt/qtox/package.nix                              | 4 ++--
 pkgs/by-name/re/reevr/package.nix                             | 4 ++--
 pkgs/by-name/re/remmina/package.nix                           | 4 ++--
 pkgs/by-name/re/renderdoc/package.nix                         | 4 ++--
 pkgs/by-name/re/retroarch-bare/package.nix                    | 4 ++--
 pkgs/by-name/ro/roxterm/package.nix                           | 4 ++--
 pkgs/by-name/sg/sg-323/package.nix                            | 4 ++--
 pkgs/by-name/sl/slstatus/package.nix                          | 4 ++--
 pkgs/by-name/sn/snes9x/package.nix                            | 4 ++--
 pkgs/by-name/so/socalabs-papu/package.nix                     | 4 ++--
 pkgs/by-name/so/socalabs-rp2a03/package.nix                   | 4 ++--
 pkgs/by-name/so/socalabs-sn76489/package.nix                  | 4 ++--
 pkgs/by-name/so/socalabs-voc/package.nix                      | 4 ++--
 pkgs/by-name/st/strawberry/package.nix                        | 4 ++--
 pkgs/by-name/te/tenacity/package.nix                          | 4 ++--
 pkgs/by-name/ti/time12/package.nix                            | 4 ++--
 pkgs/by-name/ti/tint2/package.nix                             | 4 ++--
 pkgs/by-name/vu/vulkan-cts/package.nix                        | 4 ++--
 pkgs/by-name/vu/vulkan-tools-lunarg/package.nix               | 4 ++--
 pkgs/by-name/vu/vulkan-tools/package.nix                      | 4 ++--
 pkgs/by-name/vu/vulkan-validation-layers/package.nix          | 4 ++--
 pkgs/by-name/wl/wlay/package.nix                              | 4 ++--
 pkgs/by-name/xa/xarcan/package.nix                            | 4 ++--
 pkgs/by-name/xl/xlockmore/package.nix                         | 4 ++--
 pkgs/by-name/xs/xss-lock/package.nix                          | 4 ++--
 pkgs/by-name/xw/xwayland/package.nix                          | 4 ++--
 pkgs/by-name/yo/yoshimi/package.nix                           | 4 ++--
 pkgs/by-name/ze/zeal/package.nix                              | 4 ++--
 pkgs/data/themes/qtcurve/default.nix                          | 4 ++--
 pkgs/desktops/lxqt/libfm-qt/default.nix                       | 4 ++--
 pkgs/desktops/lxqt/lximage-qt/default.nix                     | 4 ++--
 pkgs/desktops/lxqt/lxqt-config/default.nix                    | 4 ++--
 pkgs/desktops/lxqt/lxqt-panel/default.nix                     | 4 ++--
 pkgs/desktops/lxqt/lxqt-session/default.nix                   | 4 ++--
 pkgs/desktops/lxqt/obconf-qt/default.nix                      | 4 ++--
 pkgs/desktops/lxqt/screengrab/default.nix                     | 4 ++--
 pkgs/development/libraries/allegro/5.nix                      | 4 ++--
 pkgs/development/libraries/kde-frameworks/kglobalaccel.nix    | 4 ++--
 .../libraries/kde-frameworks/kwindowsystem/default.nix        | 4 ++--
 pkgs/tools/inputmethods/fcitx5/default.nix                    | 4 ++--
 pkgs/tools/inputmethods/fcitx5/fcitx5-gtk.nix                 | 4 ++--
 96 files changed, 192 insertions(+), 192 deletions(-)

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
index 62e3f8a03e32..363137c4bdad 100644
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
diff --git a/pkgs/applications/window-managers/hyprwm/hypr/default.nix b/pkgs/applications/window-managers/hyprwm/hypr/default.nix
index eae988ee2ada..4aa1d9559d3b 100644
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
     libxcb-cursor
diff --git a/pkgs/applications/window-managers/jwm/default.nix b/pkgs/applications/window-managers/jwm/default.nix
index 1fd59dfcbef9..cbcffa77d5ff 100644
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
diff --git a/pkgs/by-name/an/ansel/package.nix b/pkgs/by-name/an/ansel/package.nix
index 13610ce0f511..2155a92d7112 100644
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
index fab93e66b9ab..915054748f72 100644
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
index 7df07a292a7f..a67e3d5e12e9 100644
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
@@ -77,7 +77,7 @@ stdenv.mkDerivation (finalAttrs: {
     libpthread-stubs
     gtkmm3
     libxau
-    libXdmcp
+    libxdmcp
     lcms2
     libraw
     libiptcdata
diff --git a/pkgs/by-name/ar/artyFX/package.nix b/pkgs/by-name/ar/artyFX/package.nix
index 68694583fe50..650b83b4dda1 100644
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
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     cairomm
     libjack2
     libpthread-stubs
-    libXdmcp
+    libxdmcp
     libxshmfence
     libsndfile
     lv2
diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index b876eadd8880..de55f0e63704 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -40,7 +40,7 @@
   at-spi2-core,
   dbus,
   libepoxy,
-  libXdmcp,
+  libxdmcp,
   libXtst,
   libpthread-stubs,
   libsbsms_2_3_0,
@@ -136,7 +136,7 @@ stdenv.mkDerivation (finalAttrs: {
     at-spi2-core
     dbus
     libepoxy
-    libXdmcp
+    libxdmcp
     libXtst
     libpthread-stubs
     libxkbcommon
diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index add750491586..74c1817f8c2f 100644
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
@@ -81,7 +81,7 @@ stdenv.mkDerivation (finalAttrs: {
     xbitmaps
     libjpeg
     libXmu
-    libXdmcp
+    libxdmcp
     libXScrnSaver
     tcl
     libxaw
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
diff --git a/pkgs/by-name/ck/ckb-next/package.nix b/pkgs/by-name/ck/ckb-next/package.nix
index 70f4db66cb5d..8825a524ee64 100644
--- a/pkgs/by-name/ck/ckb-next/package.nix
+++ b/pkgs/by-name/ck/ckb-next/package.nix
@@ -10,7 +10,7 @@
   cmake,
   zlib,
   kmod,
-  libXdmcp,
+  libxdmcp,
   gnused,
   withPulseaudio ? stdenv.hostPlatform.isLinux,
   libpulseaudio,
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
     udev
     qt6.qtbase
     zlib
-    libXdmcp
+    libxdmcp
     qt6.qttools
     qt6Packages.quazip
     qt6.qtwayland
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
index 26ed7385e549..396d05c500d1 100644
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
@@ -156,7 +156,7 @@ stdenv.mkDerivation rec {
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
diff --git a/pkgs/by-name/fi/filtr/package.nix b/pkgs/by-name/fi/filtr/package.nix
index d842de839d86..b5d7cabf3377 100644
--- a/pkgs/by-name/fi/filtr/package.nix
+++ b/pkgs/by-name/fi/filtr/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXinerama,
   libXrandr,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcursor
-    libXdmcp
+    libxdmcp
     libXext
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index e3227b9048da..73f16e2b915a 100644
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
index 708d93756e7c..ce16fc30721a 100644
--- a/pkgs/by-name/fr/fricas/package.nix
+++ b/pkgs/by-name/fr/fricas/package.nix
@@ -9,7 +9,7 @@
   libsm,
   libXt,
   libxau,
-  libXdmcp,
+  libxdmcp,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libXt
     libxau
-    libXdmcp
+    libxdmcp
   ];
 
   # Remove when updating to next version
diff --git a/pkgs/by-name/ga/gate12/package.nix b/pkgs/by-name/ga/gate12/package.nix
index 8db8aea4fac1..2c8554fc3792 100644
--- a/pkgs/by-name/ga/gate12/package.nix
+++ b/pkgs/by-name/ga/gate12/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXinerama,
   libXrandr,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcursor
-    libXdmcp
+    libxdmcp
     libXext
     libXinerama
     libXrandr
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
diff --git a/pkgs/by-name/ha/hardinfo2/package.nix b/pkgs/by-name/ha/hardinfo2/package.nix
index d28c1dd8dfff..4a4da290028d 100644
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
index ef8e96389537..7e44b660749a 100644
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
@@ -59,7 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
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
index b18c30b3252e..bce37bd2e442 100644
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
index 23d0fc4498db..f8436e2742d8 100644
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
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     cairomm
     lv2
     libpthread-stubs
-    libXdmcp
+    libxdmcp
     libXft
     ntk
     pcre
diff --git a/pkgs/by-name/in/input-leap/package.nix b/pkgs/by-name/in/input-leap/package.nix
index e614510da0bd..d9b36108d320 100644
--- a/pkgs/by-name/in/input-leap/package.nix
+++ b/pkgs/by-name/in/input-leap/package.nix
@@ -7,7 +7,7 @@
   libice,
   libsm,
   libx11,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXinerama,
   libXrandr,
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXtst
     libXinerama
     libXrandr
-    libXdmcp
+    libxdmcp
     libice
     libsm
   ]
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
diff --git a/pkgs/by-name/li/libclipboard/package.nix b/pkgs/by-name/li/libclipboard/package.nix
index adb082d8edb9..19ea043d8432 100644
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
index b28058e76703..33d2be56abc8 100644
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
index ab549472e20d..1c64f5602cf3 100644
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
     libxcb-util
     libxcb-wm
-    libXdmcp
+    libxdmcp
     libxau
     libpulseaudio
     libnl
diff --git a/pkgs/by-name/mo/monado/package.nix b/pkgs/by-name/mo/monado/package.nix
index 09cd685c6a69..c4338bc69bdf 100644
--- a/pkgs/by-name/mo/monado/package.nix
+++ b/pkgs/by-name/mo/monado/package.nix
@@ -28,7 +28,7 @@
   libv4l,
   libxau,
   libxcb,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXrandr,
   nix-update-script,
@@ -110,7 +110,7 @@ stdenv.mkDerivation (finalAttrs: {
     libv4l
     libxau
     libxcb
-    libXdmcp
+    libxdmcp
     libXext
     libXrandr
     onnxruntime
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
index f9f61c522d8b..d3689c18caec 100644
--- a/pkgs/by-name/pl/plugdata/package.nix
+++ b/pkgs/by-name/pl/plugdata/package.nix
@@ -15,7 +15,7 @@
   libXinerama,
   libXrender,
   libXrandr,
-  libXdmcp,
+  libxdmcp,
   libXtst,
   xvfb,
   freetype,
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXinerama
     libXrender
     libXrandr
-    libXdmcp
+    libxdmcp
     libXtst
     xvfb
     libjack2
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
index 6adee06b5ff5..d1375d9d8e20 100644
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
index dd0b982d6c4a..be747d8c3349 100644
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
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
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
index a63ce14c9b86..3dd1c1a7ca63 100644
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
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     kdePackages.sonnet
     libtoxcore
     libpthread-stubs
-    libXdmcp
+    libxdmcp
     libXScrnSaver
     ffmpeg
     filter-audio
diff --git a/pkgs/by-name/re/reevr/package.nix b/pkgs/by-name/re/reevr/package.nix
index 9414aa7ce852..134d8f4d4801 100644
--- a/pkgs/by-name/re/reevr/package.nix
+++ b/pkgs/by-name/re/reevr/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXinerama,
   libXrandr,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcursor
-    libXdmcp
+    libxdmcp
     libXext
     libXinerama
     libXrandr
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
index 77f31a75176b..e0f90546a776 100644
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
@@ -100,7 +100,7 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
index 254c52e7a719..bcefe31eab22 100644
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
index 430fa507a38e..90542e24ae41 100644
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
index 7e4982ef0574..81f8c370c520 100644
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
diff --git a/pkgs/by-name/so/socalabs-sn76489/package.nix b/pkgs/by-name/so/socalabs-sn76489/package.nix
index 3949acfd35b8..2ffb3385f51a 100644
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
index b241ad63a74e..412c58deb4d7 100644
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
diff --git a/pkgs/by-name/st/strawberry/package.nix b/pkgs/by-name/st/strawberry/package.nix
index fdb90a96947f..d315a82498fd 100644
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
diff --git a/pkgs/by-name/te/tenacity/package.nix b/pkgs/by-name/te/tenacity/package.nix
index b191502d57ec..8b4fd2152412 100644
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
@@ -166,7 +166,7 @@ stdenv.mkDerivation (finalAttrs: {
     at-spi2-core
     dbus
     libepoxy
-    libXdmcp
+    libxdmcp
     libXtst
     libpthread-stubs
     libxkbcommon
diff --git a/pkgs/by-name/ti/time12/package.nix b/pkgs/by-name/ti/time12/package.nix
index cae5514c0bb3..84726bc46993 100644
--- a/pkgs/by-name/ti/time12/package.nix
+++ b/pkgs/by-name/ti/time12/package.nix
@@ -10,7 +10,7 @@
   libx11,
   libxcomposite,
   libxcursor,
-  libXdmcp,
+  libxdmcp,
   libXext,
   libXinerama,
   libXrandr,
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxcomposite
     libxcursor
-    libXdmcp
+    libxdmcp
     libXext
     libXinerama
     libXrandr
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
index 9cb1c951e6fd..ff752f864944 100644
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
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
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
index 54fa6621ecb1..9696604519be 100644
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
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     libx11
     libxau
-    libXdmcp
+    libxdmcp
     libXrandr
     libffi
     libxcb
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
index 74cc0bbce65a..e854b7d1c5d8 100644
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
@@ -67,7 +67,7 @@ stdenv.mkDerivation (finalPackages: rec {
     libGL
     libx11
     libxau
-    libXdmcp
+    libxdmcp
     libXfont2
     libdrm
     libgcrypt
diff --git a/pkgs/by-name/xl/xlockmore/package.nix b/pkgs/by-name/xl/xlockmore/package.nix
index 45ceadc5933c..e3bde0524381 100644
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
index 9801cdc633ef..d7bc6bb63951 100644
--- a/pkgs/by-name/xs/xss-lock/package.nix
+++ b/pkgs/by-name/xs/xss-lock/package.nix
@@ -8,7 +8,7 @@
   glib,
   libpthread-stubs,
   libxau,
-  libXdmcp,
+  libxdmcp,
   libxcb-util,
   nixosTests,
 }:
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
     glib
     libpthread-stubs
     libxau
-    libXdmcp
+    libxdmcp
     libxcb-util
   ];
 
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index 55a8e39345c4..e6d968e1d236 100644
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
index 74244f62f152..ce576317e30f 100644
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
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libjack2
     libsndfile
-    libXdmcp
+    libxdmcp
     lv2
     minixml
     pcre
diff --git a/pkgs/by-name/ze/zeal/package.nix b/pkgs/by-name/ze/zeal/package.nix
index 58c0f78ef04c..5a751dced519 100644
--- a/pkgs/by-name/ze/zeal/package.nix
+++ b/pkgs/by-name/ze/zeal/package.nix
@@ -7,7 +7,7 @@
   pkg-config,
   httplib,
   libarchive,
-  libXdmcp,
+  libxdmcp,
   libpthread-stubs,
   libxcb-keysyms,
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
index dcaad0485184..ec54f282c635 100644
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
diff --git a/pkgs/tools/inputmethods/fcitx5/default.nix b/pkgs/tools/inputmethods/fcitx5/default.nix
index 9eb8b05a05fa..236be8942ad3 100644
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
     libxcb-util
     libxcb-wm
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
