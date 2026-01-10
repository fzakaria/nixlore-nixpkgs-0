From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] treewide: rename all references to xorg.libXmu to libxmu
Date: Sat, 10 Jan 2026 21:52:32 +0000
Message-ID: <478832.patch.f7815b85385f@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/f7815b85385f36ecf820b3fadac7f1de96ee20da
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/editors/vim/full.nix                      | 4 ++--
 pkgs/applications/graphics/gimp/default.nix                 | 3 ++-
 pkgs/applications/networking/dropbox/default.nix            | 2 +-
 .../networking/remote/citrix-workspace/generic.nix          | 5 +++--
 pkgs/applications/office/softmaker/generic.nix              | 4 ++--
 pkgs/applications/science/astronomy/celestia/default.nix    | 4 ++--
 pkgs/applications/science/math/R/default.nix                | 4 ++--
 pkgs/applications/science/math/wolfram-engine/default.nix   | 3 ++-
 pkgs/applications/video/kodi/unwrapped.nix                  | 4 ++--
 pkgs/applications/video/mythtv/default.nix                  | 6 +++---
 pkgs/applications/virtualization/virtualbox/default.nix     | 4 ++--
 .../virtualization/virtualbox/guest-additions/builder.nix   | 4 ++--
 .../virtualization/virtualbox/guest-additions/default.nix   | 3 ++-
 pkgs/applications/window-managers/jwm/default.nix           | 4 ++--
 pkgs/build-support/appimage/default.nix                     | 2 +-
 pkgs/by-name/al/alttab/package.nix                          | 3 ++-
 pkgs/by-name/an/anydesk/package.nix                         | 3 ++-
 pkgs/by-name/ba/baudline/package.nix                        | 4 ++--
 pkgs/by-name/bo/boinc/package.nix                           | 4 ++--
 pkgs/by-name/bo/bottles/package.nix                         | 2 +-
 pkgs/by-name/cd/cdesktopenv/package.nix                     | 4 ++--
 pkgs/by-name/cg/cgns/package.nix                            | 4 ++--
 pkgs/by-name/ch/chipmunk/package.nix                        | 4 ++--
 pkgs/by-name/de/desmume/package.nix                         | 4 ++--
 pkgs/by-name/ex/extremetuxracer/package.nix                 | 4 ++--
 pkgs/by-name/fb/fbpanel/package.nix                         | 4 ++--
 pkgs/by-name/fl/flightgear/package.nix                      | 4 ++--
 pkgs/by-name/fr/freecad/package.nix                         | 4 ++--
 pkgs/by-name/fr/freenect/package.nix                        | 4 ++--
 pkgs/by-name/ga/gamescope/package.nix                       | 3 ++-
 pkgs/by-name/ge/geant4/package.nix                          | 4 ++--
 pkgs/by-name/ge/genymotion/package.nix                      | 4 ++--
 pkgs/by-name/gl/gle/package.nix                             | 4 ++--
 pkgs/by-name/gl/glui/package.nix                            | 4 ++--
 pkgs/by-name/gn/gnustep-back/package.nix                    | 4 ++--
 pkgs/by-name/gr/groff/package.nix                           | 4 ++--
 pkgs/by-name/gw/gwyddion/package.nix                        | 4 ++--
 pkgs/by-name/ho/houdini/package.nix                         | 2 +-
 pkgs/by-name/hu/hugin/package.nix                           | 4 ++--
 pkgs/by-name/ic/icesl/package.nix                           | 4 ++--
 pkgs/by-name/im/imwheel/package.nix                         | 4 ++--
 pkgs/by-name/ka/katawa-shoujo/package.nix                   | 4 ++--
 pkgs/by-name/la/larswm/package.nix                          | 4 ++--
 pkgs/by-name/lu/lutris/package.nix                          | 2 +-
 pkgs/by-name/lx/lxpanel/package.nix                         | 4 ++--
 pkgs/by-name/ma/mathematica/generic.nix                     | 3 ++-
 pkgs/by-name/mo/molden/package.nix                          | 4 ++--
 pkgs/by-name/mo/motif/package.nix                           | 4 ++--
 pkgs/by-name/ne/netgen/package.nix                          | 4 ++--
 pkgs/by-name/op/opencascade-occt/package.nix                | 4 ++--
 pkgs/by-name/op/opencsg/package.nix                         | 4 ++--
 pkgs/by-name/pa/partio/package.nix                          | 4 ++--
 pkgs/by-name/pc/pcb/package.nix                             | 3 ++-
 pkgs/by-name/pl/plib/package.nix                            | 4 ++--
 pkgs/by-name/sa/saber/package.nix                           | 4 ++--
 pkgs/by-name/si/sil/package.nix                             | 4 ++--
 pkgs/by-name/si/simgear/package.nix                         | 4 ++--
 pkgs/by-name/sn/sndpeek/package.nix                         | 4 ++--
 pkgs/by-name/so/soxt/package.nix                            | 4 ++--
 pkgs/by-name/st/stardust/package.nix                        | 4 ++--
 pkgs/by-name/vn/vncrec/package.nix                          | 4 ++--
 pkgs/by-name/wa/wallutils/package.nix                       | 4 ++--
 pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix       | 4 ++--
 pkgs/by-name/wi/windowmaker/package.nix                     | 4 ++--
 pkgs/by-name/wm/wmctrl/package.nix                          | 4 ++--
 pkgs/by-name/x3/x3270/package.nix                           | 4 ++--
 pkgs/by-name/xa/Xaw3d/package.nix                           | 4 ++--
 pkgs/by-name/xb/xboard/package.nix                          | 4 ++--
 pkgs/by-name/xc/xclip/package.nix                           | 4 ++--
 pkgs/by-name/xc/xconq/package.nix                           | 4 ++--
 pkgs/by-name/xe/xedit/package.nix                           | 4 ++--
 pkgs/by-name/xe/xephem/package.nix                          | 3 ++-
 pkgs/by-name/xf/xfce4-taskmanager/package.nix               | 4 ++--
 pkgs/by-name/xf/xfig/package.nix                            | 4 ++--
 pkgs/by-name/xl/xlogo/package.nix                           | 3 ++-
 pkgs/by-name/xs/xsecurelock/package.nix                     | 4 ++--
 pkgs/by-name/xs/xspim/package.nix                           | 3 ++-
 pkgs/by-name/xw/xwayland/package.nix                        | 4 ++--
 pkgs/by-name/zu/zutty/package.nix                           | 4 ++--
 pkgs/desktops/gnome-2/platform/gtkglext/default.nix         | 4 ++--
 pkgs/development/compilers/gcl/default.nix                  | 4 ++--
 pkgs/development/libraries/glew/1.10.nix                    | 4 ++--
 pkgs/development/libraries/glew/default.nix                 | 4 ++--
 pkgs/development/libraries/ogre/default.nix                 | 4 ++--
 pkgs/tools/typesetting/tex/texlive/bin.nix                  | 4 ++--
 pkgs/top-level/perl-packages.nix                            | 4 ++--
 86 files changed, 169 insertions(+), 157 deletions(-)

diff --git a/pkgs/applications/editors/vim/full.nix b/pkgs/applications/editors/vim/full.nix
index e0816aa5e4c6..952af13f1c68 100644
--- a/pkgs/applications/editors/vim/full.nix
+++ b/pkgs/applications/editors/vim/full.nix
@@ -23,7 +23,7 @@
   libXt,
   libxaw,
   libxau,
-  libXmu,
+  libxmu,
   libsodium,
   libice,
   wayland-scanner,
