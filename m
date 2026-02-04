From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] libpthreadstubs: rename references and deprecate alias
Date: Wed, 04 Feb 2026 17:47:25 +0000
Message-ID: <486994.patch.d118fe0cf816@nixpkgs.nixlore.dev>
In-Reply-To: <486994@nixpkgs.nixlore.dev>
References: <486994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486994/commits/d118fe0cf816fcea07eca13110e06040e0cd0d4c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/graphics/rawtherapee/default.nix          | 4 ++--
 pkgs/applications/misc/pdfpc/default.nix                    | 4 ++--
 pkgs/applications/misc/peaclock/default.nix                 | 4 ++--
 pkgs/applications/video/kodi/unwrapped.nix                  | 4 ++--
 pkgs/applications/video/obs-studio/default.nix              | 4 ++--
 pkgs/applications/window-managers/awesome/default.nix       | 4 ++--
 pkgs/by-name/ar/art/package.nix                             | 4 ++--
 pkgs/by-name/ar/artyFX/package.nix                          | 4 ++--
 pkgs/by-name/au/audacity/package.nix                        | 4 ++--
 pkgs/by-name/cl/clightd/package.nix                         | 4 ++--
 pkgs/by-name/do/dolphin-emu-primehack/package.nix           | 4 ++--
 pkgs/by-name/dr/drumgizmo/package.nix                       | 4 ++--
 pkgs/by-name/em/embree/package.nix                          | 4 ++--
 pkgs/by-name/gr/gromit-mpx/package.nix                      | 4 ++--
 pkgs/by-name/hy/hybridreverb2/package.nix                   | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                           | 4 ++--
 pkgs/by-name/in/infamousPlugins/package.nix                 | 4 ++--
 pkgs/by-name/in/intel-media-sdk/package.nix                 | 4 ++--
 pkgs/by-name/io/io/package.nix                              | 4 ++--
 pkgs/by-name/ki/kicad/base.nix                              | 4 ++--
 pkgs/by-name/li/libdrm/package.nix                          | 4 ++--
 pkgs/by-name/li/libvdpau-va-gl/package.nix                  | 4 ++--
 pkgs/by-name/ma/magma/package.nix                           | 4 ++--
 pkgs/by-name/mp/mpv-unwrapped/package.nix                   | 4 ++--
 pkgs/by-name/ne/neko/package.nix                            | 4 ++--
 pkgs/by-name/op/openrct2/package.nix                        | 4 ++--
 pkgs/by-name/pa/pari/package.nix                            | 6 +++---
 pkgs/by-name/po/polybar/package.nix                         | 4 ++--
 pkgs/by-name/qt/qtox/package.nix                            | 4 ++--
 pkgs/by-name/re/remmina/package.nix                         | 4 ++--
 pkgs/by-name/re/renderdoc/package.nix                       | 4 ++--
 pkgs/by-name/ro/roxterm/package.nix                         | 4 ++--
 pkgs/by-name/st/strawberry/package.nix                      | 4 ++--
 pkgs/by-name/te/tenacity/package.nix                        | 4 ++--
 pkgs/by-name/ti/tint2/package.nix                           | 4 ++--
 pkgs/by-name/xs/xss-lock/package.nix                        | 4 ++--
 pkgs/by-name/ze/zeal/package.nix                            | 4 ++--
 pkgs/data/themes/qtcurve/default.nix                        | 4 ++--
 pkgs/desktops/lxqt/libfm-qt/default.nix                     | 4 ++--
 pkgs/desktops/lxqt/lximage-qt/default.nix                   | 4 ++--
 pkgs/desktops/lxqt/lxqt-config/default.nix                  | 4 ++--
 pkgs/desktops/lxqt/lxqt-panel/default.nix                   | 4 ++--
 pkgs/desktops/lxqt/lxqt-session/default.nix                 | 4 ++--
 pkgs/desktops/lxqt/obconf-qt/default.nix                    | 4 ++--
 pkgs/desktops/lxqt/screengrab/default.nix                   | 4 ++--
 pkgs/development/libraries/allegro/5.nix                    | 4 ++--
 .../libraries/kde-frameworks/kwindowsystem/default.nix      | 4 ++--
 pkgs/development/libraries/qcoro/default.nix                | 4 ++--
 pkgs/development/libraries/webkitgtk/default.nix            | 4 ++--
 pkgs/top-level/aliases.nix                                  | 1 +
 pkgs/top-level/all-packages.nix                             | 1 -
 51 files changed, 100 insertions(+), 100 deletions(-)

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
index 255ba02e5f3d..62e3f8a03e32 100644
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
index 4be852e0f0f4..8c7ef0442848 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -21,7 +21,7 @@
   libxcb,
   libstartup_notification,
   libxdg_basedir,
-  libpthreadstubs,
+  libpthread-stubs,
   libxcb-cursor,
   makeWrapper,
   pango,
