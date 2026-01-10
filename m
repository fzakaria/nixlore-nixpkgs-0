From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] treewide: rename all references to xorg.libpthreadstubs to libpthread-stubs
Date: Sat, 10 Jan 2026 21:52:17 +0000
Message-ID: <478832.patch.b252a558776f@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/b252a558776f2ad0393558988867eb6948e98b33
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/emulators/libretro/cores/dolphin.nix   | 3 ++-
 pkgs/applications/graphics/rawtherapee/default.nix       | 4 ++--
 pkgs/applications/misc/pdfpc/default.nix                 | 4 ++--
 pkgs/applications/misc/peaclock/default.nix              | 4 ++--
 pkgs/applications/networking/dropbox/default.nix         | 2 +-
 pkgs/applications/networking/p2p/transmission/4.nix      | 4 ++--
 pkgs/applications/office/libreoffice/default.nix         | 3 ++-
 pkgs/applications/video/kodi/unwrapped.nix               | 4 ++--
 pkgs/applications/video/obs-studio/default.nix           | 4 ++--
 pkgs/applications/window-managers/awesome/default.nix    | 4 ++--
 pkgs/by-name/ar/art/package.nix                          | 4 ++--
 pkgs/by-name/ar/artyFX/package.nix                       | 4 ++--
 pkgs/by-name/au/audacity/package.nix                     | 4 ++--
 pkgs/by-name/be/bemenu/package.nix                       | 3 ++-
 pkgs/by-name/bo/bottles/package.nix                      | 2 +-
 pkgs/by-name/cl/clightd/package.nix                      | 4 ++--
 pkgs/by-name/cr/crossfire-client/package.nix             | 3 ++-
 pkgs/by-name/do/dolphin-emu-primehack/package.nix        | 4 ++--
 pkgs/by-name/dr/drumgizmo/package.nix                    | 4 ++--
 pkgs/by-name/em/embree/package.nix                       | 4 ++--
 pkgs/by-name/eq/eq10q/package.nix                        | 3 ++-
 pkgs/by-name/gr/gromit-mpx/package.nix                   | 4 ++--
 pkgs/by-name/hy/hybridreverb2/package.nix                | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                        | 4 ++--
 pkgs/by-name/in/infamousPlugins/package.nix              | 4 ++--
 pkgs/by-name/in/intel-media-sdk/package.nix              | 4 ++--
 pkgs/by-name/io/io/package.nix                           | 4 ++--
 pkgs/by-name/ki/kicad/base.nix                           | 4 ++--
 pkgs/by-name/li/libdrm/package.nix                       | 4 ++--
 pkgs/by-name/li/libgaminggear/package.nix                | 3 ++-
 pkgs/by-name/li/libvdpau-va-gl/package.nix               | 4 ++--
 pkgs/by-name/li/lightdm-enso-os-greeter/package.nix      | 3 ++-
 pkgs/by-name/lu/lutris/package.nix                       | 2 +-
 pkgs/by-name/ma/magma/package.nix                        | 4 ++--
 pkgs/by-name/mo/moonlight-embedded/package.nix           | 4 ++--
 pkgs/by-name/mp/mpv-unwrapped/package.nix                | 4 ++--
 pkgs/by-name/ne/neko/package.nix                         | 4 ++--
 pkgs/by-name/op/openrct2/package.nix                     | 4 ++--
 pkgs/by-name/pa/pari/package.nix                         | 6 +++---
 pkgs/by-name/pe/petrifoo/package.nix                     | 4 ++--
 pkgs/by-name/po/polybar/package.nix                      | 4 ++--
 pkgs/by-name/qt/qtox/package.nix                         | 4 ++--
 pkgs/by-name/re/remmina/package.nix                      | 4 ++--
 pkgs/by-name/re/renderdoc/package.nix                    | 4 ++--
 pkgs/by-name/ro/roxterm/package.nix                      | 4 ++--
 pkgs/by-name/so/solvespace/package.nix                   | 3 ++-
 pkgs/by-name/st/strawberry/package.nix                   | 4 ++--
 pkgs/by-name/te/tenacity/package.nix                     | 4 ++--
 pkgs/by-name/ti/tint2/package.nix                        | 4 ++--
 pkgs/by-name/to/touchegg/package.nix                     | 3 ++-
 pkgs/by-name/vi/visp/package.nix                         | 4 ++--
 pkgs/by-name/xs/xss-lock/package.nix                     | 4 ++--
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
 pkgs/development/libraries/allegro/5.nix                 | 4 ++--
 .../libraries/kde-frameworks/kwindowsystem/default.nix   | 4 ++--
 pkgs/development/libraries/qcoro/default.nix             | 4 ++--
 pkgs/development/libraries/webkitgtk/default.nix         | 4 ++--
 pkgs/development/ruby-modules/gem-config/default.nix     | 9 +++++----
 67 files changed, 135 insertions(+), 125 deletions(-)

diff --git a/pkgs/applications/emulators/libretro/cores/dolphin.nix b/pkgs/applications/emulators/libretro/cores/dolphin.nix
index 0d860ba5b1ae..c19d14b3dc9a 100644
--- a/pkgs/applications/emulators/libretro/cores/dolphin.nix
+++ b/pkgs/applications/emulators/libretro/cores/dolphin.nix
@@ -14,6 +14,7 @@
   sfml,
   udev,
   xorg,