@@ -185,7 +185,7 @@ stdenv.mkDerivation {
     libXt
     libxaw
     libxau
-    libXmu
+    libxmu
   ]
   ++ lib.optional (guiSupport == "gtk2") gtk2-x11
   ++ lib.optional (guiSupport == "gtk3") gtk3-x11
diff --git a/pkgs/applications/graphics/gimp/default.nix b/pkgs/applications/graphics/gimp/default.nix
index 3e97de6cfee9..413ca38c9d5c 100644
--- a/pkgs/applications/graphics/gimp/default.nix
+++ b/pkgs/applications/graphics/gimp/default.nix
@@ -50,6 +50,7 @@
   appstream,
   desktop-file-utils,
   xorg,
+  libxmu,
   glib-networking,
   json-glib,
   libmypaint,
@@ -188,7 +189,7 @@ stdenv.mkDerivation (finalAttrs: {
     python
     libexif
     xorg.libXpm
-    xorg.libXmu
+    libxmu
     glib-networking
     libmypaint
     mypaint-brushes1
diff --git a/pkgs/applications/networking/dropbox/default.nix b/pkgs/applications/networking/dropbox/default.nix
index a8a70bd1f780..1ed8f47ab5ac 100644
--- a/pkgs/applications/networking/dropbox/default.nix
+++ b/pkgs/applications/networking/dropbox/default.nix
@@ -64,7 +64,7 @@ buildFHSEnv {
       libxext
       libxfixes
       xorg.libXrender
-      xorg.libXmu
+      libxmu
       xorg.libXxf86vm
       libGL
       libxcb
diff --git a/pkgs/applications/networking/remote/citrix-workspace/generic.nix b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
index 1dd13be7196a..b4e1bca01e6d 100644
--- a/pkgs/applications/networking/remote/citrix-workspace/generic.nix
+++ b/pkgs/applications/networking/remote/citrix-workspace/generic.nix
@@ -66,6 +66,7 @@
   which,
   woff2,
   xorg,
+  libxmu,
   libxinerama,
   libxfixes,
   libxext,
@@ -209,7 +210,7 @@ stdenv.mkDerivation rec {
     woff2
     xorg.libXScrnSaver
     libxaw
-    xorg.libXmu
+    libxmu
     xorg.libXtst
     zlib
   ];
@@ -226,7 +227,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     libxinerama
-    xorg.libXmu
+    libxmu
     xorg.libXrender
     xorg.libXtst
     libxcb
diff --git a/pkgs/applications/office/softmaker/generic.nix b/pkgs/applications/office/softmaker/generic.nix
index ba2e7f4a5eef..b9b02b685eab 100644
--- a/pkgs/applications/office/softmaker/generic.nix
+++ b/pkgs/applications/office/softmaker/generic.nix
@@ -13,7 +13,7 @@
   libGL,
   libx11,
   libxext,
-  libXmu,
+  libxmu,
   libXrandr,
   libXrender,
 
@@ -62,7 +62,7 @@ stdenv.mkDerivation {
     libGL
     libx11
     libxext
-    libXmu
+    libxmu
     libXrandr
     libXrender
     (lib.getLib stdenv.cc.cc)
diff --git a/pkgs/applications/science/astronomy/celestia/default.nix b/pkgs/applications/science/astronomy/celestia/default.nix
index 67942ed248ad..d7215163a78b 100644
--- a/pkgs/applications/science/astronomy/celestia/default.nix
+++ b/pkgs/applications/science/astronomy/celestia/default.nix
@@ -9,7 +9,7 @@
   gtkglext,
   libjpeg_turbo,
   libtheora,
-  libXmu,
+  libxmu,
   lua,
   libGLU,
   libGL,
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     perl
     libjpeg_turbo
     libtheora
-    libXmu
+    libxmu
     libGLU
     libGL
   ];
diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
index 2bb4d916ebed..24ee6f0449f1 100644
--- a/pkgs/applications/science/math/R/default.nix
+++ b/pkgs/applications/science/math/R/default.nix
@@ -5,7 +5,7 @@
   bzip2,
   gfortran,
   libx11,
-  libXmu,
+  libxmu,
   libXt,
   libjpeg,
   libpng,
@@ -74,7 +74,7 @@ stdenv.mkDerivation (finalAttrs: {
     bzip2
     gfortran
     libx11
-    libXmu
+    libxmu
     libXt
     libXt
     libjpeg
diff --git a/pkgs/applications/science/math/wolfram-engine/default.nix b/pkgs/applications/science/math/wolfram-engine/default.nix
index 8d3f0f4cbc12..dcca4e6cc961 100644
--- a/pkgs/applications/science/math/wolfram-engine/default.nix
+++ b/pkgs/applications/science/math/wolfram-engine/default.nix
@@ -17,6 +17,7 @@
   unixODBC,
   xkeyboard_config,
   xorg,
+  libxmu,
   libxi,
   libxfixes,
   libxext,
@@ -75,7 +76,7 @@ stdenv.mkDerivation rec {
     libxext
     xorg.libXtst
     libxi
-    xorg.libXmu
+    libxmu
     xorg.libXrender
     libxcb
     libxcursor
diff --git a/pkgs/applications/video/kodi/unwrapped.nix b/pkgs/applications/video/kodi/unwrapped.nix
index 57639826487d..5c1272bc61ab 100644
--- a/pkgs/applications/video/kodi/unwrapped.nix
+++ b/pkgs/applications/video/kodi/unwrapped.nix
@@ -95,7 +95,7 @@
   libx11,
   xorgproto,
   libXt,
-  libXmu,
+  libxmu,
   libxext,
   libxinerama,
   libXrandr,
@@ -353,7 +353,7 @@ stdenv.mkDerivation (
       libx11
       xorgproto
       libXt
-      libXmu
+      libxmu
       libxext.dev
       libxdmcp
       libxinerama
diff --git a/pkgs/applications/video/mythtv/default.nix b/pkgs/applications/video/mythtv/default.nix
index f1fe2188c9b3..5445bcebcb39 100644
--- a/pkgs/applications/video/mythtv/default.nix
+++ b/pkgs/applications/video/mythtv/default.nix
@@ -25,7 +25,7 @@
   libXvMC,
   libxinerama,
   libXxf86vm,
-  libXmu,
+  libxmu,
   yasm,
   libuuid,
   taglib,
@@ -78,10 +78,10 @@ mkDerivation rec {
     libXv
     libXrandr
     libXvMC
-    libXmu
+    libxmu
     libxinerama
     libXxf86vm
-    libXmu
+    libxmu
     libuuid
     taglib
     exiv2
diff --git a/pkgs/applications/virtualization/virtualbox/default.nix b/pkgs/applications/virtualization/virtualbox/default.nix
index 66fe8f4eded6..462cbc5f08ef 100644
--- a/pkgs/applications/virtualization/virtualbox/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/default.nix
@@ -15,7 +15,7 @@
   libxext,
   libxcursor,
   libxfixes,
-  libXmu,
+  libxmu,
   SDL2,
   libcap,
   libGL,
@@ -156,7 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
     pam
     makeself
     perl
-    libXmu
+    libxmu
     libXrandr
     libpng
     libopus
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
index 08533a208e47..76894b65828d 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/builder.nix
@@ -7,7 +7,7 @@
   libxslt,
   libxext,
   libxcursor,
-  libXmu,
+  libxmu,
   glib,
   libXrandr,
   dbus,
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxcursor
     pam
-    libXmu
+    libxmu
     libXrandr
   ];
 
diff --git a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
index ede2143e4afd..1e3c0ae817b1 100644
--- a/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
+++ b/pkgs/applications/virtualization/virtualbox/guest-additions/default.nix
@@ -6,6 +6,7 @@
   dbus,
   kmod,
   xorg,
+  libxmu,
   libxfixes,
   libxext,
   libxcursor,
@@ -109,7 +110,7 @@ stdenv.mkDerivation {
             libx11
             xorg.libXt
             libxext
-            xorg.libXmu
+            libxmu
             libxfixes
             libxcursor
           ]
diff --git a/pkgs/applications/window-managers/jwm/default.nix b/pkgs/applications/window-managers/jwm/default.nix
index d90c8d6827f1..fe71a14f2c1f 100644
--- a/pkgs/applications/window-managers/jwm/default.nix
+++ b/pkgs/applications/window-managers/jwm/default.nix
@@ -14,7 +14,7 @@
   libxext,
   libxft,
   libxinerama,
-  libXmu,
+  libxmu,
   libXpm,
   libjpeg,
   libpng,
@@ -56,7 +56,7 @@ stdenv.mkDerivation rec {
     libxext
     libxft
     libxinerama
-    libXmu
+    libxmu
     libXpm
     libjpeg
     libpng
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 7b40646f1e86..d8fbff120d56 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -188,7 +188,7 @@ rec {
         libudev0-shim
 
         xorg.libXt
-        xorg.libXmu
+        libxmu
         libxcb
         xorg.xcbutil
         xorg.xcbutilwm
diff --git a/pkgs/by-name/al/alttab/package.nix b/pkgs/by-name/al/alttab/package.nix
index f6d8e0ee6f01..5a5ae442d575 100644
--- a/pkgs/by-name/al/alttab/package.nix
+++ b/pkgs/by-name/al/alttab/package.nix
@@ -13,6 +13,7 @@
   which,
   xnee,
   xorg,
+  libxmu,
   libxft,
   libx11,
   xprop,
@@ -46,7 +47,7 @@ stdenv.mkDerivation rec {
     uthash
     libx11
     libxft
-    xorg.libXmu
+    libxmu
     xorg.libXpm
     xorg.libXrandr
     xorg.libXrender
diff --git a/pkgs/by-name/an/anydesk/package.nix b/pkgs/by-name/an/anydesk/package.nix
index f9323fa6fc02..ec373f42a3d2 100644
--- a/pkgs/by-name/an/anydesk/package.nix
+++ b/pkgs/by-name/an/anydesk/package.nix
@@ -18,6 +18,7 @@
   libGL,
   pango,
   xorg,
+  libxmu,
   libxi,
   libxfixes,
   libxext,
@@ -79,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxfixes
     libxi
-    xorg.libXmu
+    libxmu
     xorg.libXrandr
     xorg.libXtst
     xorg.libXt
diff --git a/pkgs/by-name/ba/baudline/package.nix b/pkgs/by-name/ba/baudline/package.nix
index 6afbb33538a8..135586f86ac5 100644
--- a/pkgs/by-name/ba/baudline/package.nix
+++ b/pkgs/by-name/ba/baudline/package.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchurl,
-  libXmu,
+  libxmu,
   libXt,
   libx11,
   libxext,
@@ -13,7 +13,7 @@
 
 let
   rpath = lib.makeLibraryPath [
-    libXmu
+    libxmu
     libXt
     libx11
     libxext
diff --git a/pkgs/by-name/bo/boinc/package.nix b/pkgs/by-name/bo/boinc/package.nix
index 10be8887cbaf..9171a9d7c16f 100644
--- a/pkgs/by-name/bo/boinc/package.nix
+++ b/pkgs/by-name/bo/boinc/package.nix
@@ -9,7 +9,7 @@
   curl,
   libGLU,
   libGL,
-  libXmu,
+  libxmu,
   libxi,
   libglut,
   libjpeg,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals (!headless) [
     libGLU
     libGL
-    libXmu
+    libxmu
     libxi
     libglut
     libjpeg
diff --git a/pkgs/by-name/bo/bottles/package.nix b/pkgs/by-name/bo/bottles/package.nix
index 87ae118280b0..0b9d975cc205 100644
--- a/pkgs/by-name/bo/bottles/package.nix
+++ b/pkgs/by-name/bo/bottles/package.nix
@@ -39,7 +39,7 @@ let
             libxext
             libxi
             libxinerama
-            xorg.libXmu
+            libxmu
             xorg.libXrandr
             xorg.libXrender
             xorg.libXv
diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index d0ee58837f27..a7d262696c37 100644
--- a/pkgs/by-name/cd/cdesktopenv/package.nix
+++ b/pkgs/by-name/cd/cdesktopenv/package.nix
@@ -14,7 +14,7 @@
   libxft,
   xbitmaps,
   libjpeg,
-  libXmu,
+  libxmu,
   libxdmcp,
   libXScrnSaver,
   bdftopcf,
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
     libxft
     xbitmaps
     libjpeg
-    libXmu
+    libxmu
     libxdmcp
     libXScrnSaver
     tcl
diff --git a/pkgs/by-name/cg/cgns/package.nix b/pkgs/by-name/cg/cgns/package.nix
index f027bd13fe79..817d5f39431f 100644
--- a/pkgs/by-name/cg/cgns/package.nix
+++ b/pkgs/by-name/cg/cgns/package.nix
@@ -7,7 +7,7 @@
   gfortran,
   tk,
   hdf5,
-  xorg,
+  libxmu,
   libGLU,
   withTools ? false,
   testers,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withTools [
     tk
-    xorg.libXmu
+    libxmu
     libGLU
   ];
 
diff --git a/pkgs/by-name/ch/chipmunk/package.nix b/pkgs/by-name/ch/chipmunk/package.nix
index cd0c388155f3..a0803dee80c7 100644
--- a/pkgs/by-name/ch/chipmunk/package.nix
+++ b/pkgs/by-name/ch/chipmunk/package.nix
@@ -11,7 +11,7 @@
   libx11,
   xorgproto,
   libxi,
-  libXmu,
+  libxmu,
   fetchpatch,
   libXrandr,
 }:
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     libx11
     xorgproto
     libxi
-    libXmu
+    libxmu
     libXrandr
   ];
 
diff --git a/pkgs/by-name/de/desmume/package.nix b/pkgs/by-name/de/desmume/package.nix
index 94064d3b704c..cc6b654542e4 100644
--- a/pkgs/by-name/de/desmume/package.nix
+++ b/pkgs/by-name/de/desmume/package.nix
@@ -11,7 +11,7 @@
   gtk3,
   intltool,
   libGLU,
-  libXmu,
+  libxmu,
   libpcap,
   libtool,
   lua,
@@ -66,7 +66,7 @@ stdenv.mkDerivation (finalAttrs: {
     alsa-lib
     gtk3
     libGLU
-    libXmu
+    libxmu
     libpcap
     openal
     soundtouch
diff --git a/pkgs/by-name/ex/extremetuxracer/package.nix b/pkgs/by-name/ex/extremetuxracer/package.nix
index f281a820726b..aa68d7d1d44a 100644
--- a/pkgs/by-name/ex/extremetuxracer/package.nix
+++ b/pkgs/by-name/ex/extremetuxracer/package.nix
@@ -11,7 +11,7 @@
   freetype,
   sfml_2,
   libxi,
-  libXmu,
+  libxmu,
   libxext,
   libXt,
   libsm,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     freetype
     sfml_2
     libxi
-    libXmu
+    libxmu
     libxext
     libXt
     libsm
diff --git a/pkgs/by-name/fb/fbpanel/package.nix b/pkgs/by-name/fb/fbpanel/package.nix
index 61851c729b10..d9bd66066453 100644
--- a/pkgs/by-name/fb/fbpanel/package.nix
+++ b/pkgs/by-name/fb/fbpanel/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   libx11,
-  libXmu,
+  libxmu,
   libXpm,
   gtk2,
   libpng,
@@ -31,7 +31,7 @@ stdenv.mkDerivation {
   ];
   buildInputs = [
     libx11
-    libXmu
+    libxmu
     libXpm
     gtk2
     libpng
diff --git a/pkgs/by-name/fl/flightgear/package.nix b/pkgs/by-name/fl/flightgear/package.nix
index d728e47c37d4..c6a2892f4d11 100644
--- a/pkgs/by-name/fl/flightgear/package.nix
+++ b/pkgs/by-name/fl/flightgear/package.nix
@@ -17,7 +17,7 @@
   xorgproto,
   libxext,
   libxi,
-  libXmu,
+  libxmu,
   libXt,
   simgear,
   zlib,
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
     xorgproto
     libxext
     libxi
-    libXmu
+    libxmu
     libXt
     (simgear.override { openscenegraph = openscenegraph; })
     zlib
diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index c98d0a4cd32d..9bee57d7e7fd 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -13,7 +13,7 @@
   libGLU,
   libredwg,
   libspnav,
-  libXmu,
+  libxmu,
   medfile,
   ninja,
   ode,
@@ -81,7 +81,7 @@ freecad-utils.makeCustomizable (
       gts
       hdf5
       libGLU
-      libXmu
+      libxmu
       libspnav
       medfile
       ode
diff --git a/pkgs/by-name/fr/freenect/package.nix b/pkgs/by-name/fr/freenect/package.nix
index f762cd65bca1..847561e5b8bd 100644
--- a/pkgs/by-name/fr/freenect/package.nix
+++ b/pkgs/by-name/fr/freenect/package.nix
@@ -9,7 +9,7 @@
   libGLU,
   libGL,
   libxi,
-  libXmu,
+  libxmu,
 }:
 
 stdenv.mkDerivation rec {
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     libGLU
     libGL
     libxi
-    libXmu
+    libxmu
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/ga/gamescope/package.nix b/pkgs/by-name/ga/gamescope/package.nix
index 0af9d92d65c1..698d68eb3868 100644
--- a/pkgs/by-name/ga/gamescope/package.nix
+++ b/pkgs/by-name/ga/gamescope/package.nix
@@ -9,6 +9,7 @@
   ninja,
   cmake,
   xorg,
+  libxmu,
   libxi,
   libxext,
   libxdamage,
@@ -155,7 +156,7 @@ stdenv.mkDerivation (finalAttrs: {
       libxdamage
       libxext
       libxi
-      xorg.libXmu
+      libxmu
       xorg.libXrender
       xorg.libXres
       xorg.libXtst
diff --git a/pkgs/by-name/ge/geant4/package.nix b/pkgs/by-name/ge/geant4/package.nix
index e066424db06f..244de354acb4 100644
--- a/pkgs/by-name/ge/geant4/package.nix
+++ b/pkgs/by-name/ge/geant4/package.nix
@@ -13,7 +13,7 @@
   libGLX,
   libx11,
   libxext,
-  libXmu,
+  libxmu,
   libXpm,
   motif,
   python3,
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
     lib.optionals enableOpenGLX11 [
       libGLU
       libxext
-      libXmu
+      libxmu
     ]
     ++ lib.optionals enableInventor [
       libXpm
diff --git a/pkgs/by-name/ge/genymotion/package.nix b/pkgs/by-name/ge/genymotion/package.nix
index 2b012a017140..53247915b792 100644
--- a/pkgs/by-name/ge/genymotion/package.nix
+++ b/pkgs/by-name/ge/genymotion/package.nix
@@ -20,7 +20,7 @@
   gtk3,
   pixman,
   # For glewinfo
-  libXmu,
+  libxmu,
   libxi,
   libxext,
 }:
@@ -32,7 +32,7 @@ let
     glib
     libx11
     libxkbcommon
-    libXmu
+    libxmu
     libxi
     libxext
     libGL
diff --git a/pkgs/by-name/gl/gle/package.nix b/pkgs/by-name/gl/gle/package.nix
index f3b79f7f0f38..c6252fe33a02 100644
--- a/pkgs/by-name/gl/gle/package.nix
+++ b/pkgs/by-name/gl/gle/package.nix
@@ -6,7 +6,7 @@
   libglut,
   libx11,
   libXt,
-  libXmu,
+  libxmu,
   libxi,
   libxext,
   libGL,
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     libglut
     libx11
     libXt
-    libXmu
+    libxmu
     libxi
     libxext
   ];
diff --git a/pkgs/by-name/gl/glui/package.nix b/pkgs/by-name/gl/glui/package.nix
index bf9c0a8254c3..08c8486b4381 100644
--- a/pkgs/by-name/gl/glui/package.nix
+++ b/pkgs/by-name/gl/glui/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libxext,
   libxi,
-  libXmu,
+  libxmu,
 }:
 
 stdenv.mkDerivation rec {
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     libglut
     libGLU
     libGL
-    libXmu
+    libxmu
     libxext
     libx11
     libxi
diff --git a/pkgs/by-name/gn/gnustep-back/package.nix b/pkgs/by-name/gn/gnustep-back/package.nix
index f79f3a40beab..0682ff350431 100644
--- a/pkgs/by-name/gn/gnustep-back/package.nix
+++ b/pkgs/by-name/gn/gnustep-back/package.nix
@@ -7,7 +7,7 @@
   freetype,
   gnustep-gui,
   libxft,
-  libXmu,
+  libxmu,
   pkg-config,
   wrapGNUstepAppsHook,
 }:
@@ -31,7 +31,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     fontconfig
     freetype
     libxft
-    libXmu
+    libxmu
   ];
 
   propagatedBuildInputs = [ gnustep-gui ];
diff --git a/pkgs/by-name/gr/groff/package.nix b/pkgs/by-name/gr/groff/package.nix
index dceb33e9f8aa..c58aa80d54d2 100644
--- a/pkgs/by-name/gr/groff/package.nix
+++ b/pkgs/by-name/gr/groff/package.nix
@@ -9,7 +9,7 @@
   libx11,
   libxaw,
   libXt,
-  libXmu, # for postscript and html output
+  libxmu, # for postscript and html output
   enableHtml ? false,
   psutils,
   netpbm, # for html output
@@ -90,7 +90,7 @@ stdenv.mkDerivation rec {
     libx11
     libxaw
     libXt
-    libXmu
+    libxmu
   ]
   ++ lib.optionals enableHtml [
     psutils
diff --git a/pkgs/by-name/gw/gwyddion/package.nix b/pkgs/by-name/gw/gwyddion/package.nix
index 6f7b969aa0c4..f092370b80da 100644
--- a/pkgs/by-name/gw/gwyddion/package.nix
+++ b/pkgs/by-name/gw/gwyddion/package.nix
@@ -17,7 +17,7 @@
   libwebp,
   # libXmu is not used if libunique is.
   libXmuSupport ? false,
-  xorg,
+  libxmu,
   libxsltSupport ? true,
   libxslt,
   fitsSupport ? true,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     libGL
   ]
   ++ lib.optional openexrSupport openexr
-  ++ lib.optional libXmuSupport xorg.libXmu
+  ++ lib.optional libXmuSupport libxmu
   ++ lib.optional fitsSupport cfitsio
   ++ lib.optional libpngSupport libpng
   ++ lib.optional libxsltSupport libxslt
diff --git a/pkgs/by-name/ho/houdini/package.nix b/pkgs/by-name/ho/houdini/package.nix
index f16c7fd7f53b..8839f6f89a07 100644
--- a/pkgs/by-name/ho/houdini/package.nix
+++ b/pkgs/by-name/ho/houdini/package.nix
@@ -44,7 +44,7 @@ buildFHSEnv {
       zstd # needed from 20.0
       libice
       libsm
-      xorg.libXmu
+      libxmu
       libxi
       xorg.libXt
       libxext
diff --git a/pkgs/by-name/hu/hugin/package.nix b/pkgs/by-name/hu/hugin/package.nix
index 3dee35f6f94c..76a2d9b4d44f 100644
--- a/pkgs/by-name/hu/hugin/package.nix
+++ b/pkgs/by-name/hu/hugin/package.nix
@@ -21,7 +21,7 @@
   libtiff,
   libx11,
   libxi,
-  libXmu,
+  libxmu,
   libGLU,
   libGL,
   openexr,
@@ -58,7 +58,7 @@ stdenv.mkDerivation rec {
     libtiff
     libx11
     libxi
-    libXmu
+    libxmu
     libGLU
     libGL
     openexr
diff --git a/pkgs/by-name/ic/icesl/package.nix b/pkgs/by-name/ic/icesl/package.nix
index f4d4e0a9d2fa..b319368f0247 100644
--- a/pkgs/by-name/ic/icesl/package.nix
+++ b/pkgs/by-name/ic/icesl/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchzip,
   libglut,
-  libXmu,
+  libxmu,
   libxi,
   libx11,
   libice,
@@ -21,7 +21,7 @@
 }:
 let
   lpath = lib.makeLibraryPath [
-    libXmu
+    libxmu
     libxi
     libx11
     libglut
diff --git a/pkgs/by-name/im/imwheel/package.nix b/pkgs/by-name/im/imwheel/package.nix
index f6ee2effd96e..0cbaabe46a1b 100644
--- a/pkgs/by-name/im/imwheel/package.nix
+++ b/pkgs/by-name/im/imwheel/package.nix
@@ -5,7 +5,7 @@
   libx11,
   libxext,
   libxi,
-  libXmu,
+  libxmu,
   libXt,
   libXtst,
 }:
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libxi
-    libXmu
+    libxmu
     libXt
     libXtst
   ];
diff --git a/pkgs/by-name/ka/katawa-shoujo/package.nix b/pkgs/by-name/ka/katawa-shoujo/package.nix
index f669d589d874..f89a73117923 100644
--- a/pkgs/by-name/ka/katawa-shoujo/package.nix
+++ b/pkgs/by-name/ka/katawa-shoujo/package.nix
@@ -18,7 +18,7 @@
   libx11,
   libxext,
   libxi,
-  libXmu,
+  libxmu,
   runtimeShell,
   SDL_compat,
   SDL_image,
@@ -83,7 +83,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libxi
-    libXmu
+    libxmu
     libGL
     libGLU
   ];
diff --git a/pkgs/by-name/la/larswm/package.nix b/pkgs/by-name/la/larswm/package.nix
index 1c960bfda035..0104ae782fdc 100644
--- a/pkgs/by-name/la/larswm/package.nix
+++ b/pkgs/by-name/la/larswm/package.nix
@@ -6,7 +6,7 @@
   gccmakedep,
   libx11,
   libxext,
-  libXmu,
+  libxmu,
 }:
 
 stdenv.mkDerivation rec {
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxext
-    libXmu
+    libxmu
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index 98e15903cfeb..c0a9d325f0e6 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -30,7 +30,7 @@ let
       xorg.libXrender
       xorg.libXrandr
       libxcb
-      xorg.libXmu
+      libxmu
       libpthread-stubs
       libxext
       libxdmcp
diff --git a/pkgs/by-name/lx/lxpanel/package.nix b/pkgs/by-name/lx/lxpanel/package.nix
index bfef5de207ad..31f378651304 100644
--- a/pkgs/by-name/lx/lxpanel/package.nix
+++ b/pkgs/by-name/lx/lxpanel/package.nix
@@ -16,7 +16,7 @@
   libfm,
   libwnck,
   libwnck2,
-  libXmu,
+  libxmu,
   libXpm,
   cairo,
   gdk-pixbuf,
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     (libfm.override { inherit withGtk3; })
     (if withGtk3 then libwnck else libwnck2)
-    libXmu
+    libxmu
     libXpm
     cairo
     gdk-pixbuf
diff --git a/pkgs/by-name/ma/mathematica/generic.nix b/pkgs/by-name/ma/mathematica/generic.nix
index 00c93615bf79..2a4d5e7c0724 100644
--- a/pkgs/by-name/ma/mathematica/generic.nix
+++ b/pkgs/by-name/ma/mathematica/generic.nix
@@ -46,6 +46,7 @@
   xcbutilkeysyms,
   xkeyboard_config,
   xorg,
+  libxmu,
   libxi,
   libxinerama,
   libxfixes,
@@ -137,7 +138,7 @@ stdenv.mkDerivation {
     libxfixes
     libxi
     libxinerama
-    xorg.libXmu
+    libxmu
     xorg.libXrandr
     xorg.libXrender
     xorg.libXtst
diff --git a/pkgs/by-name/mo/molden/package.nix b/pkgs/by-name/mo/molden/package.nix
index 07d453675fbd..5493f7c05ffe 100644
--- a/pkgs/by-name/mo/molden/package.nix
+++ b/pkgs/by-name/mo/molden/package.nix
@@ -5,7 +5,7 @@
   which,
   gfortran,
   libGLU,
-  xorg,
+  libxmu,
   libx11,
 }:
 
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
     gfortran
     libGLU
     libx11
-    xorg.libXmu
+    libxmu
   ];
 
   patches = [ ./dont_register_file_types.patch ];
diff --git a/pkgs/by-name/mo/motif/package.nix b/pkgs/by-name/mo/motif/package.nix
index 60185fd84f98..37e5ffa98c32 100644
--- a/pkgs/by-name/mo/motif/package.nix
+++ b/pkgs/by-name/mo/motif/package.nix
@@ -10,7 +10,7 @@
   libxext,
   libxft,
   libXrender,
-  libXmu,
+  libxmu,
   libXt,
   expat,
   libjpeg,
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     libxext
     libxft
     libXrender
-    libXmu
+    libxmu
     libXt
     expat
     libjpeg
diff --git a/pkgs/by-name/ne/netgen/package.nix b/pkgs/by-name/ne/netgen/package.nix
index babe467c9ccd..1272a7e2fed0 100644
--- a/pkgs/by-name/ne/netgen/package.nix
+++ b/pkgs/by-name/ne/netgen/package.nix
@@ -17,7 +17,7 @@
   zlib,
   tcl,
   tk,
-  xorg,
+  libxmu,
   libjpeg,
   ffmpeg,
   catch2,
@@ -102,7 +102,7 @@ stdenv.mkDerivation (finalAttrs: {
     tcl
     tk
     libGLU
-    xorg.libXmu
+    libxmu
     libjpeg
     ffmpeg
     mpi
diff --git a/pkgs/by-name/op/opencascade-occt/package.nix b/pkgs/by-name/op/opencascade-occt/package.nix
index 1b7a098ece01..f401d2cb07f9 100644
--- a/pkgs/by-name/op/opencascade-occt/package.nix
+++ b/pkgs/by-name/op/opencascade-occt/package.nix
@@ -11,7 +11,7 @@
   libGL,
   libGLU,
   libxext,
-  libXmu,
+  libxmu,
   libxi,
   vtk,
   withVtk ? false,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     libGL
     libGLU
     libxext
-    libXmu
+    libxmu
     libxi
     rapidjson
   ]
diff --git a/pkgs/by-name/op/opencsg/package.nix b/pkgs/by-name/op/opencsg/package.nix
index 9fa36ea0f24c..134d6af97caf 100644
--- a/pkgs/by-name/op/opencsg/package.nix
+++ b/pkgs/by-name/op/opencsg/package.nix
@@ -7,7 +7,7 @@
   libGL,
   libglut,
   glew,
-  libXmu,
+  libxmu,
   libxext,
   libx11,
   fixDarwinDylibNames,
@@ -33,7 +33,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libGL
     libglut
-    libXmu
+    libxmu
     libxext
     libx11
   ];
diff --git a/pkgs/by-name/pa/partio/package.nix b/pkgs/by-name/pa/partio/package.nix
index 5d17fdf929ba..f029f6aa557d 100644
--- a/pkgs/by-name/pa/partio/package.nix
+++ b/pkgs/by-name/pa/partio/package.nix
@@ -10,7 +10,7 @@
   zlib,
   swig,
   doxygen,
-  xorg,
+  libxmu,
   libxi,
   python3,
 }:
@@ -43,7 +43,7 @@ stdenv.mkDerivation rec {
     zlib
     swig
     libxi
-    xorg.libXmu
+    libxmu
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
     libglut
diff --git a/pkgs/by-name/pc/pcb/package.nix b/pkgs/by-name/pc/pcb/package.nix
index 7a21f53684aa..4399e2de986a 100644
--- a/pkgs/by-name/pc/pcb/package.nix
+++ b/pkgs/by-name/pc/pcb/package.nix
@@ -20,6 +20,7 @@
   gnome2,
   gd,
   xorg,
+  libxmu,
 }:
 
 stdenv.mkDerivation rec {
@@ -53,7 +54,7 @@ stdenv.mkDerivation rec {
     tk
     gnome2.gtkglext
     gd
-    xorg.libXmu
+    libxmu
   ];
 
   configureFlags = [
diff --git a/pkgs/by-name/pl/plib/package.nix b/pkgs/by-name/pl/plib/package.nix
index 64f23b92657a..1debd1b14c60 100644
--- a/pkgs/by-name/pl/plib/package.nix
+++ b/pkgs/by-name/pl/plib/package.nix
@@ -9,7 +9,7 @@
   SDL,
   libxi,
   libsm,
-  libXmu,
+  libxmu,
   libxext,
   libx11,
 }:
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     # The following libs ought to be propagated build inputs of Mesa.
     libxi
     libsm
-    libXmu
+    libxmu
     libxext
     libx11
   ];
diff --git a/pkgs/by-name/sa/saber/package.nix b/pkgs/by-name/sa/saber/package.nix
index cb8665cc7711..523f863c1d3d 100644
--- a/pkgs/by-name/sa/saber/package.nix
+++ b/pkgs/by-name/sa/saber/package.nix
@@ -7,7 +7,7 @@
   orc,
   webkitgtk_4_1,
   autoPatchelfHook,
-  xorg,
+  libxmu,
   jdk,
   zlib,
   runCommand,
@@ -49,7 +49,7 @@ flutter338.buildFlutterApplication {
     libunwind
     orc
     webkitgtk_4_1
-    xorg.libXmu
+    libxmu
     jdk
   ];
 
diff --git a/pkgs/by-name/si/sil/package.nix b/pkgs/by-name/si/sil/package.nix
index 4985914cb86e..8e3072f82697 100644
--- a/pkgs/by-name/si/sil/package.nix
+++ b/pkgs/by-name/si/sil/package.nix
@@ -8,7 +8,7 @@
   libxaw,
   libXt,
   libxext,
-  libXmu,
+  libxmu,
   makeWrapper,
   writeScript,
 }:
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     libxaw
     libXt
     libxext
-    libXmu
+    libxmu
   ];
 
   sourceRoot = "${src.name}/Sil/src";
diff --git a/pkgs/by-name/si/simgear/package.nix b/pkgs/by-name/si/simgear/package.nix
index e1a9796eecbb..15d0312762c9 100644
--- a/pkgs/by-name/si/simgear/package.nix
+++ b/pkgs/by-name/si/simgear/package.nix
@@ -11,7 +11,7 @@
   libice,
   libsm,
   libXt,
-  libXmu,
+  libxmu,
   libGLU,
   libGL,
   boost179,
@@ -52,7 +52,7 @@ stdenv.mkDerivation rec {
     libice
     libsm
     libXt
-    libXmu
+    libxmu
     libGLU
     libGL
     boost179
diff --git a/pkgs/by-name/sn/sndpeek/package.nix b/pkgs/by-name/sn/sndpeek/package.nix
index 4374471c83b6..c99e9ac3f10c 100644
--- a/pkgs/by-name/sn/sndpeek/package.nix
+++ b/pkgs/by-name/sn/sndpeek/package.nix
@@ -8,7 +8,7 @@
   libgbm,
   libGLU,
   libx11,
-  libXmu,
+  libxmu,
   libxext,
   libxi,
 }:
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     libGLU
     libsndfile
     libx11
-    libXmu
+    libxmu
     libxext
     libxi
   ];
diff --git a/pkgs/by-name/so/soxt/package.nix b/pkgs/by-name/so/soxt/package.nix
index cced4ffa5c4c..65d201b010e3 100644
--- a/pkgs/by-name/so/soxt/package.nix
+++ b/pkgs/by-name/so/soxt/package.nix
@@ -6,7 +6,7 @@
   coin3d,
   motif,
   libxext,
-  libXmu,
+  libxmu,
   libGLU,
   libGL,
 }:
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libGL
     libxext
-    libXmu
+    libxmu
   ];
 
   meta = {
diff --git a/pkgs/by-name/st/stardust/package.nix b/pkgs/by-name/st/stardust/package.nix
index bdd705804248..2066ae3f68e2 100644
--- a/pkgs/by-name/st/stardust/package.nix
+++ b/pkgs/by-name/st/stardust/package.nix
@@ -8,7 +8,7 @@
   SDL_compat,
   libx11,
   libxi,
-  libXmu,
+  libxmu,
   libxext,
   libGLU,
   libGL,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     SDL_compat
     libx11
     libxi
-    libXmu
+    libxmu
     libxext
     libGLU
     libGL
diff --git a/pkgs/by-name/vn/vncrec/package.nix b/pkgs/by-name/vn/vncrec/package.nix
index f709f9536a2f..ac0946e86963 100644
--- a/pkgs/by-name/vn/vncrec/package.nix
+++ b/pkgs/by-name/vn/vncrec/package.nix
@@ -7,7 +7,7 @@
   imake,
   gccmakedep,
   libXt,
-  libXmu,
+  libxmu,
   libxaw,
   libxext,
   libsm,
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
     libx11
     xorgproto
     libXt
-    libXmu
+    libxmu
     libxaw
     libxext
     libsm
diff --git a/pkgs/by-name/wa/wallutils/package.nix b/pkgs/by-name/wa/wallutils/package.nix
index 7a55bd4e55df..54a28cf554f0 100644
--- a/pkgs/by-name/wa/wallutils/package.nix
+++ b/pkgs/by-name/wa/wallutils/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libx11,
   libxcursor,
-  libXmu,
+  libxmu,
   libXpm,
   libheif,
   pkg-config,
@@ -40,7 +40,7 @@ buildGoModule (finalAttrs: {
   buildInputs = [
     libx11
     libxcursor
-    libXmu
+    libxmu
     libXpm
     libheif
     wayland
diff --git a/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix b/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
index bfe3933a76fe..85620f31dcde 100644
--- a/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
+++ b/pkgs/by-name/wi/windowmaker/dockapps/wmsystemtray.nix
@@ -5,7 +5,7 @@
   libx11,
   libxext,
   libxfixes,
-  libXmu,
+  libxmu,
   libXpm,
   pkg-config,
 }:
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxext
     libxfixes
-    libXmu
+    libxmu
     libXpm
   ];
 
diff --git a/pkgs/by-name/wi/windowmaker/package.nix b/pkgs/by-name/wi/windowmaker/package.nix
index 664f4c7f17f1..47b55f6bed8a 100644
--- a/pkgs/by-name/wi/windowmaker/package.nix
+++ b/pkgs/by-name/wi/windowmaker/package.nix
@@ -10,7 +10,7 @@
   libxext,
   libxft,
   libxinerama,
-  libXmu,
+  libxmu,
   libXpm,
   libXrandr,
   libXres,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxext
     libxft
     libxinerama
-    libXmu
+    libxmu
     libXpm
     libXrandr
     libXres
diff --git a/pkgs/by-name/wm/wmctrl/package.nix b/pkgs/by-name/wm/wmctrl/package.nix
index e6abb02fb728..dd40165b7bd4 100644
--- a/pkgs/by-name/wm/wmctrl/package.nix
+++ b/pkgs/by-name/wm/wmctrl/package.nix
@@ -5,7 +5,7 @@
   libx11,
   glib,
   pkg-config,
-  libXmu,
+  libxmu,
 }:
 
 stdenv.mkDerivation rec {
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ glib.dev ];
   buildInputs = [
     libx11
-    libXmu
+    libxmu
     glib
   ];
 
diff --git a/pkgs/by-name/x3/x3270/package.nix b/pkgs/by-name/x3/x3270/package.nix
index 3c2f952e4d1c..36efc0a5703e 100644
--- a/pkgs/by-name/x3/x3270/package.nix
+++ b/pkgs/by-name/x3/x3270/package.nix
@@ -8,7 +8,7 @@
   libx11,
   libXt,
   libxaw,
-  libXmu,
+  libxmu,
   bdftopcf,
   mkfontscale,
   font-adobe-100dpi,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libXt
     libxaw
-    libXmu
+    libxmu
     bdftopcf
     mkfontscale
     font-adobe-100dpi
diff --git a/pkgs/by-name/xa/Xaw3d/package.nix b/pkgs/by-name/xa/Xaw3d/package.nix
index 8437be6fd127..ab70ded4bdab 100644
--- a/pkgs/by-name/xa/Xaw3d/package.nix
+++ b/pkgs/by-name/xa/Xaw3d/package.nix
@@ -6,7 +6,7 @@
   flex,
   pkg-config,
   libxext,
-  libXmu,
+  libxmu,
   libXpm,
   libXp,
   libXt,
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     libXp
   ];
   propagatedBuildInputs = [
-    libXmu
+    libxmu
     libXt
     xorgproto
   ];
diff --git a/pkgs/by-name/xb/xboard/package.nix b/pkgs/by-name/xb/xboard/package.nix
index 5a45aedb88e7..ffafb1e3ab37 100644
--- a/pkgs/by-name/xb/xboard/package.nix
+++ b/pkgs/by-name/xb/xboard/package.nix
@@ -9,7 +9,7 @@
   libxaw,
   libsm,
   libice,
-  libXmu,
+  libxmu,
   libxext,
   gnuchess,
   texinfo,
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
     libxaw
     libsm
     libice
-    libXmu
+    libxmu
     libxext
     gnuchess
     texinfo
diff --git a/pkgs/by-name/xc/xclip/package.nix b/pkgs/by-name/xc/xclip/package.nix
index 5b3383dae99c..c0da3d3cd2dd 100644
--- a/pkgs/by-name/xc/xclip/package.nix
+++ b/pkgs/by-name/xc/xclip/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   autoreconfHook,
-  libXmu,
+  libxmu,
 }:
 
 stdenv.mkDerivation rec {
@@ -19,7 +19,7 @@ stdenv.mkDerivation rec {
 
   nativeBuildInputs = [ autoreconfHook ];
 
-  buildInputs = [ libXmu ];
+  buildInputs = [ libxmu ];
 
   meta = {
     description = "Tool to access the X clipboard from a console application";
diff --git a/pkgs/by-name/xc/xconq/package.nix b/pkgs/by-name/xc/xconq/package.nix
index f65a36544693..456ce4fc7a1b 100644
--- a/pkgs/by-name/xc/xconq/package.nix
+++ b/pkgs/by-name/xc/xconq/package.nix
@@ -5,7 +5,7 @@
   cpio,
   xorgproto,
   libx11,
-  libXmu,
+  libxmu,
   libxaw,
   libXt,
   tcl,
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     cpio
     xorgproto
     libx11
-    libXmu
+    libxmu
     libxaw
     libXt
     tcl
diff --git a/pkgs/by-name/xe/xedit/package.nix b/pkgs/by-name/xe/xedit/package.nix
index 61c9717d7ef9..c2c4b976f24a 100644
--- a/pkgs/by-name/xe/xedit/package.nix
+++ b/pkgs/by-name/xe/xedit/package.nix
@@ -7,7 +7,7 @@
   utilmacros,
   libx11,
   libxaw,
-  libXmu,
+  libxmu,
   libXt,
 }:
 
@@ -38,7 +38,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxaw
-    libXmu
+    libxmu
     libXt
   ];
 
diff --git a/pkgs/by-name/xe/xephem/package.nix b/pkgs/by-name/xe/xephem/package.nix
index ee96fc68f982..d8867ed6fc2b 100644
--- a/pkgs/by-name/xe/xephem/package.nix
+++ b/pkgs/by-name/xe/xephem/package.nix
@@ -10,6 +10,7 @@
   openssl,
   groff,
   xorg,
+  libxmu,
   libxext,
 }:
 
@@ -33,7 +34,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     motif
     openssl
-    xorg.libXmu
+    libxmu
     libxext
     xorg.libXt
   ];
diff --git a/pkgs/by-name/xf/xfce4-taskmanager/package.nix b/pkgs/by-name/xf/xfce4-taskmanager/package.nix
index 651dd872a4ef..01eccbfb52b8 100644
--- a/pkgs/by-name/xf/xfce4-taskmanager/package.nix
+++ b/pkgs/by-name/xf/xfce4-taskmanager/package.nix
@@ -14,7 +14,7 @@
   xfconf,
   libwnck,
   libx11,
-  libXmu,
+  libxmu,
   gitUpdater,
 }:
 
@@ -49,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     xfconf
     libwnck
     libx11
-    libXmu
+    libxmu
   ];
 
   passthru.updateScript = gitUpdater { rev-prefix = "xfce4-taskmanager-"; };
diff --git a/pkgs/by-name/xf/xfig/package.nix b/pkgs/by-name/xf/xfig/package.nix
index eee5f458b65a..503870b2ee45 100644
--- a/pkgs/by-name/xf/xfig/package.nix
+++ b/pkgs/by-name/xf/xfig/package.nix
@@ -6,7 +6,7 @@
   makeWrapper,
   imagemagick,
   libXpm,
-  libXmu,
+  libxmu,
   libxi,
   libXp,
   Xaw3d,
@@ -31,7 +31,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libXpm
-    libXmu
+    libxmu
     libxi
     libXp
     Xaw3d
diff --git a/pkgs/by-name/xl/xlogo/package.nix b/pkgs/by-name/xl/xlogo/package.nix
index d95f97efce73..891d81a0c97b 100644
--- a/pkgs/by-name/xl/xlogo/package.nix
+++ b/pkgs/by-name/xl/xlogo/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitLab,
   xorg,
+  libxmu,
   libxext,
   libxaw,
   libx11,
@@ -37,7 +38,7 @@ stdenv.mkDerivation rec {
     libx11
     libxext
     libsm
-    xorg.libXmu
+    libxmu
     libxaw
     xorg.libXt
   ];
diff --git a/pkgs/by-name/xs/xsecurelock/package.nix b/pkgs/by-name/xs/xsecurelock/package.nix
index ac7af7b5222b..bd6cd90b1b30 100644
--- a/pkgs/by-name/xs/xsecurelock/package.nix
+++ b/pkgs/by-name/xs/xsecurelock/package.nix
@@ -7,7 +7,7 @@
   libx11,
   libxcomposite,
   libxft,
-  libXmu,
+  libxmu,
   libXrandr,
   libxext,
   libXScrnSaver,
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     libx11
     libxcomposite
     libxft
-    libXmu
+    libxmu
     libXrandr
     libxext
     libXScrnSaver
diff --git a/pkgs/by-name/xs/xspim/package.nix b/pkgs/by-name/xs/xspim/package.nix
index 20a360769309..40d88764a470 100644
--- a/pkgs/by-name/xs/xspim/package.nix
+++ b/pkgs/by-name/xs/xspim/package.nix
@@ -6,6 +6,7 @@
   bison,
   flex,
   xorg,
+  libxmu,
   libxext,
   libxaw,
   libx11,
@@ -34,7 +35,7 @@ stdenv.mkDerivation {
     libx11
     libxaw
     libxext
-    xorg.libXmu
+    libxmu
     xorg.libXpm
     xorg.libXt
   ];
diff --git a/pkgs/by-name/xw/xwayland/package.nix b/pkgs/by-name/xw/xwayland/package.nix
index 975ceaff14dc..964382d4a54c 100644
--- a/pkgs/by-name/xw/xwayland/package.nix
+++ b/pkgs/by-name/xw/xwayland/package.nix
@@ -18,7 +18,7 @@
   libxext,
   libxfixes,
   libxfont_2,
-  libXmu,
+  libxmu,
   libXpm,
   libXrender,
   libXres,
@@ -92,7 +92,7 @@ stdenv.mkDerivation rec {
     libxext
     libxfixes
     libxfont_2
-    libXmu
+    libxmu
     libXpm
     libXrender
     libXres
diff --git a/pkgs/by-name/zu/zutty/package.nix b/pkgs/by-name/zu/zutty/package.nix
index 4c493483df57..06f975b68420 100644
--- a/pkgs/by-name/zu/zutty/package.nix
+++ b/pkgs/by-name/zu/zutty/package.nix
@@ -6,7 +6,7 @@
   freetype,
   wafHook,
   python3,
-  libXmu,
+  libxmu,
   glew,
   ucs-fonts,
   nixosTests,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     freetype
-    libXmu
+    libxmu
     glew
   ];
 
diff --git a/pkgs/desktops/gnome-2/platform/gtkglext/default.nix b/pkgs/desktops/gnome-2/platform/gtkglext/default.nix
index 2d23df68ebc1..e37414a46b9a 100644
--- a/pkgs/desktops/gnome-2/platform/gtkglext/default.nix
+++ b/pkgs/desktops/gnome-2/platform/gtkglext/default.nix
@@ -14,7 +14,7 @@
   libGLU,
   libGL,
   pango,
-  xorg,
+  libxmu,
   libx11,
 }:
 