@@ -123,7 +123,7 @@ stdenv.mkDerivation rec {
     dbus
     gdk-pixbuf
     luaEnv
-    libpthreadstubs
+    libpthread-stubs
     libstartup_notification
     libxdg_basedir
     lua
diff --git a/pkgs/by-name/ar/art/package.nix b/pkgs/by-name/ar/art/package.nix
index 845c910b6748..72ab394c00dc 100644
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
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     libepoxy
     libXtst
     pixman
-    libpthreadstubs
+    libpthread-stubs
     gtkmm3
     libXau
     libXdmcp
diff --git a/pkgs/by-name/ar/artyFX/package.nix b/pkgs/by-name/ar/artyFX/package.nix
index 6064c7d8cd11..68694583fe50 100644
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
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     cairomm
     libjack2
-    libpthreadstubs
+    libpthread-stubs
     libXdmcp
     libxshmfence
     libsndfile
diff --git a/pkgs/by-name/au/audacity/package.nix b/pkgs/by-name/au/audacity/package.nix
index 55c926e91fbe..b876eadd8880 100644
--- a/pkgs/by-name/au/audacity/package.nix
+++ b/pkgs/by-name/au/audacity/package.nix
@@ -42,7 +42,7 @@
   libepoxy,
   libXdmcp,
   libXtst,
-  libpthreadstubs,
+  libpthread-stubs,
   libsbsms_2_3_0,
   libselinux,
   libsepol,
@@ -138,7 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
     libepoxy
     libXdmcp
     libXtst
-    libpthreadstubs
+    libpthread-stubs
     libxkbcommon
     libselinux
     libsepol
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
 
diff --git a/pkgs/by-name/gr/gromit-mpx/package.nix b/pkgs/by-name/gr/gromit-mpx/package.nix
index fcd3148602a3..ea65d36cb5f2 100644
--- a/pkgs/by-name/gr/gromit-mpx/package.nix
+++ b/pkgs/by-name/gr/gromit-mpx/package.nix
@@ -7,7 +7,7 @@
   gtk3,
   glib,
   libappindicator-gtk3,
-  libpthreadstubs,
+  libpthread-stubs,
   libxdmcp,
   libxkbcommon,
   libepoxy,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     gtk3
     glib
     libappindicator-gtk3
-    libpthreadstubs
+    libpthread-stubs
     libxdmcp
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
index 8175a34c6be6..18a761b7d59a 100644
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
index bf63c3781a9a..23d0fc4498db 100644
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
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/ma/magma/package.nix b/pkgs/by-name/ma/magma/package.nix
index 9aac8699c4c9..4215a8b204ef 100644
--- a/pkgs/by-name/ma/magma/package.nix
+++ b/pkgs/by-name/ma/magma/package.nix
@@ -11,7 +11,7 @@
   rocmPackages,
   lapack,
   lib,
-  libpthreadstubs,
+  libpthread-stubs,
   ninja,
   perl,
   python3,
@@ -188,7 +188,7 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   buildInputs = [
-    libpthreadstubs
+    libpthread-stubs
     lapack
     blas
     python3
diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index 80193dc6af98..19b44bbc49a6 100644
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
index 649bb8db3d22..b2702962fc73 100644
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
 
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/po/polybar/package.nix b/pkgs/by-name/po/polybar/package.nix
index a6e8ccae4abe..6adee06b5ff5 100644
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
index 75c5eacc3f23..a63ce14c9b86 100644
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
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/st/strawberry/package.nix b/pkgs/by-name/st/strawberry/package.nix
index 69b8f90c8761..e6c79790a329 100644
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
index 4f9fbbc5348a..b191502d57ec 100644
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
@@ -168,7 +168,7 @@ stdenv.mkDerivation (finalAttrs: {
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
diff --git a/pkgs/by-name/xs/xss-lock/package.nix b/pkgs/by-name/xs/xss-lock/package.nix
index dcb755548cbd..24602a98cb13 100644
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
   libxcb-util,
@@ -37,7 +37,7 @@ stdenv.mkDerivation {
   ];
   buildInputs = [
     glib
-    libpthreadstubs
+    libpthread-stubs
     libXau
     libXdmcp
     libxcb-util
diff --git a/pkgs/by-name/ze/zeal/package.nix b/pkgs/by-name/ze/zeal/package.nix
index 4d66050d23a4..58c0f78ef04c 100644
--- a/pkgs/by-name/ze/zeal/package.nix
+++ b/pkgs/by-name/ze/zeal/package.nix
@@ -8,7 +8,7 @@
   httplib,
   libarchive,
   libXdmcp,
-  libpthreadstubs,
+  libpthread-stubs,
   libxcb-keysyms,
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
index 388febde0075..81477a03a7c5 100644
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
index 5178cae8a87f..3b56d3c9bc39 100644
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
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index b358ae783e2b..cd4b7dc077f1 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -989,6 +989,7 @@ mapAliases {
   libosmo-sccp = throw "'libosmo-sccp' has been renamed to/replaced by 'libosmo-sigtran'"; # Converted to throw 2025-10-27
   libpromhttp = throw "'libpromhttp' has been removed as it is broken and unmaintained upstream."; # Added 2025-06-16
   libpseudo = throw "'libpseudo' was removed as it is broken and not maintained upstream"; # Added 2025-05-17
+  libpthreadstubs = libpthread-stubs; # Added 2025-02-04
   libpulseaudio-vanilla = throw "'libpulseaudio-vanilla' has been renamed to/replaced by 'libpulseaudio'"; # Converted to throw 2025-10-27
   libqt5pas = throw "'libqt5pas' has been renamed to/replaced by 'libsForQt5.libqtpas'"; # Converted to throw 2025-10-27
   libquotient = throw "'libquotient' for qt5 was removed as upstream removed qt5 support. Consider explicitly upgrading to qt6 'libquotient'"; # Converted to throw 2025-07-04
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e62432ccf845..60c39ede5e3e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8820,7 +8820,6 @@ with pkgs;
 
   virtualenv-clone = with python3Packages; toPythonApplication virtualenv-clone;
 
-  libpthreadstubs = libpthread-stubs;
   libSM = libsm;
   libX11 = libx11;
   libXau = libxau;