+  libpthread-stubs,
   libxcb,
 }:
 mkLibretroCore {
@@ -48,7 +49,7 @@ mkLibretroCore {
     xorg.libXinerama
     xorg.libXrandr
     xorg.libXxf86vm
-    xorg.libpthreadstubs
+    libpthread-stubs
     libxcb
     xorg.xcbutil
   ];
diff --git a/pkgs/applications/graphics/rawtherapee/default.nix b/pkgs/applications/graphics/rawtherapee/default.nix
index e1d571e4dbd0..644aa457acba 100644
--- a/pkgs/applications/graphics/rawtherapee/default.nix
+++ b/pkgs/applications/graphics/rawtherapee/default.nix
@@ -16,7 +16,7 @@
   wrapGAppsHook3,
   makeWrapper,
   pixman,
-  libpthreadstubs,
+  libpthread-stubs,
   gtkmm3,
   libXau,
   libXdmcp,
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
     libepoxy
     libXtst
     pixman
-    libpthreadstubs
+    libpthread-stubs
     gtkmm3
     libXau
     libXdmcp
diff --git a/pkgs/applications/misc/pdfpc/default.nix b/pkgs/applications/misc/pdfpc/default.nix
index 8a43134d20d7..111109a18312 100644
--- a/pkgs/applications/misc/pdfpc/default.nix
+++ b/pkgs/applications/misc/pdfpc/default.nix
@@ -8,7 +8,7 @@
   gtk3,
   libgee,
   poppler,
-  libpthreadstubs,
+  libpthread-stubs,
   gstreamer,
   gst-plugins-base,
   gst-plugins-good,
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
           [ librsvg ]
         else
           [
-            libpthreadstubs
+            libpthread-stubs
             webkitgtk_4_1
           ];
     in
diff --git a/pkgs/applications/misc/peaclock/default.nix b/pkgs/applications/misc/peaclock/default.nix
index 7564bc874abe..daf65937b5b4 100644
--- a/pkgs/applications/misc/peaclock/default.nix
+++ b/pkgs/applications/misc/peaclock/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  libpthreadstubs,
+  libpthread-stubs,
   icu,
 }:
 
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ cmake ];
   buildInputs = [
-    libpthreadstubs
+    libpthread-stubs
     icu
   ];
 
diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index 1e3581f82332..0836b759f30f 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -84,7 +84,7 @@ buildFHSEnv {
       zlib
       libgbm
       libxshmfence
-      xorg.libpthreadstubs
+      libpthread-stubs
       libappindicator
     ];
 
diff --git a/pkgs/applications/networking/p2p/transmission/4.nix b/pkgs/applications/networking/p2p/transmission/4.nix
index 2774a4903eae..95650f52160f 100644
--- a/pkgs/applications/networking/p2p/transmission/4.nix
+++ b/pkgs/applications/networking/p2p/transmission/4.nix
@@ -26,7 +26,7 @@
   # Build options
   enableGTK3 ? false,
   gtkmm3,
-  xorg,
+  libpthread-stubs,
   wrapGAppsHook3,
   enableQt5 ? false,
   enableQt6 ? false,