@@ -49,7 +49,7 @@ stdenv.mkDerivation {
     libGL
     pango
     libx11
-    xorg.libXmu
+    libxmu
   ];
 
   preConfigure = ''
diff --git a/pkgs/development/compilers/gcl/default.nix b/pkgs/development/compilers/gcl/default.nix
index 46e36ce591e5..5b9db65dfb72 100644
--- a/pkgs/development/compilers/gcl/default.nix
+++ b/pkgs/development/compilers/gcl/default.nix
@@ -16,7 +16,7 @@
   libxext,
   libXt,
   libxaw,
-  libXmu,
+  libxmu,
 }:
 
 stdenv.mkDerivation rec {
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     libxext
     libXt
     libxaw
-    libXmu
+    libxmu
     zlib
     which
     texinfo
diff --git a/pkgs/development/libraries/glew/1.10.nix b/pkgs/development/libraries/glew/1.10.nix
index 5f768ef4c161..5160b95ef95d 100644
--- a/pkgs/development/libraries/glew/1.10.nix
+++ b/pkgs/development/libraries/glew/1.10.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libGLU,
-  libXmu,
+  libxmu,
   libxi,
   libxext,
   testers,
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    libXmu
+    libxmu
     libxi
     libxext
   ];
diff --git a/pkgs/development/libraries/glew/default.nix b/pkgs/development/libraries/glew/default.nix
index 834b6f739755..bc9265b05632 100644
--- a/pkgs/development/libraries/glew/default.nix
+++ b/pkgs/development/libraries/glew/default.nix
@@ -5,7 +5,7 @@
   fetchpatch,
   cmake,
   libGLU,
-  libXmu,
+  libxmu,
   libxi,
   libxext,
   enableEGL ? (!stdenv.hostPlatform.isDarwin),
@@ -51,7 +51,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ cmake ];
   buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [
-    libXmu
+    libxmu
     libxi
     libxext
   ];
diff --git a/pkgs/development/libraries/ogre/default.nix b/pkgs/development/libraries/ogre/default.nix
index 28714589e2fe..ea1a11560988 100644
--- a/pkgs/development/libraries/ogre/default.nix
+++ b/pkgs/development/libraries/ogre/default.nix
@@ -20,7 +20,7 @@
   libsm,
   libx11,
   libxaw,
-  libXmu,
+  libxmu,
   libXrandr,
   libXrender,
   libXt,
@@ -88,7 +88,7 @@ let
         libsm
         libx11
         libxaw
-        libXmu
+        libxmu
         libXrandr
         libXrender
         libXt
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 928c15f2d374..af8e8089712f 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -18,7 +18,7 @@
   icu,
   ghostscript,
   libXpm,
-  libXmu,
+  libxmu,
   libxext,
   perl,
   perlPackages,
@@ -757,7 +757,7 @@ rec {
       libxaw
       libxi
       xorg.libXpm
-      xorg.libXmu
+      libxmu
       libxaw
       libxext
       libxfixes
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 6085648f2071..c5100c264990 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -26581,7 +26581,7 @@ with self;
       pkgs.libglut
       pkgs.libx11
       pkgs.libxi
-      pkgs.xorg.libXmu
+      pkgs.libxmu
       pkgs.libxext
       pkgs.xdummy
     ];
@@ -27547,7 +27547,7 @@ with self;
     ++ (with pkgs; [
       gsl
       libglut
-      xorg.libXmu
+      libxmu
       libxi
     ]);
 