@@ -167,7 +167,7 @@ stdenv.mkDerivation (finalAttrs: {
   )
   ++ optionals enableGTK3 [
     gtkmm3
-    xorg.libpthreadstubs
+    libpthread-stubs
   ]
   ++ optionals enableSystemd [ systemd ]
   ++ optionals stdenv.hostPlatform.isLinux [ inotify-tools ];
diff --git a/pkgs/applications/office/libreoffice/default.nix b/pkgs/applications/office/libreoffice/default.nix
index 3f6b1b49ff19..63d736a02a8c 100644
--- a/pkgs/applications/office/libreoffice/default.nix
+++ b/pkgs/applications/office/libreoffice/default.nix
@@ -39,6 +39,7 @@
   ant,
   cups,
   xorg,
+  libpthread-stubs,
   libxshmfence,
   fontforge,
   jre21_minimal,
@@ -456,7 +457,7 @@ stdenv.mkDerivation (finalAttrs: {
       libmspack
       libmwaw
       libodfgen
-      xorg.libpthreadstubs
+      libpthread-stubs
       librdf_redland
       librevenge
       librsvg
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index bf5f0a40752a..b4a87cee6961 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -81,7 +81,7 @@
   harfbuzz,
   lcms2,
   libidn2,
-  libpthreadstubs,
+  libpthread-stubs,
   libtasn1,
   libplist,
   p11-kit,
@@ -335,7 +335,7 @@ stdenv.mkDerivation (
       glib
       harfbuzz
       lcms2
-      libpthreadstubs
+      libpthread-stubs
       ffmpeg
       flatbuffers
       fstrcmp
diff --git a/pkgs/applications/video/obs-studio/default.nix b/pkgs/applications/video/obs-studio/default.nix
index 1a72ebc4eded..d54eeafd92cb 100644
--- a/pkgs/applications/video/obs-studio/default.nix
+++ b/pkgs/applications/video/obs-studio/default.nix
@@ -17,7 +17,7 @@
   jansson,
   libjack2,
   libxkbcommon,
-  libpthreadstubs,
+  libpthread-stubs,
   libXdmcp,
   qtbase,
   qtsvg,
@@ -139,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjack2
     libv4l
     libxkbcommon
-    libpthreadstubs
+    libpthread-stubs
     libXdmcp
     qtbase
     qtsvg
diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index 514e8245acc5..e755aba22b8f 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -15,7 +15,7 @@
   libxcb,
   libstartup_notification,
   libxdg_basedir,
-  libpthreadstubs,
+  libpthread-stubs,
   xcb-util-cursor,
   makeWrapper,
   pango,
@@ -117,7 +117,7 @@ stdenv.mkDerivation rec {
     dbus
     gdk-pixbuf
     luaEnv
-    libpthreadstubs
+    libpthread-stubs
     libstartup_notification
     libxdg_basedir
     lua
diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
index 403a4619c1a4..085c73bbd320 100644
--- a/pkgs/by-name/ar/art/package.nix
+++ b/pkgs/by-name/ar/art/package.nix
@@ -15,7 +15,7 @@
   libXtst,
   wrapGAppsHook3,
   pixman,
-  libpthreadstubs,
+  libpthread-stubs,
   gtkmm3,
   libXau,
   libXdmcp,
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
     libepoxy
     libXtst
     pixman
-    libpthreadstubs
+    libpthread-stubs
     gtkmm3
     libXau
     libXdmcp
diff --git a/pkgs/by-name/ar/artyFX/package.nix b/pkgs/by-name/ar/artyFX/package.nix
index d3219d8b3cdc..e0e737fad9c5 100644
--- a/pkgs/by-name/ar/artyFX/package.nix
+++ b/pkgs/by-name/ar/artyFX/package.nix
@@ -5,7 +5,7 @@
   cairomm,
   cmake,
   libjack2,
-  libpthreadstubs,
+  libpthread-stubs,
   libXdmcp,
   libxshmfence,
   libsndfile,
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     cairomm
     libjack2
-    libpthreadstubs
+    libpthread-stubs
     libXdmcp
     libxshmfence
     libsndfile
diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index 27cc3b3628df..89b4349b79e8 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -43,7 +43,7 @@
   libepoxy,
   libXdmcp,
   libXtst,
-  libpthreadstubs,
+  libpthread-stubs,
   libsbsms_2_3_0,
   libselinux,
   libsepol,
@@ -137,7 +137,7 @@ stdenv.mkDerivation (finalAttrs: {
     libepoxy
     libXdmcp
     libXtst
-    libpthreadstubs
+    libpthread-stubs
     libxkbcommon
     libselinux
     libsepol
diff --git a/pkgs/by-name/be/bemenu/package.nix b/pkgs/by-name/be/bemenu/package.nix
index cf1b40a4ac8e..982e16d29143 100644
--- a/pkgs/by-name/be/bemenu/package.nix
+++ b/pkgs/by-name/be/bemenu/package.nix
@@ -18,6 +18,7 @@
   wayland-scanner,
   x11Support ? stdenv.hostPlatform.isLinux,
   xorg,
+  libpthread-stubs,
   libxcb,
 }:
 
@@ -61,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXinerama
     xorg.libXft
     xorg.libXdmcp
-    xorg.libpthreadstubs
+    libpthread-stubs
     libxcb
   ];
 
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index b993994a157f..453d34509731 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -28,7 +28,7 @@ let
       let
         xorgDeps =
           pkgs: with pkgs; [
-            xorg.libpthreadstubs
+            libpthread-stubs
             xorg.libSM
             xorg.libX11
             xorg.libXaw
diff --git a/pkgs/by-name/cl/clightd/package.nix b/pkgs/by-name/cl/clightd/package.nix
index 0d4881e449f0..33fa4c4fd91f 100644
--- a/pkgs/by-name/cl/clightd/package.nix
+++ b/pkgs/by-name/cl/clightd/package.nix
@@ -14,7 +14,7 @@
   libmodule,
   libXdmcp,
   util-linux,
-  libpthreadstubs,
+  libpthread-stubs,
   enableDdc ? true,
   ddcutil,
   enableDpms ? true,
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
 
     libXdmcp
     util-linux
-    libpthreadstubs
+    libpthread-stubs
   ]
   ++ lib.optionals enableDdc [ ddcutil ]
   ++ lib.optionals enableDpms [ libXext ]
diff --git a/pkgs/by-name/cr/crossfire-client/package.nix b/pkgs/by-name/cr/crossfire-client/package.nix
index 00ed610a2c5d..320ab72ee149 100644
--- a/pkgs/by-name/cr/crossfire-client/package.nix
+++ b/pkgs/by-name/cr/crossfire-client/package.nix
@@ -15,6 +15,7 @@
   fribidi,
   harfbuzzFull,
   xorg,
+  libpthread-stubs,
   util-linux,
   curl,
   SDL2,
@@ -49,7 +50,7 @@ stdenv.mkDerivation {
     libpng
     fribidi
     harfbuzzFull
-    xorg.libpthreadstubs
+    libpthread-stubs
     xorg.libXdmcp
     curl
     SDL2
diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
index 0aea13b4ce0d..38a7561b3986 100644
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -23,7 +23,7 @@
   libXrandr,
   libXxf86vm,
   libao,
-  libpthreadstubs,
+  libpthread-stubs,
   libpulseaudio,
   libusb1,
   mbedtls,
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXrandr
     libXxf86vm
     libao
-    libpthreadstubs
+    libpthread-stubs
     libpulseaudio
     libusb1
     mbedtls
diff --git a/pkgs/by-name/dr/drumgizmo/package.nix b/pkgs/by-name/dr/drumgizmo/package.nix
index b37e56fa9757..5b37f44fabb1 100644
--- a/pkgs/by-name/dr/drumgizmo/package.nix
+++ b/pkgs/by-name/dr/drumgizmo/package.nix
@@ -10,7 +10,7 @@
   libXext,
   libX11,
   libpng,
-  libpthreadstubs,
+  libpthread-stubs,
   libsmf,
   libsndfile,
   lv2,
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     libXext
     libX11
     libpng
-    libpthreadstubs
+    libpthread-stubs
     libsmf
     libsndfile
     lv2
diff --git a/pkgs/by-name/em/embree/package.nix b/pkgs/by-name/em/embree/package.nix
index eb4519e13742..6a16aee8f1ed 100644
--- a/pkgs/by-name/em/embree/package.nix
+++ b/pkgs/by-name/em/embree/package.nix
@@ -10,7 +10,7 @@
   openimageio,
   libjpeg,
   libpng,
-  libpthreadstubs,
+  libpthread-stubs,
   libX11,
   glib,
 }:
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     libjpeg
     libpng
     libX11
-    libpthreadstubs
+    libpthread-stubs
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ glib ];
 
diff --git a/pkgs/by-name/eq/eq10q/package.nix b/pkgs/by-name/eq/eq10q/package.nix
index 3183a6e45bc7..8e79a5961419 100644
--- a/pkgs/by-name/eq/eq10q/package.nix
+++ b/pkgs/by-name/eq/eq10q/package.nix
@@ -10,6 +10,7 @@
   lv2,
   pkg-config,
   xorg,
+  libpthread-stubs,
   libxshmfence,
 }:
 stdenv.mkDerivation rec {
@@ -29,7 +30,7 @@ stdenv.mkDerivation rec {
     gtkmm2
     libxcb
     lv2
-    xorg.libpthreadstubs
+    libpthread-stubs
     xorg.libXdmcp
     libxshmfence
   ];
diff --git a/pkgs/by-name/gr/gromit-mpx/package.nix b/pkgs/by-name/gr/gromit-mpx/package.nix
index 48b28dbb356f..fa1c855b8bcf 100644
--- a/pkgs/by-name/gr/gromit-mpx/package.nix
+++ b/pkgs/by-name/gr/gromit-mpx/package.nix
@@ -7,7 +7,7 @@
   gtk3,
   glib,
   libappindicator-gtk3,
-  libpthreadstubs,
+  libpthread-stubs,
   xorg,
   libxkbcommon,
   libepoxy,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     glib
     libappindicator-gtk3
-    libpthreadstubs
+    libpthread-stubs
     xorg.libXdmcp
     libxkbcommon
     libepoxy
diff --git a/pkgs/by-name/hy/hybridreverb2/package.nix b/pkgs/by-name/hy/hybridreverb2/package.nix
index 17588b42ccbe..20eb1f6fe840 100644
--- a/pkgs/by-name/hy/hybridreverb2/package.nix
+++ b/pkgs/by-name/hy/hybridreverb2/package.nix
@@ -11,7 +11,7 @@
   libX11,
   gtk3,
   pcre,
-  libpthreadstubs,
+  libpthread-stubs,
   libXdmcp,
   libxkbcommon,
   libepoxy,
@@ -59,7 +59,7 @@ stdenv.mkDerivation rec {
     libX11
     gtk3
     pcre
-    libpthreadstubs
+    libpthread-stubs
     libXdmcp
     libxkbcommon
     libepoxy
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index bf7ea596044f..4dd38d283a4a 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -29,7 +29,7 @@
   libjpeg,
   libogg,
   libpng,
-  libpthreadstubs,
+  libpthread-stubs,
   libsndfile,
   libtiff,
   libxcb,
@@ -86,7 +86,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     libjpeg
     libogg
     libpng
-    libpthreadstubs
+    libpthread-stubs
     libsndfile
     libtiff
     libxcb
diff --git a/pkgs/by-name/in/infamousPlugins/package.nix b/pkgs/by-name/in/infamousPlugins/package.nix
index e9cdb6edf73b..c67de23fa57c 100644
--- a/pkgs/by-name/in/infamousPlugins/package.nix
+++ b/pkgs/by-name/in/infamousPlugins/package.nix
@@ -6,7 +6,7 @@
   cairomm,
   cmake,
   lv2,
-  libpthreadstubs,
+  libpthread-stubs,
   libXdmcp,
   libXft,
   ntk,
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     cairomm
     lv2
-    libpthreadstubs
+    libpthread-stubs
     libXdmcp
     libXft
     ntk
diff --git a/pkgs/by-name/in/intel-media-sdk/package.nix b/pkgs/by-name/in/intel-media-sdk/package.nix
index dd04951d2fac..ed5d7f982ea6 100644
--- a/pkgs/by-name/in/intel-media-sdk/package.nix
+++ b/pkgs/by-name/in/intel-media-sdk/package.nix
@@ -11,7 +11,7 @@
   libX11,
   libXau,
   libXdmcp,
-  libpthreadstubs,
+  libpthread-stubs,
   fetchpatch,
 }:
 
@@ -49,7 +49,7 @@ stdenv.mkDerivation rec {
     libX11
     libXau
     libXdmcp
-    libpthreadstubs
+    libpthread-stubs
   ];
   nativeCheckInputs = [ gtest ];
 
diff --git a/pkgs/by-name/io/io/package.nix b/pkgs/by-name/io/io/package.nix
index 03f1c5ad7fe5..1bce2be773cb 100644
--- a/pkgs/by-name/io/io/package.nix
+++ b/pkgs/by-name/io/io/package.nix
@@ -29,7 +29,7 @@
   openssl,
   glfw,
   pkg-config,
-  libpthreadstubs,
+  libpthread-stubs,
   libXdmcp,
   libmemcached,
 }:
@@ -87,7 +87,7 @@ stdenv.mkDerivation {
     yajl
     glfw
     openssl
-    libpthreadstubs
+    libpthread-stubs
     libXdmcp
     libmemcached
     python3
diff --git a/pkgs/by-name/ki/kicad/base.nix b/pkgs/by-name/ki/kicad/base.nix
index a52799550842..3dcee6002355 100644
--- a/pkgs/by-name/ki/kicad/base.nix
+++ b/pkgs/by-name/ki/kicad/base.nix
@@ -18,7 +18,7 @@
   pkg-config,
   doxygen,
   graphviz,
-  libpthreadstubs,
+  libpthread-stubs,
   libXdmcp,
   unixODBC,
   libgit2,
@@ -164,7 +164,7 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     glew
     glm
-    libpthreadstubs
+    libpthread-stubs
     cairo
     curl
     openssl
diff --git a/pkgs/by-name/li/libdrm/package.nix b/pkgs/by-name/li/libdrm/package.nix
index 8edb48ef2fe8..7b5560e36e37 100644
--- a/pkgs/by-name/li/libdrm/package.nix
+++ b/pkgs/by-name/li/libdrm/package.nix
@@ -6,7 +6,7 @@
   meson,
   ninja,
   docutils,
-  libpthreadstubs,
+  libpthread-stubs,
   withIntel ? lib.meta.availableOn stdenv.hostPlatform libpciaccess,
   libpciaccess,
   withValgrind ? lib.meta.availableOn stdenv.hostPlatform valgrind-light && !stdenv.cc.isClang,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     docutils
   ];
   buildInputs = [
-    libpthreadstubs
+    libpthread-stubs
   ]
   ++ lib.optional withIntel libpciaccess
   ++ lib.optional withValgrind valgrind-light;
diff --git a/pkgs/by-name/li/libgaminggear/package.nix b/pkgs/by-name/li/libgaminggear/package.nix
index 504f9e8483bf..7fdd25de5465 100644
--- a/pkgs/by-name/li/libgaminggear/package.nix
+++ b/pkgs/by-name/li/libgaminggear/package.nix
@@ -12,6 +12,7 @@
   pcre,
   sqlite,
   xorg,
+  libpthread-stubs,
   harfbuzz,
 }:
 
@@ -50,7 +51,7 @@ stdenv.mkDerivation rec {
     pcre
     sqlite
     xorg.libXdmcp
-    xorg.libpthreadstubs
+    libpthread-stubs
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/li/libvdpau-va-gl/package.nix b/pkgs/by-name/li/libvdpau-va-gl/package.nix
index fd71b4049bdc..e380334562de 100644
--- a/pkgs/by-name/li/libvdpau-va-gl/package.nix
+++ b/pkgs/by-name/li/libvdpau-va-gl/package.nix
@@ -5,7 +5,7 @@
   cmake,
   pkg-config,
   libX11,
-  libpthreadstubs,
+  libpthread-stubs,
   libXau,
   libXdmcp,
   libXext,
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libX11
-    libpthreadstubs
+    libpthread-stubs
     libXau
     libXdmcp
     libXext
diff --git a/pkgs/by-name/li/lightdm-enso-os-greeter/package.nix b/pkgs/by-name/li/lightdm-enso-os-greeter/package.nix
index d322188ed60c..81db9f7a6b2e 100644
--- a/pkgs/by-name/li/lightdm-enso-os-greeter/package.nix
+++ b/pkgs/by-name/li/lightdm-enso-os-greeter/package.nix
@@ -9,6 +9,7 @@
   pcre,
   libepoxy,
   xorg,
+  libpthread-stubs,
   at-spi2-core,
   libxklavier,
   libxkbcommon,
@@ -59,7 +60,7 @@ stdenv.mkDerivation {
     libxklavier
     at-spi2-core
     libxkbcommon
-    xorg.libpthreadstubs
+    libpthread-stubs
     librsvg
   ];
 
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 4347edaa0fdd..9ccb04c0c224 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -31,7 +31,7 @@ let
       xorg.libXrandr
       libxcb
       xorg.libXmu
-      xorg.libpthreadstubs
+      libpthread-stubs
       xorg.libXext
       xorg.libXdmcp
       xorg.libXxf86vm
diff --git a/pkgs/by-name/ma/magma/package.nix b/pkgs/by-name/ma/magma/package.nix
index 8c1876cc75cd..dd7f62aadfaa 100644
--- a/pkgs/by-name/ma/magma/package.nix
+++ b/pkgs/by-name/ma/magma/package.nix
@@ -11,7 +11,7 @@
   rocmPackages,
   lapack,
   lib,
-  libpthreadstubs,
+  libpthread-stubs,
   ninja,
   python3,
   config,
@@ -154,7 +154,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libpthreadstubs
+    libpthread-stubs
     lapack
     blas
     python3
diff --git a/pkgs/by-name/mo/moonlight-embedded/package.nix b/pkgs/by-name/mo/moonlight-embedded/package.nix
index 6bb435a0e650..6ebea089c47f 100644
--- a/pkgs/by-name/mo/moonlight-embedded/package.nix
+++ b/pkgs/by-name/mo/moonlight-embedded/package.nix
@@ -11,7 +11,7 @@
   SDL2,
   ffmpeg,
   pkg-config,
-  xorg,
+  libpthread-stubs,
   libxcb,
   libvdpau,
   libpulseaudio,
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     libvdpau
     libpulseaudio
     libcec
-    xorg.libpthreadstubs
+    libpthread-stubs
     curl
     expat
     avahi
diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index 52a21ac4a12e..adf0728827c5 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -30,7 +30,7 @@
   libdvdnav,
   libjack2,
   libplacebo,
-  libpthreadstubs,
+  libpthread-stubs,
   libpulseaudio,
   libsixel,
   libuchardet,
@@ -171,7 +171,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     libass
     libplacebo
-    libpthreadstubs
+    libpthread-stubs
     libuchardet
     luaEnv
     python3
diff --git a/pkgs/by-name/ne/neko/package.nix b/pkgs/by-name/ne/neko/package.nix
index b3e654b72396..a185ca660967 100644
--- a/pkgs/by-name/ne/neko/package.nix
+++ b/pkgs/by-name/ne/neko/package.nix
@@ -16,7 +16,7 @@
   mbedtls,
   openssl,
   gtk3,
-  libpthreadstubs,
+  libpthread-stubs,
   nix-update-script,
 }:
 
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
     libmysqlclient
     mbedtls
     openssl
-    libpthreadstubs
+    libpthread-stubs
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux gtk3;
   cmakeFlags = [ "-DRUN_LDCONFIG=OFF" ];
diff --git a/pkgs/by-name/op/openrct2/package.nix b/pkgs/by-name/op/openrct2/package.nix
index 9c176a9b2222..f23dcfd47d29 100644
--- a/pkgs/by-name/op/openrct2/package.nix
+++ b/pkgs/by-name/op/openrct2/package.nix
@@ -22,7 +22,7 @@
   libiconv,
   libogg,
   libpng,
-  libpthreadstubs,
+  libpthread-stubs,
   libvorbis,
   libzip,
   nlohmann_json,
@@ -93,7 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
     libiconv
     libogg
     libpng
-    libpthreadstubs
+    libpthread-stubs
     libvorbis
     libzip
     nlohmann_json
diff --git a/pkgs/by-name/pa/pari/package.nix b/pkgs/by-name/pa/pari/package.nix
index 74d700b358e0..1c46403914c6 100644
--- a/pkgs/by-name/pa/pari/package.nix
+++ b/pkgs/by-name/pa/pari/package.nix
@@ -4,14 +4,14 @@
   fetchurl,
   gmp,
   libX11,
-  libpthreadstubs,
+  libpthread-stubs,
   perl,
   readline,
   texliveBasic,
   withThread ? true,
 }:
 
-assert withThread -> libpthreadstubs != null;
+assert withThread -> libpthread-stubs != null;
 
 stdenv.mkDerivation rec {
   pname = "pari";
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     texliveBasic
   ]
   ++ lib.optionals withThread [
-    libpthreadstubs
+    libpthread-stubs
   ];
 
   configureScript = "./Configure";
diff --git a/pkgs/by-name/pe/petrifoo/package.nix b/pkgs/by-name/pe/petrifoo/package.nix
index 864c1668c47a..693a94622469 100644
--- a/pkgs/by-name/pe/petrifoo/package.nix
+++ b/pkgs/by-name/pe/petrifoo/package.nix
@@ -8,7 +8,7 @@
   gtk2,
   libjack2,
   gnome2,
-  libpthreadstubs,
+  libpthread-stubs,
   libsamplerate,
   libsndfile,
   libtool,
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk2
     libjack2
     gnome2.libgnomecanvas
-    libpthreadstubs
+    libpthread-stubs
     libsamplerate
     libsndfile
     libtool
diff --git a/pkgs/by-name/po/polybar/package.nix b/pkgs/by-name/po/polybar/package.nix
index 72b4c5017305..3344c9cded83 100644
--- a/pkgs/by-name/po/polybar/package.nix
+++ b/pkgs/by-name/po/polybar/package.nix
@@ -6,7 +6,7 @@
   fetchpatch,
   libuv,
   libXdmcp,
-  libpthreadstubs,
+  libpthread-stubs,
   libxcb,
   pcre,
   pkg-config,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
     libuv
     libXdmcp
-    libpthreadstubs
+    libpthread-stubs
     libxcb
     pcre
     python3
diff --git a/pkgs/by-name/qt/qtox/package.nix b/pkgs/by-name/qt/qtox/package.nix
index a252e2321217..cb404120325d 100644
--- a/pkgs/by-name/qt/qtox/package.nix
+++ b/pkgs/by-name/qt/qtox/package.nix
@@ -7,7 +7,7 @@
   perl,
   kdePackages,
   libtoxcore,
-  libpthreadstubs,
+  libpthread-stubs,
   libXdmcp,
   libXScrnSaver,
   ffmpeg,
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     kdePackages.sonnet
     libtoxcore
-    libpthreadstubs
+    libpthread-stubs
     libXdmcp
     libXScrnSaver
     ffmpeg
diff --git a/pkgs/by-name/re/remmina/package.nix b/pkgs/by-name/re/remmina/package.nix
index 7f40f0f8d9b3..0c6e0e9dab7d 100644
--- a/pkgs/by-name/re/remmina/package.nix
+++ b/pkgs/by-name/re/remmina/package.nix
@@ -23,7 +23,7 @@
   libdbusmenu-gtk3,
   libappindicator-gtk3,
   libvncserver,
-  libpthreadstubs,
+  libpthread-stubs,
   libXdmcp,
   libxkbcommon,
   libsecret,
@@ -82,7 +82,7 @@ stdenv.mkDerivation (finalAttrs: {
     gnutls
     pcre2
     libvncserver
-    libpthreadstubs
+    libpthread-stubs
     libXdmcp
     libxkbcommon
     libsoup_3
diff --git a/pkgs/by-name/re/renderdoc/package.nix b/pkgs/by-name/re/renderdoc/package.nix
index 085a3f7c1d71..5eb038d83252 100644
--- a/pkgs/by-name/re/renderdoc/package.nix
+++ b/pkgs/by-name/re/renderdoc/package.nix
@@ -9,7 +9,7 @@
   fetchpatch,
   libXdmcp,
   libglvnd,
-  libpthreadstubs,
+  libpthread-stubs,
   makeWrapper,
   nix-update-script,
   pcre,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libXdmcp
-    libpthreadstubs
+    libpthread-stubs
     python312Packages.pyside2
     python312Packages.pyside2-tools
     python312Packages.shiboken2
diff --git a/pkgs/by-name/ro/roxterm/package.nix b/pkgs/by-name/ro/roxterm/package.nix
index 8f66925bb3fb..0c0a7f281104 100644
--- a/pkgs/by-name/ro/roxterm/package.nix
+++ b/pkgs/by-name/ro/roxterm/package.nix
@@ -12,7 +12,7 @@
   libXdmcp,
   libXtst,
   libepoxy,
-  libpthreadstubs,
+  libpthread-stubs,
   libselinux,
   libsepol,
   libtasn1,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXdmcp
     libXtst
     libepoxy
-    libpthreadstubs
+    libpthread-stubs
     libselinux
     libsepol
     libtasn1
diff --git a/pkgs/by-name/so/solvespace/package.nix b/pkgs/by-name/so/solvespace/package.nix
index 589da2f5d793..00aa7b165cb9 100644
--- a/pkgs/by-name/so/solvespace/package.nix
+++ b/pkgs/by-name/so/solvespace/package.nix
@@ -27,6 +27,7 @@
   pcre,
   util-linuxMinimal, # provides libmount
   xorg,
+  libpthread-stubs,
   zlib,
 }:
 
@@ -70,7 +71,7 @@ stdenv.mkDerivation rec {
     pangomm
     pcre
     util-linuxMinimal
-    xorg.libpthreadstubs
+    libpthread-stubs
     xorg.libXdmcp
     xorg.libXtst
     zlib
diff --git a/pkgs/by-name/st/strawberry/package.nix b/pkgs/by-name/st/strawberry/package.nix
index e9faff43c7a8..59e4e7025513 100644
--- a/pkgs/by-name/st/strawberry/package.nix
+++ b/pkgs/by-name/st/strawberry/package.nix
@@ -15,7 +15,7 @@
   libebur128,
   libidn2,
   libmtp,
-  libpthreadstubs,
+  libpthread-stubs,
   libpulseaudio,
   libselinux,
   libsepol,
@@ -65,7 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     libebur128
     libidn2
     libmtp
-    libpthreadstubs
+    libpthread-stubs
     libtasn1
     qt6.qtbase
     sqlite
diff --git a/pkgs/by-name/te/tenacity/package.nix b/pkgs/by-name/te/tenacity/package.nix
index 4af8231506fb..0c217be181d9 100644
--- a/pkgs/by-name/te/tenacity/package.nix
+++ b/pkgs/by-name/te/tenacity/package.nix
@@ -41,7 +41,7 @@
   libepoxy,
   libXdmcp,
   libXtst,
-  libpthreadstubs,
+  libpthread-stubs,
   libselinux,
   libsepol,
   libxkbcommon,
@@ -169,7 +169,7 @@ stdenv.mkDerivation (finalAttrs: {
     libepoxy
     libXdmcp
     libXtst
-    libpthreadstubs
+    libpthread-stubs
     libxkbcommon
     libselinux
     libsepol
diff --git a/pkgs/by-name/ti/tint2/package.nix b/pkgs/by-name/ti/tint2/package.nix
index 976badf097d8..127f53c1c5e2 100644
--- a/pkgs/by-name/ti/tint2/package.nix
+++ b/pkgs/by-name/ti/tint2/package.nix
@@ -18,7 +18,7 @@
   libX11,
   libXrandr,
   librsvg,
-  libpthreadstubs,
+  libpthread-stubs,
   libXdmcp,
   libstartup_notification,
   wrapGAppsHook3,
@@ -71,7 +71,7 @@ stdenv.mkDerivation rec {
     libX11
     libXrandr
     librsvg
-    libpthreadstubs
+    libpthread-stubs
     libXdmcp
     libstartup_notification
   ];
diff --git a/pkgs/by-name/to/touchegg/package.nix b/pkgs/by-name/to/touchegg/package.nix
index e35998c91514..932ebdff37a7 100644
--- a/pkgs/by-name/to/touchegg/package.nix
+++ b/pkgs/by-name/to/touchegg/package.nix
@@ -9,6 +9,7 @@
   pugixml,
   cairo,
   xorg,
+  libpthread-stubs,
   libxcb,
   gtk3-x11,
   pkg-config,
@@ -66,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
     xorg.libXrandr
     xorg.libXi
     xorg.libXdmcp
-    xorg.libpthreadstubs
+    libpthread-stubs
     libxcb
   ];
 
diff --git a/pkgs/by-name/vi/visp/package.nix b/pkgs/by-name/vi/visp/package.nix
index 5dbf50e4e4a1..6cec848b1bc8 100644
--- a/pkgs/by-name/vi/visp/package.nix
+++ b/pkgs/by-name/vi/visp/package.nix
@@ -24,7 +24,7 @@
   stdenv,
   texliveSmall,
   v4l-utils,
-  xorg,
+  libpthread-stubs,
   zbar,
   zlib,
 }:
@@ -86,7 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     openblas
     opencv
     python3Packages.numpy
-    xorg.libpthreadstubs
+    libpthread-stubs
     zbar
     zlib
   ]
diff --git a/pkgs/by-name/xs/xss-lock/package.nix b/pkgs/by-name/xs/xss-lock/package.nix
index 972199367a33..202840862d1e 100644
--- a/pkgs/by-name/xs/xss-lock/package.nix
+++ b/pkgs/by-name/xs/xss-lock/package.nix
@@ -6,7 +6,7 @@
   docutils,
   pkg-config,
   glib,
-  libpthreadstubs,
+  libpthread-stubs,
   libXau,
   libXdmcp,
   xcbutil,
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
   ];
   buildInputs = [
     glib
-    libpthreadstubs
+    libpthread-stubs
     libXau
     libXdmcp
     xcbutil
diff --git a/pkgs/by-name/yo/yoshimi/package.nix b/pkgs/by-name/yo/yoshimi/package.nix
index 454f52d306b8..902e3f3b75c5 100644
--- a/pkgs/by-name/yo/yoshimi/package.nix
+++ b/pkgs/by-name/yo/yoshimi/package.nix
@@ -17,7 +17,7 @@
   pcre,
   pkg-config,
   readline,
-  xorg,
+  libpthread-stubs,
   zlib,
 }:
 
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     minixml
     pcre
     readline
-    xorg.libpthreadstubs
+    libpthread-stubs
     zlib
   ];
 
diff --git a/pkgs/by-name/ze/zeal/package.nix b/pkgs/by-name/ze/zeal/package.nix
index ab65873822c8..74623664194b 100644
--- a/pkgs/by-name/ze/zeal/package.nix
+++ b/pkgs/by-name/ze/zeal/package.nix
@@ -8,7 +8,7 @@
   httplib,
   libarchive,
   libXdmcp,
-  libpthreadstubs,
+  libpthread-stubs,
   xcbutilkeysyms,
   qt6,
 }:
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     httplib
     libXdmcp
     libarchive
-    libpthreadstubs
+    libpthread-stubs
     qt6.qtbase
     qt6.qtimageformats
     qt6.qtwebengine
diff --git a/pkgs/data/themes/qtcurve/default.nix b/pkgs/data/themes/qtcurve/default.nix
index 66e648ba38b0..e2bb3289d9d6 100644
--- a/pkgs/data/themes/qtcurve/default.nix
+++ b/pkgs/data/themes/qtcurve/default.nix
@@ -20,7 +20,7 @@
   kwindowsystem,
   kdelibs4support,
   kiconthemes,
-  libpthreadstubs,
+  libpthread-stubs,
   pcre,
   libXdmcp,
   libX11,
@@ -76,7 +76,7 @@ mkDerivation rec {
     kwindowsystem
     kdelibs4support
     frameworkintegration
-    libpthreadstubs
+    libpthread-stubs
     pcre
     libXdmcp
     libX11
diff --git a/pkgs/desktops/lxqt/libfm-qt/default.nix b/pkgs/desktops/lxqt/libfm-qt/default.nix
index 86cdf13cdc8c..19e005ac9e1d 100644
--- a/pkgs/desktops/lxqt/libfm-qt/default.nix
+++ b/pkgs/desktops/lxqt/libfm-qt/default.nix
@@ -6,7 +6,7 @@
   libXdmcp,
   libexif,
   libfm,
-  libpthreadstubs,
+  libpthread-stubs,
   libxcb,
   lxqt-build-tools,
   lxqt-menu-data,
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXdmcp
     libexif
     libfm
-    libpthreadstubs
+    libpthread-stubs
     libxcb
     lxqt-menu-data
     menu-cache
diff --git a/pkgs/desktops/lxqt/lximage-qt/default.nix b/pkgs/desktops/lxqt/lximage-qt/default.nix
index 26fb9cc3cfc2..b6d0eb7cfe1e 100644
--- a/pkgs/desktops/lxqt/lximage-qt/default.nix
+++ b/pkgs/desktops/lxqt/lximage-qt/default.nix
@@ -7,7 +7,7 @@
   libXdmcp,
   libexif,
   libfm-qt,
-  libpthreadstubs,
+  libpthread-stubs,
   lxqt-build-tools,
   menu-cache,
   qtbase,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     libXdmcp
     libexif
     libfm-qt
-    libpthreadstubs
+    libpthread-stubs
     menu-cache
     qtbase
     qtimageformats # add-on module to support more image file formats
diff --git a/pkgs/desktops/lxqt/lxqt-config/default.nix b/pkgs/desktops/lxqt/lxqt-config/default.nix
index d05fcf85d6a0..04fe02f7222f 100644
--- a/pkgs/desktops/lxqt/lxqt-config/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-config/default.nix
@@ -10,7 +10,7 @@
   libXdmcp,
   libkscreen,
   liblxqt,
-  libpthreadstubs,
+  libpthread-stubs,
   libqtxdg,
   libxcb,
   lxqt-build-tools,
@@ -53,7 +53,7 @@ stdenv.mkDerivation rec {
     libXdmcp
     libkscreen
     liblxqt
-    libpthreadstubs
+    libpthread-stubs
     libqtxdg
     libxcb
     lxqt-menu-data
diff --git a/pkgs/desktops/lxqt/lxqt-panel/default.nix b/pkgs/desktops/lxqt/lxqt-panel/default.nix
index 424a9c1780b9..77b627c97e3a 100644
--- a/pkgs/desktops/lxqt/lxqt-panel/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-panel/default.nix
@@ -14,7 +14,7 @@
   libXtst,
   libdbusmenu,
   liblxqt,
-  libpthreadstubs,
+  libpthread-stubs,
   libpulseaudio,
   libqtxdg,
   libstatgrab,
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXtst
     libdbusmenu
     liblxqt
-    libpthreadstubs
+    libpthread-stubs
     libpulseaudio
     libqtxdg
     libstatgrab
diff --git a/pkgs/desktops/lxqt/lxqt-session/default.nix b/pkgs/desktops/lxqt/lxqt-session/default.nix
index d1900e45717a..e3f885ffcd1e 100644
--- a/pkgs/desktops/lxqt/lxqt-session/default.nix
+++ b/pkgs/desktops/lxqt/lxqt-session/default.nix
@@ -7,7 +7,7 @@
   layer-shell-qt,
   libXdmcp,
   liblxqt,
-  libpthreadstubs,
+  libpthread-stubs,
   libqtxdg,
   lxqt-build-tools,
   pkg-config,
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     layer-shell-qt
     libXdmcp
     liblxqt
-    libpthreadstubs
+    libpthread-stubs
     libqtxdg
     procps
     qtbase
diff --git a/pkgs/desktops/lxqt/obconf-qt/default.nix b/pkgs/desktops/lxqt/obconf-qt/default.nix
index 00a3b1a10c10..3fba8acd0e1e 100644
--- a/pkgs/desktops/lxqt/obconf-qt/default.nix
+++ b/pkgs/desktops/lxqt/obconf-qt/default.nix
@@ -5,7 +5,7 @@
   cmake,
   libSM,
   libXdmcp,
-  libpthreadstubs,
+  libpthread-stubs,
   lxqt-build-tools,
   openbox,
   pcre,
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libSM
     libXdmcp
-    libpthreadstubs
+    libpthread-stubs
     openbox
     pcre
     qtbase
diff --git a/pkgs/desktops/lxqt/screengrab/default.nix b/pkgs/desktops/lxqt/screengrab/default.nix
index 292985ceb2db..1414ed9973e4 100644
--- a/pkgs/desktops/lxqt/screengrab/default.nix
+++ b/pkgs/desktops/lxqt/screengrab/default.nix
@@ -8,7 +8,7 @@
   kwindowsystem,
   layer-shell-qt,
   libXdmcp,
-  libpthreadstubs,
+  libpthread-stubs,
   libqtxdg,
   lxqt-build-tools,
   perl,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     kwindowsystem
     layer-shell-qt
     libXdmcp
-    libpthreadstubs
+    libpthread-stubs
     libqtxdg
     qtbase
     qtsvg
diff --git a/pkgs/development/libraries/allegro/5.nix b/pkgs/development/libraries/allegro/5.nix
index 018b21108edf..33109f4656af 100644
--- a/pkgs/development/libraries/allegro/5.nix
+++ b/pkgs/development/libraries/allegro/5.nix
@@ -14,7 +14,7 @@
   libGLU,
   libjpeg,
   libpng,
-  libpthreadstubs,
+  libpthread-stubs,
   libpulseaudio,
   libtheora,
   libvorbis,
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
-    libpthreadstubs
+    libpthread-stubs
     libpulseaudio
     libX11
     libXcursor
diff --git a/pkgs/development/libraries/kde-frameworks/kwindowsystem/default.nix b/pkgs/development/libraries/kde-frameworks/kwindowsystem/default.nix
index 0bb6952dda41..ff5da40077aa 100644
--- a/pkgs/development/libraries/kde-frameworks/kwindowsystem/default.nix
+++ b/pkgs/development/libraries/kde-frameworks/kwindowsystem/default.nix
@@ -1,7 +1,7 @@
 {
   mkDerivation,
   extra-cmake-modules,
-  libpthreadstubs,
+  libpthread-stubs,
   libXdmcp,
   qtbase,
   qttools,
@@ -12,7 +12,7 @@ mkDerivation {
   pname = "kwindowsystem";
   nativeBuildInputs = [ extra-cmake-modules ];
   buildInputs = [
-    libpthreadstubs
+    libpthread-stubs
     libXdmcp
     qttools
     qtx11extras
diff --git a/pkgs/development/libraries/qcoro/default.nix b/pkgs/development/libraries/qcoro/default.nix
index a58e8362c02b..f4204439a36f 100644
--- a/pkgs/development/libraries/qcoro/default.nix
+++ b/pkgs/development/libraries/qcoro/default.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   cmake,
-  libpthreadstubs,
+  libpthread-stubs,
   qtbase,
   qtwebsockets,
   wrapQtAppsHook,
@@ -33,7 +33,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     qtbase
     qtwebsockets
-    libpthreadstubs
+    libpthread-stubs
   ];
 
   meta = {
diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
index e54a8077d761..f0b976e531e3 100644
--- a/pkgs/development/libraries/webkitgtk/default.nix
+++ b/pkgs/development/libraries/webkitgtk/default.nix
@@ -37,7 +37,7 @@
   hyphen,
   icu,
   libsysprof-capture,
-  libpthreadstubs,
+  libpthread-stubs,
   nettle,
   libtasn1,
   p11-kit,
@@ -160,7 +160,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     libidn
     libintl
     lcms2
-    libpthreadstubs
+    libpthread-stubs
     libsysprof-capture
     libtasn1
     libwebp
diff --git a/pkgs/development/ruby-modules/gem-config/default.nix b/pkgs/development/ruby-modules/gem-config/default.nix
index bebf5ede6bec..0f3b378cf6d6 100644
--- a/pkgs/development/ruby-modules/gem-config/default.nix
+++ b/pkgs/development/ruby-modules/gem-config/default.nix
@@ -66,6 +66,7 @@
   lxc,
   libpcap,
   xorg,
+  libpthread-stubs,
   gtk3,
   lerc,
   buildRubyGem,
@@ -180,7 +181,7 @@ in
       glib
       libsysprof-capture
       pcre2
-      xorg.libpthreadstubs
+      libpthread-stubs
       xorg.libXdmcp
     ];
   };
@@ -192,7 +193,7 @@ in
       expat
       libsysprof-capture
       pcre2
-      xorg.libpthreadstubs
+      libpthread-stubs
       xorg.libXdmcp
     ];
   };
@@ -563,7 +564,7 @@ in
       libsysprof-capture
       libthai
       pcre2
-      xorg.libpthreadstubs
+      libpthread-stubs
       xorg.libXdmcp
       xorg.libXtst
       libxkbcommon
@@ -869,7 +870,7 @@ in
       harfbuzz
       libsysprof-capture
       pcre2
-      xorg.libpthreadstubs
+      libpthread-stubs
       xorg.libXdmcp
     ]
     ++ lib.optionals stdenv.hostPlatform.isLinux [
