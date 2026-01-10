From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 087/100] treewide: rename all references to xorg.libXft to libxft
Date: Sat, 10 Jan 2026 21:52:29 +0000
Message-ID: <478832.patch.67f75d7d3fa9@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/67f75d7d3fa951a517c3639a884c2a4cfd06771c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/applications/audio/rakarrack/default.nix               | 4 ++--
 pkgs/applications/editors/emacs/make-emacs.nix              | 4 ++--
 pkgs/applications/graphics/inkscape/default.nix             | 4 ++--
 pkgs/applications/graphics/sxiv/default.nix                 | 4 ++--
 .../terminal-emulators/rxvt-unicode/default.nix             | 4 ++--
 pkgs/applications/window-managers/jwm/default.nix           | 4 ++--
 pkgs/applications/window-managers/lemonbar/xft.nix          | 4 ++--
 pkgs/applications/window-managers/tabbed/default.nix        | 4 ++--
 pkgs/build-support/appimage/default.nix                     | 2 +-
 pkgs/build-support/build-mozilla-mach/default.nix           | 3 ++-
 pkgs/by-name/ae/aeolus/package.nix                          | 4 ++--
 pkgs/by-name/al/alttab/package.nix                          | 3 ++-
 pkgs/by-name/an/andyetitmoves/package.nix                   | 4 ++--
 pkgs/by-name/be/bemenu/package.nix                          | 3 ++-
 pkgs/by-name/be/bepass/package.nix                          | 4 ++--
 pkgs/by-name/be/berry/package.nix                           | 4 ++--
 pkgs/by-name/be/bevelbar/package.nix                        | 4 ++--
 pkgs/by-name/bl/bluespec/package.nix                        | 4 ++--
 pkgs/by-name/cd/cdesktopenv/package.nix                     | 4 ++--
 pkgs/by-name/ce/cernlib/package.nix                         | 3 ++-
 pkgs/by-name/ci/cinelerra/package.nix                       | 4 ++--
 pkgs/by-name/cw/cwm/package.nix                             | 4 ++--
 pkgs/by-name/de/deadpixi-sam-unstable/package.nix           | 4 ++--
 pkgs/by-name/dm/dmenu-rs/package.nix                        | 4 ++--
 pkgs/by-name/dm/dmenu/package.nix                           | 4 ++--
 pkgs/by-name/dw/dwm/package.nix                             | 4 ++--
 pkgs/by-name/dz/dzen2/package.nix                           | 4 ++--
 pkgs/by-name/e1/e16/package.nix                             | 4 ++--
 pkgs/by-name/eb/ebumeter/package.nix                        | 4 ++--
 pkgs/by-name/ed/edit/package.nix                            | 4 ++--
 pkgs/by-name/fl/fluxbox/package.nix                         | 4 ++--
 pkgs/by-name/fv/fvwm2/package.nix                           | 4 ++--
 pkgs/by-name/fv/fvwm3/package.nix                           | 4 ++--
 pkgs/by-name/gm/gmsh/package.nix                            | 3 ++-
 pkgs/by-name/gn/gnustep-back/package.nix                    | 4 ++--
 pkgs/by-name/go/gorilla-bin/package.nix                     | 4 ++--
 pkgs/by-name/ha/hackedbox/package.nix                       | 4 ++--
 pkgs/by-name/he/herbe/package.nix                           | 4 ++--
 pkgs/by-name/he/herbstluftwm/package.nix                    | 4 ++--
 pkgs/by-name/hu/hubstaff/package.nix                        | 4 ++--
 pkgs/by-name/ic/icewm/package.nix                           | 4 ++--
 pkgs/by-name/im/imlib2/package.nix                          | 4 ++--
 pkgs/by-name/in/infamousPlugins/package.nix                 | 4 ++--
 pkgs/by-name/ja/jaaa/package.nix                            | 4 ++--
 pkgs/by-name/ja/japa/package.nix                            | 4 ++--
 pkgs/by-name/je/jed/package.nix                             | 4 ++--
 pkgs/by-name/ka/katriawm/package.nix                        | 4 ++--
 pkgs/by-name/li/libclxclient/package.nix                    | 6 +++---
 pkgs/by-name/li/libmatchbox/package.nix                     | 4 ++--
 pkgs/by-name/lu/lukesmithxyz-st/package.nix                 | 4 ++--
 pkgs/by-name/mc/mcaimi-st/package.nix                       | 4 ++--
 pkgs/by-name/ml/mlterm/package.nix                          | 4 ++--
 pkgs/by-name/mo/motif/package.nix                           | 4 ++--
 pkgs/by-name/no/notion/package.nix                          | 4 ++--
 pkgs/by-name/ns/nsxiv/package.nix                           | 4 ++--
 pkgs/by-name/nt/ntk/package.nix                             | 4 ++--
 pkgs/by-name/ox/oxwm/package.nix                            | 4 ++--
 pkgs/by-name/pa/pango/package.nix                           | 4 ++--
 pkgs/by-name/pc/pcmanx-gtk2/package.nix                     | 4 ++--
 pkgs/by-name/pe/pekwm/package.nix                           | 4 ++--
 pkgs/by-name/pi/pinentry-dmenu/package.nix                  | 4 ++--
 pkgs/by-name/pm/pmenu/package.nix                           | 4 ++--
 pkgs/by-name/ra/ragnarwm/package.nix                        | 4 ++--
 pkgs/by-name/ra/ratpoison/package.nix                       | 4 ++--
 pkgs/by-name/rk/rkrlv2/package.nix                          | 4 ++--
 pkgs/by-name/rl/rlaunch/package.nix                         | 3 ++-
 pkgs/by-name/ro/root/package.nix                            | 3 ++-
 pkgs/by-name/sa/saleae-logic/package.nix                    | 4 ++--
 pkgs/by-name/sc/scilab-bin/package.nix                      | 3 ++-
 pkgs/by-name/se/sent/package.nix                            | 4 ++--
 pkgs/by-name/sh/shod/package.nix                            | 4 ++--
 pkgs/by-name/sk/skippy-xd/package.nix                       | 4 ++--
 pkgs/by-name/sn/snd/package.nix                             | 3 ++-
 pkgs/by-name/sp/spectrwm/package.nix                        | 4 ++--
 pkgs/by-name/st/st-snazzy/package.nix                       | 4 ++--
 pkgs/by-name/st/st/package.nix                              | 4 ++--
 pkgs/by-name/st/stw/package.nix                             | 4 ++--
 pkgs/by-name/su/sumo/package.nix                            | 3 ++-
 pkgs/by-name/sv/svkbd/package.nix                           | 4 ++--
 pkgs/by-name/sw/swi-prolog/package.nix                      | 4 ++--
 pkgs/by-name/te/ted/package.nix                             | 4 ++--
 pkgs/by-name/te/tetraproc/package.nix                       | 3 ++-
 pkgs/by-name/ti/tigervnc/package.nix                        | 3 ++-
 pkgs/by-name/un/unicon-lang/package.nix                     | 4 ++--
 pkgs/by-name/ut/utox/package.nix                            | 4 ++--
 pkgs/by-name/vi/vivaldi/package.nix                         | 4 ++--
 pkgs/by-name/vm/vmware-workstation/package.nix              | 3 ++-
 pkgs/by-name/wa/warpd/package.nix                           | 4 ++--
 pkgs/by-name/we/wechat-uos/package.nix                      | 3 ++-
 pkgs/by-name/we/weylus/package.nix                          | 3 ++-
 pkgs/by-name/wi/windowlab/package.nix                       | 4 ++--
 pkgs/by-name/wi/windowmaker/package.nix                     | 4 ++--
 pkgs/by-name/wm/wmfs/package.nix                            | 4 ++--
 pkgs/by-name/wm/wmii/package.nix                            | 4 ++--
 pkgs/by-name/wo/wordgrinder/package.nix                     | 6 +++---
 pkgs/by-name/xa/xawtv/package.nix                           | 4 ++--
 pkgs/by-name/xf/xfe/package.nix                             | 4 ++--
 pkgs/by-name/xf/xfig/package.nix                            | 4 ++--
 pkgs/by-name/xf/xfractint/package.nix                       | 4 ++--
 pkgs/by-name/xi/xine-ui/package.nix                         | 4 ++--
 pkgs/by-name/xk/xkbd/package.nix                            | 4 ++--
 pkgs/by-name/xm/xmenu/package.nix                           | 4 ++--
 pkgs/by-name/xn/xnotify/package.nix                         | 4 ++--
 pkgs/by-name/xo/xosd-xft/package.nix                        | 3 ++-
 pkgs/by-name/xp/xprompt/package.nix                         | 4 ++--
 pkgs/by-name/xs/xscreensaver/package.nix                    | 4 ++--
 pkgs/by-name/xs/xsecurelock/package.nix                     | 4 ++--
 pkgs/by-name/xs/xst/package.nix                             | 4 ++--
 pkgs/by-name/xt/xterm/package.nix                           | 3 ++-
 pkgs/by-name/zi/zita-at1/package.nix                        | 4 ++--
 pkgs/development/embedded/arduino/arduino-core/default.nix  | 3 ++-
 pkgs/development/libraries/fltk/1.4.nix                     | 4 ++--
 pkgs/development/libraries/fltk/default.nix                 | 4 ++--
 pkgs/development/libraries/fox/default.nix                  | 4 ++--
 pkgs/development/libraries/fox/fox-1.6.nix                  | 4 ++--
 pkgs/development/libraries/libopenshot-audio/default.nix    | 4 ++--
 pkgs/development/libraries/tk/generic.nix                   | 4 ++--
 pkgs/development/ocaml-modules/graphics/default.nix         | 4 ++--
 pkgs/development/r-modules/default.nix                      | 4 ++--
 pkgs/kde/plasma/plasma-desktop/default.nix                  | 3 ++-
 pkgs/kde/plasma/plasma-workspace/default.nix                | 3 ++-
 pkgs/os-specific/linux/conky/default.nix                    | 4 ++--
 pkgs/top-level/nim-overrides.nix                            | 3 ++-
 123 files changed, 247 insertions(+), 226 deletions(-)

diff --git a/pkgs/applications/audio/rakarrack/default.nix b/pkgs/applications/audio/rakarrack/default.nix
index 7bbc20ac0c4c..5bd5f4df19c6 100644
--- a/pkgs/applications/audio/rakarrack/default.nix
+++ b/pkgs/applications/audio/rakarrack/default.nix
@@ -6,7 +6,7 @@
   alsa-utils,
   fltk,
   libjack2,
-  libXft,
+  libxft,
   libXpm,
   libjpeg,
   libpng,
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     alsa-utils
     fltk
     libjack2
-    libXft
+    libxft
     libXpm
     libjpeg
     libpng
diff --git a/pkgs/applications/editors/emacs/make-emacs.nix b/pkgs/applications/editors/emacs/make-emacs.nix
index 45693642de3d..d386c88eee60 100644
--- a/pkgs/applications/editors/emacs/make-emacs.nix
+++ b/pkgs/applications/editors/emacs/make-emacs.nix
@@ -32,7 +32,7 @@
   jansson,
   libxaw,
   libxcursor,
-  libXft,
+  libxft,
   libXi,
   libXpm,
   libXrandr,
@@ -347,7 +347,7 @@ stdenv.mkDerivation (finalAttrs: {
     cairo
   ]
   ++ lib.optionals (withX && !withCairo) [
-    libXft
+    libxft
   ]
   ++ lib.optionals withXinput2 [
     libXi
diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 4b3ad8215705..727b491ba835 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -31,7 +31,7 @@
   libsigcxx,
   libvisio,
   libwpg,
-  libXft,
+  libxft,
   libxml2,
   libxslt,
   ninja,
@@ -157,7 +157,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsigcxx
     libvisio
     libwpg
-    libXft
+    libxft
     libxml2
     libxslt
     perlPackages.perl
diff --git a/pkgs/applications/graphics/sxiv/default.nix b/pkgs/applications/graphics/sxiv/default.nix
index 4fcd2792617e..a4d12da344e4 100644
--- a/pkgs/applications/graphics/sxiv/default.nix
+++ b/pkgs/applications/graphics/sxiv/default.nix
@@ -2,7 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  libXft,
+  libxft,
   imlib2,
   giflib,
   libexif,
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   preBuild = lib.optionalString (conf != null) "cp ${configFile} config.def.h";
 
   buildInputs = [
-    libXft
+    libxft
     imlib2
     giflib
     libexif
diff --git a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
index 687b35f28427..c25fc3841d80 100644
--- a/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
+++ b/pkgs/applications/terminal-emulators/rxvt-unicode/default.nix
@@ -6,7 +6,7 @@
   makeDesktopItem,
   libx11,
   libXt,
-  libXft,
+  libxft,
   libXrender,
   libxext,
   ncurses,
@@ -68,7 +68,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libx11
     libXt
-    libXft
+    libxft
     ncurses # required to build the terminfo file
     fontconfig
     freetype
diff --git a/pkgs/applications/window-managers/jwm/default.nix b/pkgs/applications/window-managers/jwm/default.nix
index 45864267f228..18bcd0e926e6 100644
--- a/pkgs/applications/window-managers/jwm/default.nix
+++ b/pkgs/applications/window-managers/jwm/default.nix
@@ -12,7 +12,7 @@
   libxau,
   libxdmcp,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libXmu,
   libXpm,
@@ -54,7 +54,7 @@ stdenv.mkDerivation rec {
     libxau
     libxdmcp
     libxext
-    libXft
+    libxft
     libXinerama
     libXmu
     libXpm
diff --git a/pkgs/applications/window-managers/lemonbar/xft.nix b/pkgs/applications/window-managers/lemonbar/xft.nix
index d2fb54a330ea..f288bf4ee0fb 100644
--- a/pkgs/applications/window-managers/lemonbar/xft.nix
+++ b/pkgs/applications/window-managers/lemonbar/xft.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   perl,
   libxcb,
-  libXft,
+  libxft,
 }:
 
 stdenv.mkDerivation {
@@ -20,7 +20,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libxcb
-    libXft
+    libxft
     perl
   ];
 
diff --git a/pkgs/applications/window-managers/tabbed/default.nix b/pkgs/applications/window-managers/tabbed/default.nix
index 12d0b016468b..d1fb089ca0f1 100644
--- a/pkgs/applications/window-managers/tabbed/default.nix
+++ b/pkgs/applications/window-managers/tabbed/default.nix
@@ -4,7 +4,7 @@
   fetchgit,
   xorgproto,
   libx11,
-  libXft,
+  libxft,
   customConfig ? null,
   patches ? [ ],
 }:
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     xorgproto
     libx11
-    libXft
+    libxft
   ];
 
   makeFlags = [ "CC:=$(CC)" ];
diff --git a/pkgs/build-support/appimage/default.nix b/pkgs/build-support/appimage/default.nix
index 4a1c3480f6d5..29602d2284b8 100644
--- a/pkgs/build-support/appimage/default.nix
+++ b/pkgs/build-support/appimage/default.nix
@@ -228,7 +228,7 @@ rec {
         libgcrypt
         libvpx
         librsvg
-        xorg.libXft
+        libxft
         libvdpau
         alsa-lib
 
diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index e96c5ba40b0b..ab9cc237765f 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -94,6 +94,7 @@ in
   onnxruntime,
   pango,
   xorg,
+  libxft,
   libxext,
   libxdamage,
   libxcursor,
@@ -568,7 +569,7 @@ buildStdenv.mkDerivation {
       libxcursor
       libxdamage
       libxext
-      xorg.libXft
+      libxft
       xorg.libXi
       xorg.libXrender
       xorg.libXt
diff --git a/pkgs/by-name/ae/aeolus/package.nix b/pkgs/by-name/ae/aeolus/package.nix
index 470da7229459..268a9626c2de 100644
--- a/pkgs/by-name/ae/aeolus/package.nix
+++ b/pkgs/by-name/ae/aeolus/package.nix
@@ -8,7 +8,7 @@
   libjack2,
   libclxclient,
   libx11,
-  libXft,
+  libxft,
   readline,
   aeolus-stops,
 }:
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
     libjack2
     libclxclient
     libx11
-    libXft
+    libxft
     readline
   ];
 
diff --git a/pkgs/by-name/al/alttab/package.nix b/pkgs/by-name/al/alttab/package.nix
index 1a42286847e2..f6d8e0ee6f01 100644
--- a/pkgs/by-name/al/alttab/package.nix
+++ b/pkgs/by-name/al/alttab/package.nix
@@ -13,6 +13,7 @@
   which,
   xnee,
   xorg,
+  libxft,
   libx11,
   xprop,
   xeyes,
@@ -44,7 +45,7 @@ stdenv.mkDerivation rec {
     libpng
     uthash
     libx11
-    xorg.libXft
+    libxft
     xorg.libXmu
     xorg.libXpm
     xorg.libXrandr
diff --git a/pkgs/by-name/an/andyetitmoves/package.nix b/pkgs/by-name/an/andyetitmoves/package.nix
index 26da0061a9f0..5f680c234fd9 100644
--- a/pkgs/by-name/an/andyetitmoves/package.nix
+++ b/pkgs/by-name/an/andyetitmoves/package.nix
@@ -6,7 +6,7 @@
   libogg,
   libtheora,
   SDL,
-  libXft,
+  libxft,
   SDL_image,
   zlib,
   libx11,
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
     libogg
     libtheora
     SDL
-    libXft
+    libxft
     SDL_image
     zlib
     libx11
diff --git a/pkgs/by-name/be/bemenu/package.nix b/pkgs/by-name/be/bemenu/package.nix
index 5fe1bbf2b9a2..ddb2e6203546 100644
--- a/pkgs/by-name/be/bemenu/package.nix
+++ b/pkgs/by-name/be/bemenu/package.nix
@@ -18,6 +18,7 @@
   wayland-scanner,
   x11Support ? stdenv.hostPlatform.isLinux,
   xorg,
+  libxft,
   libxdmcp,
   libx11,
   libpthread-stubs,
@@ -62,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optionals x11Support [
     libx11
     xorg.libXinerama
-    xorg.libXft
+    libxft
     libxdmcp
     libpthread-stubs
     libxcb
diff --git a/pkgs/by-name/be/bepass/package.nix b/pkgs/by-name/be/bepass/package.nix
index 2b3245fea39e..495df68dfc1a 100644
--- a/pkgs/by-name/be/bepass/package.nix
+++ b/pkgs/by-name/be/bepass/package.nix
@@ -5,7 +5,7 @@
   enableGUI ? false, # upstream working in progress
   pkg-config,
   glfw,
-  xorg,
+  libxft,
   libxcursor,
   libXrandr,
   libXinerama,
@@ -33,7 +33,7 @@ buildGoModule rec {
   nativeBuildInputs = lib.optionals enableGUI [ pkg-config ];
   buildInputs = lib.optionals enableGUI [
     glfw
-    xorg.libXft
+    libxft
     libxcursor
     libXrandr
     libXinerama
diff --git a/pkgs/by-name/be/berry/package.nix b/pkgs/by-name/be/berry/package.nix
index dc0e86a7d428..8d82fb095f87 100644
--- a/pkgs/by-name/be/berry/package.nix
+++ b/pkgs/by-name/be/berry/package.nix
@@ -7,7 +7,7 @@
   freetype,
   libx11,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   makeDesktopItem,
   pkg-config,
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libxext
-    libXft
+    libxft
     libXinerama
     fontconfig
     freetype
diff --git a/pkgs/by-name/be/bevelbar/package.nix b/pkgs/by-name/be/bevelbar/package.nix
index 592f750e9663..f74f9c09d6f4 100644
--- a/pkgs/by-name/be/bevelbar/package.nix
+++ b/pkgs/by-name/be/bevelbar/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   libx11,
-  libXft,
+  libxft,
   libXrandr,
   gitUpdater,
 }:
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
     libXrandr
   ];
 
diff --git a/pkgs/by-name/bl/bluespec/package.nix b/pkgs/by-name/bl/bluespec/package.nix
index 6e83f67a2113..d5d1ac88333a 100644
--- a/pkgs/by-name/bl/bluespec/package.nix
+++ b/pkgs/by-name/bl/bluespec/package.nix
@@ -13,7 +13,7 @@
   pkg-config,
   tcl,
   tk,
-  xorg,
+  libxft,
   yices, # bsc uses a patched version of yices
   zlib,
   ghc,
@@ -151,7 +151,7 @@ stdenv.mkDerivation rec {
     tcl
     tk
     which
-    xorg.libXft
+    libxft
     zlib
   ];
 
diff --git a/pkgs/by-name/cd/cdesktopenv/package.nix b/pkgs/by-name/cd/cdesktopenv/package.nix
index cb4d8f6af875..3c119e1baf70 100644
--- a/pkgs/by-name/cd/cdesktopenv/package.nix
+++ b/pkgs/by-name/cd/cdesktopenv/package.nix
@@ -11,7 +11,7 @@
   libxext,
   libtirpc,
   motif,
-  libXft,
+  libxft,
   xbitmaps,
   libjpeg,
   libXmu,
@@ -74,7 +74,7 @@ stdenv.mkDerivation rec {
     libxext
     libtirpc
     motif
-    libXft
+    libxft
     xbitmaps
     libjpeg
     libXmu
diff --git a/pkgs/by-name/ce/cernlib/package.nix b/pkgs/by-name/ce/cernlib/package.nix
index 802eb09474e1..75b02399e588 100644
--- a/pkgs/by-name/ce/cernlib/package.nix
+++ b/pkgs/by-name/ce/cernlib/package.nix
@@ -10,6 +10,7 @@
   libnsl,
   motif,
   xorg,
+  libxft,
   libxaw,
   libx11,
   libxcrypt,
@@ -55,7 +56,7 @@ stdenv.mkDerivation rec {
     openssl
     libx11
     libxaw
-    xorg.libXft
+    libxft
     xorg.libXt
     libxcrypt
     motif
diff --git a/pkgs/by-name/ci/cinelerra/package.nix b/pkgs/by-name/ci/cinelerra/package.nix
index e7c010260fe2..b6f1f9d1fc39 100644
--- a/pkgs/by-name/ci/cinelerra/package.nix
+++ b/pkgs/by-name/ci/cinelerra/package.nix
@@ -30,7 +30,7 @@
   libXv,
   libXi,
   libx11,
-  libXft,
+  libxft,
   xorgproto,
   libtheora,
   libpng,
@@ -101,7 +101,7 @@ stdenv.mkDerivation {
     libXv
     libXi
     libx11
-    libXft
+    libxft
     xorgproto
     libtheora
     libpng
diff --git a/pkgs/by-name/cw/cwm/package.nix b/pkgs/by-name/cw/cwm/package.nix
index 52c685ffae3d..de605b077d4a 100644
--- a/pkgs/by-name/cw/cwm/package.nix
+++ b/pkgs/by-name/cw/cwm/package.nix
@@ -5,7 +5,7 @@
   libx11,
   libXinerama,
   libXrandr,
-  libXft,
+  libxft,
   bison,
   pkg-config,
 }:
@@ -32,7 +32,7 @@ stdenv.mkDerivation rec {
     libx11
     libXinerama
     libXrandr
-    libXft
+    libxft
   ];
 
   prePatch = ''sed -i "s@/usr/local@$out@" Makefile'';
diff --git a/pkgs/by-name/de/deadpixi-sam-unstable/package.nix b/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
index a9b86f59d1b2..e6139cade224 100644
--- a/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
+++ b/pkgs/by-name/de/deadpixi-sam-unstable/package.nix
@@ -6,7 +6,7 @@
   libx11,
   libXi,
   libXt,
-  libXft,
+  libxft,
 }:
 
 stdenv.mkDerivation {
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
     libx11
     libXi
     libXt
-    libXft
+    libxft
   ];
   # build fails when run in parallel
   enableParallelBuilding = false;
diff --git a/pkgs/by-name/dm/dmenu-rs/package.nix b/pkgs/by-name/dm/dmenu-rs/package.nix
index cb1b5dcb97e5..80672093d5e4 100644
--- a/pkgs/by-name/dm/dmenu-rs/package.nix
+++ b/pkgs/by-name/dm/dmenu-rs/package.nix
@@ -13,7 +13,7 @@
   # buildInputs
   expat,
   fontconfig,
-  libXft,
+  libxft,
   libXinerama,
   libxcb,
   aspell,
@@ -60,7 +60,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     expat
     fontconfig
-    libXft
+    libxft
     libXinerama
     libxcb
   ]
diff --git a/pkgs/by-name/dm/dmenu/package.nix b/pkgs/by-name/dm/dmenu/package.nix
index a05b31ef0fab..7e1de074d054 100644
--- a/pkgs/by-name/dm/dmenu/package.nix
+++ b/pkgs/by-name/dm/dmenu/package.nix
@@ -5,7 +5,7 @@
   fontconfig,
   libx11,
   libXinerama,
-  libXft,
+  libxft,
   writeText,
   # customization
   config,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     libx11
     libXinerama
-    libXft
+    libxft
   ]
   ++ extraLibs;
 
diff --git a/pkgs/by-name/dw/dwm/package.nix b/pkgs/by-name/dw/dwm/package.nix
index 0549be79e625..d2ae8dd87f7f 100644
--- a/pkgs/by-name/dw/dwm/package.nix
+++ b/pkgs/by-name/dw/dwm/package.nix
@@ -4,7 +4,7 @@
   fetchzip,
   libx11,
   libXinerama,
-  libXft,
+  libxft,
   writeText,
   pkg-config,
   # customization
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libx11
     libXinerama
-    libXft
+    libxft
   ]
   ++ extraLibs;
 
diff --git a/pkgs/by-name/dz/dzen2/package.nix b/pkgs/by-name/dz/dzen2/package.nix
index e8f0edb8a8b2..ecd4e33f410f 100644
--- a/pkgs/by-name/dz/dzen2/package.nix
+++ b/pkgs/by-name/dz/dzen2/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   pkg-config,
   libx11,
-  libXft,
+  libxft,
   libXinerama,
   libXpm,
 }:
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ pkg-config ];
   buildInputs = [
     libx11
-    libXft
+    libxft
     libXinerama
     libXpm
   ];
diff --git a/pkgs/by-name/e1/e16/package.nix b/pkgs/by-name/e1/e16/package.nix
index d7fdb16d2807..389c962eefee 100644
--- a/pkgs/by-name/e1/e16/package.nix
+++ b/pkgs/by-name/e1/e16/package.nix
@@ -10,7 +10,7 @@
   libxdamage,
   libxext,
   libxfixes,
-  libXft,
+  libxft,
   libXinerama,
   libXrandr,
   libpulseaudio,
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
     libxdamage
     libxext
     libxfixes
-    libXft
+    libxft
     libXinerama
     libXrandr
     libpulseaudio
diff --git a/pkgs/by-name/eb/ebumeter/package.nix b/pkgs/by-name/eb/ebumeter/package.nix
index 24da2da55606..d9ebc8d37275 100644
--- a/pkgs/by-name/eb/ebumeter/package.nix
+++ b/pkgs/by-name/eb/ebumeter/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXft,
+  libxft,
   libclthreads,
   libclxclient,
   libjack2,
@@ -23,7 +23,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
     libclthreads
     libclxclient
     libjack2
diff --git a/pkgs/by-name/ed/edit/package.nix b/pkgs/by-name/ed/edit/package.nix
index 3491e1182d93..7fc5627cf9c3 100644
--- a/pkgs/by-name/ed/edit/package.nix
+++ b/pkgs/by-name/ed/edit/package.nix
@@ -4,7 +4,7 @@
   fetchgit,
   cwebbin,
   libx11,
-  libXft,
+  libxft,
   ncurses,
   pkg-config,
   unzip,
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
     ncurses
   ];
 
diff --git a/pkgs/by-name/fl/fluxbox/package.nix b/pkgs/by-name/fl/fluxbox/package.nix
index 6a2615cb48c2..21d05cb851a2 100644
--- a/pkgs/by-name/fl/fluxbox/package.nix
+++ b/pkgs/by-name/fl/fluxbox/package.nix
@@ -6,7 +6,7 @@
   freetype,
   fribidi,
   libxext,
-  libXft,
+  libxft,
   libXpm,
   libXrandr,
   libXrender,
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     freetype
     fribidi
     libxext
-    libXft
+    libxft
     libXpm
     libXrandr
     libXrender
diff --git a/pkgs/by-name/fv/fvwm2/package.nix b/pkgs/by-name/fv/fvwm2/package.nix
index 0da84971cda4..532aa453c8c0 100644
--- a/pkgs/by-name/fv/fvwm2/package.nix
+++ b/pkgs/by-name/fv/fvwm2/package.nix
@@ -8,7 +8,7 @@
   freetype,
   fribidi,
   libxcursor,
-  libXft,
+  libxft,
   libXinerama,
   libXpm,
   libXt,
@@ -46,7 +46,7 @@ stdenv.mkDerivation rec {
     freetype
     fribidi
     libxcursor
-    libXft
+    libxft
     libXinerama
     libXpm
     libXt
diff --git a/pkgs/by-name/fv/fvwm3/package.nix b/pkgs/by-name/fv/fvwm3/package.nix
index 43c2d30de020..407d9afa164d 100644
--- a/pkgs/by-name/fv/fvwm3/package.nix
+++ b/pkgs/by-name/fv/fvwm3/package.nix
@@ -10,7 +10,7 @@
   libsm,
   libx11,
   libxcursor,
-  libXft,
+  libxft,
   libXi,
   libXinerama,
   libXpm,
@@ -55,7 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libx11
     libxcursor
-    libXft
+    libxft
     libXi
     libXinerama
     libXpm
diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
index 21d0167d7aa2..b44966dd2aa6 100644
--- a/pkgs/by-name/gm/gmsh/package.nix
+++ b/pkgs/by-name/gm/gmsh/package.nix
@@ -15,6 +15,7 @@
   libGL,
   libGLU,
   xorg,
+  libxft,
   libxfixes,
   libxext,
   libxcursor,
@@ -63,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxcursor
     libxfixes
     libxext
-    xorg.libXft
+    libxft
     xorg.libXinerama
     libx11
     libsm
diff --git a/pkgs/by-name/gn/gnustep-back/package.nix b/pkgs/by-name/gn/gnustep-back/package.nix
index 3db12b924fda..f79f3a40beab 100644
--- a/pkgs/by-name/gn/gnustep-back/package.nix
+++ b/pkgs/by-name/gn/gnustep-back/package.nix
@@ -6,7 +6,7 @@
   fontconfig,
   freetype,
   gnustep-gui,
-  libXft,
+  libxft,
   libXmu,
   pkg-config,
   wrapGNUstepAppsHook,
@@ -30,7 +30,7 @@ clangStdenv.mkDerivation (finalAttrs: {
     cairo
     fontconfig
     freetype
-    libXft
+    libxft
     libXmu
   ];
 
diff --git a/pkgs/by-name/go/gorilla-bin/package.nix b/pkgs/by-name/go/gorilla-bin/package.nix
index cc4811968729..0f1259a5a54f 100644
--- a/pkgs/by-name/go/gorilla-bin/package.nix
+++ b/pkgs/by-name/go/gorilla-bin/package.nix
@@ -4,7 +4,7 @@
   patchelf,
   lib,
   stdenv,
-  libXft,
+  libxft,
   libx11,
   freetype,
   fontconfig,
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     let
       interpreter = "$(< \"$NIX_CC/nix-support/dynamic-linker\")";
       libPath = lib.makeLibraryPath [
-        libXft
+        libxft
         libx11
         freetype
         fontconfig
diff --git a/pkgs/by-name/ha/hackedbox/package.nix b/pkgs/by-name/ha/hackedbox/package.nix
index 2a6ceeebe81a..255b9b4cc415 100644
--- a/pkgs/by-name/ha/hackedbox/package.nix
+++ b/pkgs/by-name/ha/hackedbox/package.nix
@@ -8,7 +8,7 @@
   imlib2,
   libx11,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libXpm,
   libXrandr,
@@ -41,7 +41,7 @@ stdenv.mkDerivation (finalAttrs: {
     imlib2
     libx11
     libxext
-    libXft
+    libxft
     libXinerama
     libXpm
     libXrandr
diff --git a/pkgs/by-name/he/herbe/package.nix b/pkgs/by-name/he/herbe/package.nix
index 39584a787b86..e91d377e4c8a 100644
--- a/pkgs/by-name/he/herbe/package.nix
+++ b/pkgs/by-name/he/herbe/package.nix
@@ -3,7 +3,7 @@
   lib,
   fetchFromGitHub,
   libx11,
-  libXft,
+  libxft,
   freetype,
   patches ? [ ],
   extraLibs ? [ ],
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
     freetype
   ]
   ++ extraLibs;
diff --git a/pkgs/by-name/he/herbstluftwm/package.nix b/pkgs/by-name/he/herbstluftwm/package.nix
index 831d65c55e77..71bfde328039 100644
--- a/pkgs/by-name/he/herbstluftwm/package.nix
+++ b/pkgs/by-name/he/herbstluftwm/package.nix
@@ -9,7 +9,7 @@
   libxext,
   libXinerama,
   libXrandr,
-  libXft,
+  libxft,
   libXrender,
   libxdmcp,
   libxfixes,
@@ -57,7 +57,7 @@ stdenv.mkDerivation rec {
     libxext
     libXinerama
     libXrandr
-    libXft
+    libxft
     libXrender
     libxdmcp
     libxfixes
diff --git a/pkgs/by-name/hu/hubstaff/package.nix b/pkgs/by-name/hu/hubstaff/package.nix
index 5473f3aa723f..bdeff963a563 100644
--- a/pkgs/by-name/hu/hubstaff/package.nix
+++ b/pkgs/by-name/hu/hubstaff/package.nix
@@ -12,7 +12,7 @@
   freetype,
   libXrender,
   fontconfig,
-  libXft,
+  libxft,
   libXinerama,
   libxcursor,
   cairo,
@@ -42,7 +42,7 @@ let
     freetype
     libXrender
     fontconfig
-    libXft
+    libxft
     libXinerama
     stdenv.cc.cc
     libnotify
diff --git a/pkgs/by-name/ic/icewm/package.nix b/pkgs/by-name/ic/icewm/package.nix
index ecc906d73298..8c6ec339f924 100644
--- a/pkgs/by-name/ic/icewm/package.nix
+++ b/pkgs/by-name/ic/icewm/package.nix
@@ -22,7 +22,7 @@
   libxdmcp,
   libxext,
   libxfixes,
-  libXft,
+  libxft,
   libXinerama,
   libXpm,
   libXrandr,
@@ -79,7 +79,7 @@ gccStdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     libxfixes
-    libXft
+    libxft
     libXinerama
     libXpm
     libXrandr
diff --git a/pkgs/by-name/im/imlib2/package.nix b/pkgs/by-name/im/imlib2/package.nix
index c8ae69084d26..c20a777b9a27 100644
--- a/pkgs/by-name/im/imlib2/package.nix
+++ b/pkgs/by-name/im/imlib2/package.nix
@@ -32,7 +32,7 @@
   openbox,
   fluxbox,
   enlightenment,
-  xorg,
+  libxft,
   libxext,
   testers,
 
@@ -61,7 +61,7 @@ stdenv.mkDerivation (finalAttrs: {
     libid3tag
   ]
   ++ optionals x11Support [
-    xorg.libXft
+    libxft
     libxext
   ]
   ++ optional heifSupport libheif
diff --git a/pkgs/by-name/in/infamousPlugins/package.nix b/pkgs/by-name/in/infamousPlugins/package.nix
index cec8c32215b7..ab97a656740d 100644
--- a/pkgs/by-name/in/infamousPlugins/package.nix
+++ b/pkgs/by-name/in/infamousPlugins/package.nix
@@ -8,7 +8,7 @@
   lv2,
   libpthread-stubs,
   libxdmcp,
-  libXft,
+  libxft,
   ntk,
   pcre,
   fftwFloat,
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     lv2
     libpthread-stubs
     libxdmcp
-    libXft
+    libxft
     ntk
     pcre
     fftwFloat
diff --git a/pkgs/by-name/ja/jaaa/package.nix b/pkgs/by-name/ja/jaaa/package.nix
index 329b83afbf83..81332a6fa796 100644
--- a/pkgs/by-name/ja/jaaa/package.nix
+++ b/pkgs/by-name/ja/jaaa/package.nix
@@ -6,7 +6,7 @@
   libclthreads,
   libclxclient,
   libx11,
-  libXft,
+  libxft,
   libXrender,
   fftwFloat,
   libjack2,
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     libclthreads
     libclxclient
     libx11
-    libXft
+    libxft
     libXrender
     fftwFloat
     libjack2
diff --git a/pkgs/by-name/ja/japa/package.nix b/pkgs/by-name/ja/japa/package.nix
index 23a76566eb40..bbe7e70d3940 100644
--- a/pkgs/by-name/ja/japa/package.nix
+++ b/pkgs/by-name/ja/japa/package.nix
@@ -8,7 +8,7 @@
   libclthreads,
   libclxclient,
   libx11,
-  libXft,
+  libxft,
   zita-alsa-pcmi,
 }:
 
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
     libclthreads
     libclxclient
     libx11
-    libXft
+    libxft
     zita-alsa-pcmi
   ];
 
diff --git a/pkgs/by-name/je/jed/package.nix b/pkgs/by-name/je/jed/package.nix
index 5fe4b12480aa..65570102f448 100644
--- a/pkgs/by-name/je/jed/package.nix
+++ b/pkgs/by-name/je/jed/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   gpm,
   libxext,
-  libXft,
+  libxft,
   libXt,
   ncurses5,
   slang,
@@ -24,7 +24,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     gpm
     libxext
-    libXft
+    libxft
     libXt
     ncurses5
     slang
diff --git a/pkgs/by-name/ka/katriawm/package.nix b/pkgs/by-name/ka/katriawm/package.nix
index 76d245571668..7970133f394c 100644
--- a/pkgs/by-name/ka/katriawm/package.nix
+++ b/pkgs/by-name/ka/katriawm/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchzip,
   libx11,
-  libXft,
+  libxft,
   libXrandr,
   pkg-config,
   gitUpdater,
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
     libXrandr
   ];
 
diff --git a/pkgs/by-name/li/libclxclient/package.nix b/pkgs/by-name/li/libclxclient/package.nix
index 03d4c5d4b332..5cc561712863 100644
--- a/pkgs/by-name/li/libclxclient/package.nix
+++ b/pkgs/by-name/li/libclxclient/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   libclthreads,
   libx11,
-  libXft,
+  libxft,
   xorgproto,
   pkg-config,
 }:
@@ -21,13 +21,13 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libclthreads
     libx11
-    libXft
+    libxft
     xorgproto
   ];
 
   nativeBuildInputs = [ pkg-config ];
 
-  env.NIX_CFLAGS_COMPILE = "-I${xorgproto}/include -I${libXft.dev}/include";
+  env.NIX_CFLAGS_COMPILE = "-I${xorgproto}/include -I${libxft.dev}/include";
 
   patchPhase = ''
     cd source
diff --git a/pkgs/by-name/li/libmatchbox/package.nix b/pkgs/by-name/li/libmatchbox/package.nix
index 8a06637084a9..be630fd9cdea 100644
--- a/pkgs/by-name/li/libmatchbox/package.nix
+++ b/pkgs/by-name/li/libmatchbox/package.nix
@@ -8,7 +8,7 @@
   libpng,
   libx11,
   libxext,
-  libXft,
+  libxft,
   pango,
   pkg-config,
 }:
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
     libpng
     libx11
     libxext
-    libXft
+    libxft
     pango
   ];
 
diff --git a/pkgs/by-name/lu/lukesmithxyz-st/package.nix b/pkgs/by-name/lu/lukesmithxyz-st/package.nix
index 807ab46c66b2..08d170cc084f 100644
--- a/pkgs/by-name/lu/lukesmithxyz-st/package.nix
+++ b/pkgs/by-name/lu/lukesmithxyz-st/package.nix
@@ -6,7 +6,7 @@
   harfbuzz,
   libx11,
   libxext,
-  libXft,
+  libxft,
   ncurses,
   pkg-config,
 }:
@@ -30,7 +30,7 @@ stdenv.mkDerivation {
     harfbuzz
     libx11
     libxext
-    libXft
+    libxft
     ncurses
   ];
 
diff --git a/pkgs/by-name/mc/mcaimi-st/package.nix b/pkgs/by-name/mc/mcaimi-st/package.nix
index 5408c46f5440..62b03e0d9e00 100644
--- a/pkgs/by-name/mc/mcaimi-st/package.nix
+++ b/pkgs/by-name/mc/mcaimi-st/package.nix
@@ -5,7 +5,7 @@
   fontconfig,
   libx11,
   libxext,
-  libXft,
+  libxft,
   ncurses,
   pkg-config,
   nix-update-script,
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
     fontconfig
     libx11
     libxext
-    libXft
+    libxft
     ncurses
   ];
 
diff --git a/pkgs/by-name/ml/mlterm/package.nix b/pkgs/by-name/ml/mlterm/package.nix
index 4f9798c88e62..68227a0260e1 100644
--- a/pkgs/by-name/ml/mlterm/package.nix
+++ b/pkgs/by-name/ml/mlterm/package.nix
@@ -43,7 +43,7 @@
     cairo = true;
   },
   libx11,
-  libXft,
+  libxft,
   cairo,
   # List of external tools to create, this default list includes all default
   # tools, as recorded on release 3.9.3.
@@ -126,7 +126,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
   ]
   ++ lib.optionals enableTypeEngines.xft [
-    libXft
+    libxft
   ]
   ++ lib.optionals enableTypeEngines.cairo [
     cairo
diff --git a/pkgs/by-name/mo/motif/package.nix b/pkgs/by-name/mo/motif/package.nix
index 5d60be37e950..60185fd84f98 100644
--- a/pkgs/by-name/mo/motif/package.nix
+++ b/pkgs/by-name/mo/motif/package.nix
@@ -8,7 +8,7 @@
   libtool,
   xbitmaps,
   libxext,
-  libXft,
+  libxft,
   libXrender,
   libXmu,
   libXt,
@@ -37,7 +37,7 @@ stdenv.mkDerivation rec {
     libtool
     xbitmaps
     libxext
-    libXft
+    libxft
     libXrender
     libXmu
     libXt
diff --git a/pkgs/by-name/no/notion/package.nix b/pkgs/by-name/no/notion/package.nix
index f9cef520a3a4..12ef4497366b 100644
--- a/pkgs/by-name/no/notion/package.nix
+++ b/pkgs/by-name/no/notion/package.nix
@@ -8,7 +8,7 @@
   libsm,
   libx11,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libXrandr,
   lua,
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsm
     libx11
     libxext
-    libXft
+    libxft
     libXinerama
     libXrandr
     lua
diff --git a/pkgs/by-name/ns/nsxiv/package.nix b/pkgs/by-name/ns/nsxiv/package.nix
index 739b1cdb59d4..ab2697144e56 100644
--- a/pkgs/by-name/ns/nsxiv/package.nix
+++ b/pkgs/by-name/ns/nsxiv/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitea,
   giflib,
   imlib2,
-  libXft,
+  libxft,
   libexif,
   libwebp,
   libinotify-kqueue,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     giflib
     imlib2
-    libXft
+    libxft
     libexif
     libwebp
   ]
diff --git a/pkgs/by-name/nt/ntk/package.nix b/pkgs/by-name/nt/ntk/package.nix
index da570f2672ad..af18f92d97c5 100644
--- a/pkgs/by-name/nt/ntk/package.nix
+++ b/pkgs/by-name/nt/ntk/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   cairo,
   libjpeg,
-  libXft,
+  libxft,
   pkg-config,
   python3,
   wafHook,
@@ -27,7 +27,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     cairo
     libjpeg
-    libXft
+    libxft
     python3
   ];
 
diff --git a/pkgs/by-name/ox/oxwm/package.nix b/pkgs/by-name/ox/oxwm/package.nix
index 01f1ab26dedf..fb5658815275 100644
--- a/pkgs/by-name/ox/oxwm/package.nix
+++ b/pkgs/by-name/ox/oxwm/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   libx11,
-  libXft,
+  libxft,
   libXrender,
   freetype,
   fontconfig,
@@ -27,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
     libXrender
     freetype
     fontconfig
diff --git a/pkgs/by-name/pa/pango/package.nix b/pkgs/by-name/pa/pango/package.nix
index 15951f311426..0f6edca0299a 100644
--- a/pkgs/by-name/pa/pango/package.nix
+++ b/pkgs/by-name/pa/pango/package.nix
@@ -18,7 +18,7 @@
   python3,
   docutils,
   x11Support ? !stdenv.hostPlatform.isDarwin,
-  libXft,
+  libxft,
   withIntrospection ?
     lib.meta.availableOn stdenv.hostPlatform gobject-introspection
     && stdenv.hostPlatform.emulatorAvailable buildPackages,
@@ -72,7 +72,7 @@ stdenv.mkDerivation (finalAttrs: {
     harfbuzz
   ]
   ++ lib.optionals x11Support [
-    libXft
+    libxft
   ];
 
   mesonFlags = [
diff --git a/pkgs/by-name/pc/pcmanx-gtk2/package.nix b/pkgs/by-name/pc/pcmanx-gtk2/package.nix
index 9e21a31ae0c6..2b35f0bfe410 100644
--- a/pkgs/by-name/pc/pcmanx-gtk2/package.nix
+++ b/pkgs/by-name/pc/pcmanx-gtk2/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchFromGitHub,
   gtk2,
-  libXft,
+  libxft,
   intltool,
   automake,
   autoconf,
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   ];
   buildInputs = [
     gtk2
-    libXft
+    libxft
     libtool
   ];
 
diff --git a/pkgs/by-name/pe/pekwm/package.nix b/pkgs/by-name/pe/pekwm/package.nix
index be010a30fd8f..8e04b4dc2e53 100644
--- a/pkgs/by-name/pe/pekwm/package.nix
+++ b/pkgs/by-name/pe/pekwm/package.nix
@@ -6,7 +6,7 @@
   cmake,
   grep,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libXpm,
   libXrandr,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libxext
-    libXft
+    libxft
     libXinerama
     libXpm
     libXrandr
diff --git a/pkgs/by-name/pi/pinentry-dmenu/package.nix b/pkgs/by-name/pi/pinentry-dmenu/package.nix
index e66845bc3d52..aa01657a173b 100644
--- a/pkgs/by-name/pi/pinentry-dmenu/package.nix
+++ b/pkgs/by-name/pi/pinentry-dmenu/package.nix
@@ -6,7 +6,7 @@
   gpgme,
   libx11,
   libXinerama,
-  libXft,
+  libxft,
   pkg-config,
   zlib,
   writeText,
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     libgpg-error
     libx11
     libXinerama
-    libXft
+    libxft
   ];
 
   preConfigure = ''
diff --git a/pkgs/by-name/pm/pmenu/package.nix b/pkgs/by-name/pm/pmenu/package.nix
index bdca5f155b53..9f25fd625d43 100644
--- a/pkgs/by-name/pm/pmenu/package.nix
+++ b/pkgs/by-name/pm/pmenu/package.nix
@@ -7,7 +7,7 @@
   imlib2,
   libx11,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libXrender,
   conf ? null,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     imlib2
     libx11
     libxext
-    libXft
+    libxft
     libXinerama
     libXrender
   ];
diff --git a/pkgs/by-name/ra/ragnarwm/package.nix b/pkgs/by-name/ra/ragnarwm/package.nix
index d37329d78f70..dee88d1aa92d 100644
--- a/pkgs/by-name/ra/ragnarwm/package.nix
+++ b/pkgs/by-name/ra/ragnarwm/package.nix
@@ -5,7 +5,7 @@
   writeText,
   fontconfig,
   libx11,
-  libXft,
+  libxft,
   libxcursor,
   libxcomposite,
   conf ? null,
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     fontconfig
     libx11
-    libXft
+    libxft
     libxcursor
     libxcomposite
   ];
diff --git a/pkgs/by-name/ra/ratpoison/package.nix b/pkgs/by-name/ra/ratpoison/package.nix
index 763842c3a349..ff4e5572b2a4 100644
--- a/pkgs/by-name/ra/ratpoison/package.nix
+++ b/pkgs/by-name/ra/ratpoison/package.nix
@@ -6,7 +6,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXft,
+  libxft,
   libXi,
   libXpm,
   libXrandr,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     freetype
     libx11
-    libXft
+    libxft
     libXi
     libXpm
     libXrandr
diff --git a/pkgs/by-name/rk/rkrlv2/package.nix b/pkgs/by-name/rk/rkrlv2/package.nix
index 8035b400dbfd..cad65f33b906 100644
--- a/pkgs/by-name/rk/rkrlv2/package.nix
+++ b/pkgs/by-name/rk/rkrlv2/package.nix
@@ -7,7 +7,7 @@
   fftw,
   cmake,
   libXpm,
-  libXft,
+  libxft,
   libjack2,
   libsamplerate,
   libsndfile,
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    libXft
+    libxft
     libXpm
     lv2
     fftw
diff --git a/pkgs/by-name/rl/rlaunch/package.nix b/pkgs/by-name/rl/rlaunch/package.nix
index e0ba0899e38e..e31d2ad391f9 100644
--- a/pkgs/by-name/rl/rlaunch/package.nix
+++ b/pkgs/by-name/rl/rlaunch/package.nix
@@ -3,6 +3,7 @@
   fetchFromGitHub,
   rustPlatform,
   xorg,
+  libxft,
   libx11,
 }:
 
@@ -24,7 +25,7 @@ rustPlatform.buildRustPackage rec {
     patchelf --set-rpath ${
       lib.makeLibraryPath [
         libx11
-        xorg.libXft
+        libxft
         xorg.libXinerama
       ]
     } $out/bin/rlaunch
diff --git a/pkgs/by-name/ro/root/package.nix b/pkgs/by-name/ro/root/package.nix
index d1d5c02f813b..b3d8530658cb 100644
--- a/pkgs/by-name/ro/root/package.nix
+++ b/pkgs/by-name/ro/root/package.nix
@@ -26,6 +26,7 @@
   lsof,
   lz4,
   xorg,
+  libxft,
   libxext,
   libx11,
   xz,
@@ -120,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGL
     libx11
     xorg.libXpm
-    xorg.libXft
+    libxft
     libxext
   ];
 
diff --git a/pkgs/by-name/sa/saleae-logic/package.nix b/pkgs/by-name/sa/saleae-logic/package.nix
index be1f7932e266..b4efe500a083 100644
--- a/pkgs/by-name/sa/saleae-logic/package.nix
+++ b/pkgs/by-name/sa/saleae-logic/package.nix
@@ -16,7 +16,7 @@
   libice,
   gtk2,
   libxext,
-  libXft,
+  libxft,
   fontconfig,
   libXrender,
   libxfixes,
@@ -44,7 +44,7 @@ let
     libice
     gtk2
     libxext
-    libXft
+    libxft
     fontconfig
     libXrender
     libxfixes
diff --git a/pkgs/by-name/sc/scilab-bin/package.nix b/pkgs/by-name/sc/scilab-bin/package.nix
index e6d4a0d434c6..3af34bcfcc63 100644
--- a/pkgs/by-name/sc/scilab-bin/package.nix
+++ b/pkgs/by-name/sc/scilab-bin/package.nix
@@ -8,6 +8,7 @@
   alsa-lib,
   ncurses5,
   xorg,
+  libxft,
   libxext,
   libxcursor,
   libx11,
@@ -94,7 +95,7 @@ let
       libx11
       libxcursor
       libxext
-      xorg.libXft
+      libxft
       xorg.libXi
       xorg.libXrandr
       xorg.libXrender
diff --git a/pkgs/by-name/se/sent/package.nix b/pkgs/by-name/se/sent/package.nix
index 2232028ec356..7af46bc260ad 100644
--- a/pkgs/by-name/se/sent/package.nix
+++ b/pkgs/by-name/se/sent/package.nix
@@ -4,7 +4,7 @@
   fetchurl,
   farbfeld,
   libx11,
-  libXft,
+  libxft,
   makeWrapper,
   patches ? [ ],
 }:
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
   ];
   nativeBuildInputs = [ makeWrapper ];
 
diff --git a/pkgs/by-name/sh/shod/package.nix b/pkgs/by-name/sh/shod/package.nix
index 190469b93d56..725ab8875ac4 100644
--- a/pkgs/by-name/sh/shod/package.nix
+++ b/pkgs/by-name/sh/shod/package.nix
@@ -5,7 +5,7 @@
   writeText,
   fontconfig,
   libx11,
-  libXft,
+  libxft,
   libXpm,
   libXrandr,
   libXrender,
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     fontconfig
     libx11
-    libXft
+    libxft
     libXpm
     libXrandr
     libXrender
diff --git a/pkgs/by-name/sk/skippy-xd/package.nix b/pkgs/by-name/sk/skippy-xd/package.nix
index 558c22de8308..8c0c14ed05cc 100644
--- a/pkgs/by-name/sk/skippy-xd/package.nix
+++ b/pkgs/by-name/sk/skippy-xd/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   xorgproto,
   libx11,
-  libXft,
+  libxft,
   libxcomposite,
   libxdamage,
   libxext,
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     xorgproto
     libx11
-    libXft
+    libxft
     libxcomposite
     libxdamage
     libxext
diff --git a/pkgs/by-name/sn/snd/package.nix b/pkgs/by-name/sn/snd/package.nix
index 5fcc5633b863..34329dded525 100644
--- a/pkgs/by-name/sn/snd/package.nix
+++ b/pkgs/by-name/sn/snd/package.nix
@@ -8,6 +8,7 @@
   gsl,
   motif,
   xorg,
+  libxft,
   libxext,
 }:
 
@@ -34,7 +35,7 @@ stdenv.mkDerivation rec {
   ]
   ++ [
     libxext
-    xorg.libXft
+    libxft
     xorg.libXpm
     xorg.libXt
   ];
diff --git a/pkgs/by-name/sp/spectrwm/package.nix b/pkgs/by-name/sp/spectrwm/package.nix
index 6ecb2f2034e7..e3731282fe4f 100644
--- a/pkgs/by-name/sp/spectrwm/package.nix
+++ b/pkgs/by-name/sp/spectrwm/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   libXrandr,
   libxcursor,
-  libXft,
+  libxft,
   libXt,
   xcbutil,
   xcbutilkeysyms,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     libXrandr
     libxcursor
-    libXft
+    libxft
     libXt
     xcbutil
     xcbutilkeysyms
diff --git a/pkgs/by-name/st/st-snazzy/package.nix b/pkgs/by-name/st/st-snazzy/package.nix
index 2e6844b1fef8..23564c3eb836 100644
--- a/pkgs/by-name/st/st-snazzy/package.nix
+++ b/pkgs/by-name/st/st-snazzy/package.nix
@@ -5,7 +5,7 @@
   fontconfig,
   harfbuzz,
   libx11,
-  libXft,
+  libxft,
   ncurses,
   gd,
   glib,
@@ -28,7 +28,7 @@ stdenv.mkDerivation {
     fontconfig
     harfbuzz
     libx11
-    libXft
+    libxft
     ncurses
     gd
     glib
diff --git a/pkgs/by-name/st/st/package.nix b/pkgs/by-name/st/st/package.nix
index f8b269694bfb..60f17a610e82 100644
--- a/pkgs/by-name/st/st/package.nix
+++ b/pkgs/by-name/st/st/package.nix
@@ -6,7 +6,7 @@
   fontconfig,
   freetype,
   libx11,
-  libXft,
+  libxft,
   ncurses,
   writeText,
   config,
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   buildInputs = [
     libx11
-    libXft
+    libxft
   ]
   ++ extraLibs;
 
diff --git a/pkgs/by-name/st/stw/package.nix b/pkgs/by-name/st/stw/package.nix
index 17f0e365e2a2..ea57845430c2 100644
--- a/pkgs/by-name/st/stw/package.nix
+++ b/pkgs/by-name/st/stw/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   libx11,
   fontconfig,
-  libXft,
+  libxft,
   libXrender,
 }:
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libx11
     fontconfig
-    libXft
+    libxft
     libXrender
   ];
 
diff --git a/pkgs/by-name/su/sumo/package.nix b/pkgs/by-name/su/sumo/package.nix
index 63a93fa378b9..c127a678d9cb 100644
--- a/pkgs/by-name/su/sumo/package.nix
+++ b/pkgs/by-name/su/sumo/package.nix
@@ -27,6 +27,7 @@
   swig,
   xercesc,
   xorg,
+  libxft,
   libxfixes,
   libxext,
   libxcursor,
@@ -77,7 +78,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxext
     libxfixes
-    xorg.libXft
+    libxft
     xorg.libXrandr
     xorg.libXrender
   ];
diff --git a/pkgs/by-name/sv/svkbd/package.nix b/pkgs/by-name/sv/svkbd/package.nix
index 979fc6ad02e6..0a1a8ab573aa 100644
--- a/pkgs/by-name/sv/svkbd/package.nix
+++ b/pkgs/by-name/sv/svkbd/package.nix
@@ -5,7 +5,7 @@
   writeText,
   pkg-config,
   libx11,
-  libXft,
+  libxft,
   libXi,
   libXinerama,
   libXtst,
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
     libXi
     libXinerama
     libXtst
diff --git a/pkgs/by-name/sw/swi-prolog/package.nix b/pkgs/by-name/sw/swi-prolog/package.nix
index 6fab0f3b46af..72e02825e7c4 100644
--- a/pkgs/by-name/sw/swi-prolog/package.nix
+++ b/pkgs/by-name/sw/swi-prolog/package.nix
@@ -36,7 +36,7 @@
   withGui ? false,
   libXpm,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libjpeg,
   libXt,
@@ -105,7 +105,7 @@ let
       libXt
       libxext
       libXpm
-      libXft
+      libxft
       libXinerama
       libjpeg
       libsm
diff --git a/pkgs/by-name/te/ted/package.nix b/pkgs/by-name/te/ted/package.nix
index 17bf546b0fb9..789d73e9b074 100644
--- a/pkgs/by-name/te/ted/package.nix
+++ b/pkgs/by-name/te/ted/package.nix
@@ -16,7 +16,7 @@
   libpaper,
   makeWrapper,
   ghostscript,
-  libXft,
+  libxft,
 }:
 
 stdenv.mkDerivation rec {
@@ -99,7 +99,7 @@ stdenv.mkDerivation rec {
     libpng
     gtk2-x11
     libpaper
-    libXft
+    libxft
   ];
 
   meta = {
diff --git a/pkgs/by-name/te/tetraproc/package.nix b/pkgs/by-name/te/tetraproc/package.nix
index 6e640280dc2e..3317e0f4f921 100644
--- a/pkgs/by-name/te/tetraproc/package.nix
+++ b/pkgs/by-name/te/tetraproc/package.nix
@@ -14,6 +14,7 @@
   libsndfile,
   libxcb,
   xorg,
+  libxft,
   libxdmcp,
   libxau,
   libx11,
@@ -43,7 +44,7 @@ stdenv.mkDerivation rec {
     libx11
     libxau
     libxdmcp
-    xorg.libXft
+    libxft
     xorg.libXrender
   ];
 
diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index b4e498e7933f..1f1a2f55fa2d 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  libxft,
   libxfont_2,
   libxext,
   libxdamage,
@@ -157,7 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
       libice
       xorg.libXi
       libsm
-      xorg.libXft
+      libxft
       libxkbfile
       libxfont_2
       libpciaccess
diff --git a/pkgs/by-name/un/unicon-lang/package.nix b/pkgs/by-name/un/unicon-lang/package.nix
index feccd5511714..2981fe9324c0 100644
--- a/pkgs/by-name/un/unicon-lang/package.nix
+++ b/pkgs/by-name/un/unicon-lang/package.nix
@@ -6,7 +6,7 @@
   fetchFromGitHub,
   coreutils,
   libpng,
-  xorg,
+  libxft,
   freetype,
   zlib,
   libjpeg,
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libjpeg
     libpng
-    xorg.libXft
+    libxft
     freetype
     # ssl
     openssl
diff --git a/pkgs/by-name/ut/utox/package.nix b/pkgs/by-name/ut/utox/package.nix
index 03b6946eee0c..e4398b9afdaf 100644
--- a/pkgs/by-name/ut/utox/package.nix
+++ b/pkgs/by-name/ut/utox/package.nix
@@ -16,7 +16,7 @@
   libXrender,
   fontconfig,
   libxext,
-  libXft,
+  libxft,
   libsodium,
   libopus,
 }:
@@ -45,7 +45,7 @@ stdenv.mkDerivation rec {
     libXrender
     fontconfig
     libxext
-    libXft
+    libxft
     filter-audio
     libsodium
     libopus
diff --git a/pkgs/by-name/vi/vivaldi/package.nix b/pkgs/by-name/vi/vivaldi/package.nix
index fb59af0eb1e4..aa9616c8cbe7 100644
--- a/pkgs/by-name/vi/vivaldi/package.nix
+++ b/pkgs/by-name/vi/vivaldi/package.nix
@@ -29,7 +29,7 @@
   libGL,
   freetype,
   fontconfig,
-  libXft,
+  libxft,
   libXrender,
   libxcb,
   expat,
@@ -113,7 +113,7 @@ stdenv.mkDerivation rec {
     libxkbcommon
     libxshmfence
     libXi
-    libXft
+    libxft
     libxcursor
     libxfixes
     libXScrnSaver
diff --git a/pkgs/by-name/vm/vmware-workstation/package.nix b/pkgs/by-name/vm/vmware-workstation/package.nix
index efa75c67f000..75a653bcf1a3 100644
--- a/pkgs/by-name/vm/vmware-workstation/package.nix
+++ b/pkgs/by-name/vm/vmware-workstation/package.nix
@@ -20,6 +20,7 @@
   libGL,
   numactl,
   xorg,
+  libxft,
   libxfixes,
   libxext,
   libxdmcp,
@@ -122,7 +123,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxdmcp
     libxext
     libxfixes
-    xorg.libXft
+    libxft
     xorg.libXinerama
     xorg.libXi
     xorg.libXrandr
diff --git a/pkgs/by-name/wa/warpd/package.nix b/pkgs/by-name/wa/warpd/package.nix
index f79d073ff0f9..e1a4d1022837 100644
--- a/pkgs/by-name/wa/warpd/package.nix
+++ b/pkgs/by-name/wa/warpd/package.nix
@@ -10,7 +10,7 @@
   withX ? true,
   libXi,
   libXinerama,
-  libXft,
+  libxft,
   libxfixes,
   libXtst,
   libx11,
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     ++ lib.optionals withX [
       libXi
       libXinerama
-      libXft
+      libxft
       libxfixes
       libXtst
       libx11
diff --git a/pkgs/by-name/we/wechat-uos/package.nix b/pkgs/by-name/we/wechat-uos/package.nix
index 66e9878eeac4..bc3e0d9a89fa 100644
--- a/pkgs/by-name/we/wechat-uos/package.nix
+++ b/pkgs/by-name/we/wechat-uos/package.nix
@@ -7,6 +7,7 @@
   nss,
   nspr,
   xorg,
+  libxft,
   libxfixes,
   libxext,
   libxdamage,
@@ -91,7 +92,7 @@ let
     libxkbcommon
     libxshmfence
     xorg.libXi
-    xorg.libXft
+    libxft
     libxcursor
     libxfixes
     xorg.libXScrnSaver
diff --git a/pkgs/by-name/we/weylus/package.nix b/pkgs/by-name/we/weylus/package.nix
index 6014492babe5..4727d8cfde54 100644
--- a/pkgs/by-name/we/weylus/package.nix
+++ b/pkgs/by-name/we/weylus/package.nix
@@ -10,6 +10,7 @@
   libva,
   gst_all_1,
   xorg,
+  libxft,
   libxfixes,
   libxext,
   libxcursor,
@@ -47,7 +48,7 @@ rustPlatform.buildRustPackage {
     libva
     gst_all_1.gst-plugins-base
     libxext
-    xorg.libXft
+    libxft
     xorg.libXinerama
     libxcursor
     xorg.libXrender
diff --git a/pkgs/by-name/wi/windowlab/package.nix b/pkgs/by-name/wi/windowlab/package.nix
index 583f151cad53..8349fbc67139 100644
--- a/pkgs/by-name/wi/windowlab/package.nix
+++ b/pkgs/by-name/wi/windowlab/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   libx11,
   libxext,
-  libXft,
+  libxft,
 }:
 
 let
@@ -24,7 +24,7 @@ stdenv.mkDerivation {
   buildInputs = [
     libx11
     libxext
-    libXft
+    libxft
   ];
 
   postPatch = ''
diff --git a/pkgs/by-name/wi/windowmaker/package.nix b/pkgs/by-name/wi/windowmaker/package.nix
index cf380ee13811..7fbd448a6433 100644
--- a/pkgs/by-name/wi/windowmaker/package.nix
+++ b/pkgs/by-name/wi/windowmaker/package.nix
@@ -8,7 +8,7 @@
   imagemagick,
   libx11,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libXmu,
   libXpm,
@@ -43,7 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
     imagemagick
     libx11
     libxext
-    libXft
+    libxft
     libXinerama
     libXmu
     libXpm
diff --git a/pkgs/by-name/wm/wmfs/package.nix b/pkgs/by-name/wm/wmfs/package.nix
index 7ebb6002380e..47af40e07f77 100644
--- a/pkgs/by-name/wm/wmfs/package.nix
+++ b/pkgs/by-name/wm/wmfs/package.nix
@@ -7,7 +7,7 @@
   libXinerama,
   libXrandr,
   libXpm,
-  libXft,
+  libxft,
   imlib2,
 }:
 stdenv.mkDerivation {
@@ -39,7 +39,7 @@ stdenv.mkDerivation {
     libXinerama
     libXrandr
     libXpm
-    libXft
+    libxft
   ];
 
   preConfigure = "substituteInPlace configure --replace '-lxft' '-lXft'";
diff --git a/pkgs/by-name/wm/wmii/package.nix b/pkgs/by-name/wm/wmii/package.nix
index f72b5b0437e5..0c4d8a990c2a 100644
--- a/pkgs/by-name/wm/wmii/package.nix
+++ b/pkgs/by-name/wm/wmii/package.nix
@@ -5,7 +5,7 @@
   dash,
   libx11,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libXrandr,
   libXrender,
@@ -59,7 +59,7 @@ stdenv.mkDerivation {
     dash
     libx11
     libxext
-    libXft
+    libxft
     libXinerama
     libXrandr
     libXrender
diff --git a/pkgs/by-name/wo/wordgrinder/package.nix b/pkgs/by-name/wo/wordgrinder/package.nix
index 7a9612d45865..24c03b86888b 100644
--- a/pkgs/by-name/wo/wordgrinder/package.nix
+++ b/pkgs/by-name/wo/wordgrinder/package.nix
@@ -5,7 +5,7 @@
   pkg-config,
   makeWrapper,
   lua52Packages,
-  libXft,
+  libxft,
   ncurses,
   ninja,
   readline,
@@ -51,11 +51,11 @@ stdenv.mkDerivation rec {
     zlib
   ]
   ++ lib.optionals stdenv.hostPlatform.isLinux [
-    libXft
+    libxft
   ];
 
   # To be able to find <Xft.h>
-  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux "-I${libXft.dev}/include/X11";
+  env.NIX_CFLAGS_COMPILE = lib.optionalString stdenv.hostPlatform.isLinux "-I${libxft.dev}/include/X11";
 
   # Binaries look for LuaFileSystem library (lfs.so) at runtime
   postInstall = ''
diff --git a/pkgs/by-name/xa/xawtv/package.nix b/pkgs/by-name/xa/xawtv/package.nix
index 34b8caa660b6..1fee8ddd71d9 100644
--- a/pkgs/by-name/xa/xawtv/package.nix
+++ b/pkgs/by-name/xa/xawtv/package.nix
@@ -8,7 +8,7 @@
   libXt,
   alsa-lib,
   aalib,
-  libXft,
+  libxft,
   xorgproto,
   libv4l,
   libfs,
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     libjpeg
     libx11
     libXt
-    libXft
+    libxft
     xorgproto
     libfs
     perl
diff --git a/pkgs/by-name/xf/xfe/package.nix b/pkgs/by-name/xf/xfe/package.nix
index 8143f0772a53..f3024d5b6a10 100644
--- a/pkgs/by-name/xf/xfe/package.nix
+++ b/pkgs/by-name/xf/xfe/package.nix
@@ -12,7 +12,7 @@
   intltool,
   file,
   libpng,
-  xorg,
+  libxft,
   libx11,
 }:
 
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
     fontconfig
     freetype
     libx11
-    xorg.libXft
+    libxft
   ];
 
   preConfigure = ''
diff --git a/pkgs/by-name/xf/xfig/package.nix b/pkgs/by-name/xf/xfig/package.nix
index 6838533ee7bd..7e929641c408 100644
--- a/pkgs/by-name/xf/xfig/package.nix
+++ b/pkgs/by-name/xf/xfig/package.nix
@@ -11,7 +11,7 @@
   libXp,
   Xaw3d,
   libxaw,
-  libXft,
+  libxft,
   fig2dev,
 }:
 
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     libXp
     Xaw3d
     libxaw
-    libXft
+    libxft
   ];
 
   # Upstream-accepted patches for C23 compatibility from Gentoo and Debian
diff --git a/pkgs/by-name/xf/xfractint/package.nix b/pkgs/by-name/xf/xfractint/package.nix
index 68c6425e0458..0fc031909258 100644
--- a/pkgs/by-name/xf/xfractint/package.nix
+++ b/pkgs/by-name/xf/xfractint/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchurl,
   libx11,
-  libXft,
+  libxft,
 }:
 stdenv.mkDerivation rec {
   pname = "xfractint";
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     libx11
-    libXft
+    libxft
   ];
 
   configurePhase = ''
diff --git a/pkgs/by-name/xi/xine-ui/package.nix b/pkgs/by-name/xi/xine-ui/package.nix
index bfe5c9b32d84..336f4be191c3 100644
--- a/pkgs/by-name/xi/xine-ui/package.nix
+++ b/pkgs/by-name/xi/xine-ui/package.nix
@@ -4,7 +4,7 @@
   curl,
   fetchhg,
   libxext,
-  libXft,
+  libxft,
   libXi,
   libXinerama,
   libXtst,
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     curl
     libxext
-    libXft
+    libxft
     libXi
     libXinerama
     libXtst
diff --git a/pkgs/by-name/xk/xkbd/package.nix b/pkgs/by-name/xk/xkbd/package.nix
index 6d74a7c8ae49..1a40a98111b8 100644
--- a/pkgs/by-name/xk/xkbd/package.nix
+++ b/pkgs/by-name/xk/xkbd/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   freetype,
   libXrender,
-  libXft,
+  libxft,
   xorgproto,
   xinput,
   libXi,
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     freetype
     libXrender
-    libXft
+    libxft
     libxext
     libXtst
     libXpm
diff --git a/pkgs/by-name/xm/xmenu/package.nix b/pkgs/by-name/xm/xmenu/package.nix
index 8c4ce284b8e4..44dabec34149 100644
--- a/pkgs/by-name/xm/xmenu/package.nix
+++ b/pkgs/by-name/xm/xmenu/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   imlib2,
   libx11,
-  libXft,
+  libxft,
   libXinerama,
 }:
 
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     imlib2
     libx11
-    libXft
+    libxft
     libXinerama
   ];
 
diff --git a/pkgs/by-name/xn/xnotify/package.nix b/pkgs/by-name/xn/xnotify/package.nix
index 6faf3c19f616..4bbb31d8d891 100644
--- a/pkgs/by-name/xn/xnotify/package.nix
+++ b/pkgs/by-name/xn/xnotify/package.nix
@@ -6,7 +6,7 @@
   fontconfig,
   imlib2,
   libx11,
-  libXft,
+  libxft,
   libXinerama,
   conf ? null,
 }:
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     fontconfig
     imlib2
     libx11
-    libXft
+    libxft
     libXinerama
   ];
 
diff --git a/pkgs/by-name/xo/xosd-xft/package.nix b/pkgs/by-name/xo/xosd-xft/package.nix
index 489c53e43e88..f42cb405acc3 100644
--- a/pkgs/by-name/xo/xosd-xft/package.nix
+++ b/pkgs/by-name/xo/xosd-xft/package.nix
@@ -6,6 +6,7 @@
   nix-update-script,
   pkg-config,
   xorg,
+  libxft,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -23,7 +24,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
   buildInputs = [
-    xorg.libXft
+    libxft
     xorg.libXrandr
     xorg.libXinerama
   ];
diff --git a/pkgs/by-name/xp/xprompt/package.nix b/pkgs/by-name/xp/xprompt/package.nix
index 1b37ff6ce22c..ee057b98789a 100644
--- a/pkgs/by-name/xp/xprompt/package.nix
+++ b/pkgs/by-name/xp/xprompt/package.nix
@@ -5,7 +5,7 @@
   writeText,
   fontconfig,
   libx11,
-  libXft,
+  libxft,
   libXinerama,
   conf ? null,
   nix-update-script,
@@ -25,7 +25,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     fontconfig
     libx11
-    libXft
+    libxft
     libXinerama
   ];
 
diff --git a/pkgs/by-name/xs/xscreensaver/package.nix b/pkgs/by-name/xs/xscreensaver/package.nix
index e6fe6093d80b..87547c2d327c 100644
--- a/pkgs/by-name/xs/xscreensaver/package.nix
+++ b/pkgs/by-name/xs/xscreensaver/package.nix
@@ -13,7 +13,7 @@
   libGLU,
   libx11,
   libxext,
-  libXft,
+  libxft,
   libXi,
   libXinerama,
   libXrandr,
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libx11
     libxext
-    libXft
+    libxft
     libXi
     libXinerama
     libXrandr
diff --git a/pkgs/by-name/xs/xsecurelock/package.nix b/pkgs/by-name/xs/xsecurelock/package.nix
index 73eb5cd9ad60..ac7af7b5222b 100644
--- a/pkgs/by-name/xs/xsecurelock/package.nix
+++ b/pkgs/by-name/xs/xsecurelock/package.nix
@@ -6,7 +6,7 @@
   pkg-config,
   libx11,
   libxcomposite,
-  libXft,
+  libxft,
   libXmu,
   libXrandr,
   libxext,
@@ -39,7 +39,7 @@ stdenv.mkDerivation rec {
   buildInputs = [
     libx11
     libxcomposite
-    libXft
+    libxft
     libXmu
     libXrandr
     libxext
diff --git a/pkgs/by-name/xs/xst/package.nix b/pkgs/by-name/xs/xst/package.nix
index 9cb28f1ea169..e63aefa4391f 100644
--- a/pkgs/by-name/xs/xst/package.nix
+++ b/pkgs/by-name/xs/xst/package.nix
@@ -5,7 +5,7 @@
   fontconfig,
   libx11,
   libxext,
-  libXft,
+  libxft,
   ncurses,
   pkg-config,
   nix-update-script,
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     fontconfig
     libx11
     libxext
-    libXft
+    libxft
     ncurses
   ];
 
diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index 78d1245ab066..ade40660d32d 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchurl,
   xorg,
+  libxft,
   libxext,
   libxaw,
   libx11,
@@ -53,7 +54,7 @@ stdenv.mkDerivation rec {
     libice
     ncurses
     freetype
-    xorg.libXft
+    libxft
     luit
   ];
 
diff --git a/pkgs/by-name/zi/zita-at1/package.nix b/pkgs/by-name/zi/zita-at1/package.nix
index 916e61ea2e42..aa314f7d07eb 100644
--- a/pkgs/by-name/zi/zita-at1/package.nix
+++ b/pkgs/by-name/zi/zita-at1/package.nix
@@ -5,7 +5,7 @@
   cairo,
   fftwSinglePrec,
   libx11,
-  libXft,
+  libxft,
   libclthreads,
   libclxclient,
   libjack2,
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
     cairo
     fftwSinglePrec
     libx11
-    libXft
+    libxft
     libclthreads
     libclxclient
     libjack2
diff --git a/pkgs/development/embedded/arduino/arduino-core/default.nix b/pkgs/development/embedded/arduino/arduino-core/default.nix
index caaba7d577a5..4528b6b0f0e8 100644
--- a/pkgs/development/embedded/arduino/arduino-core/default.nix
+++ b/pkgs/development/embedded/arduino/arduino-core/default.nix
@@ -20,6 +20,7 @@
   upx,
   fontconfig,
   xorg,
+  libxft,
   libxext,
   libx11,
   libsm,
@@ -80,7 +81,7 @@ let
     libsm
     libx11
     libxext
-    xorg.libXft
+    libxft
     xorg.libXinerama
     xorg.libXxf86vm
     zlib
diff --git a/pkgs/development/libraries/fltk/1.4.nix b/pkgs/development/libraries/fltk/1.4.nix
index b6447987e793..3d4bddb9d512 100644
--- a/pkgs/development/libraries/fltk/1.4.nix
+++ b/pkgs/development/libraries/fltk/1.4.nix
@@ -14,7 +14,7 @@
   libXinerama,
   libxfixes,
   libxcursor,
-  libXft,
+  libxft,
   libXrender,
 
   withGL ? true,
@@ -112,7 +112,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXinerama
     libxfixes
     libxcursor
-    libXft
+    libxft
     libXrender
   ]
   ++ lib.optionals withWayland [
diff --git a/pkgs/development/libraries/fltk/default.nix b/pkgs/development/libraries/fltk/default.nix
index 2ee1a42b4daa..05243024ab10 100644
--- a/pkgs/development/libraries/fltk/default.nix
+++ b/pkgs/development/libraries/fltk/default.nix
@@ -14,7 +14,7 @@
   libXinerama,
   libxfixes,
   libxcursor,
-  libXft,
+  libxft,
   libXrender,
 
   withGL ? true,
@@ -96,7 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
     libXinerama
     libxfixes
     libxcursor
-    libXft
+    libxft
     libXrender
   ]
   ++ lib.optionals withCairo [
diff --git a/pkgs/development/libraries/fox/default.nix b/pkgs/development/libraries/fox/default.nix
index e06fa7e8a437..345e9df172a5 100644
--- a/pkgs/development/libraries/fox/default.nix
+++ b/pkgs/development/libraries/fox/default.nix
@@ -11,7 +11,7 @@
   libxcursor,
   libxext,
   libXrandr,
-  libXft,
+  libxft,
   cups,
 }:
 
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libxext
     libXrandr
-    libXft
+    libxft
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     cups
diff --git a/pkgs/development/libraries/fox/fox-1.6.nix b/pkgs/development/libraries/fox/fox-1.6.nix
index 846191829d22..d278b51c3787 100644
--- a/pkgs/development/libraries/fox/fox-1.6.nix
+++ b/pkgs/development/libraries/fox/fox-1.6.nix
@@ -12,7 +12,7 @@
   libGLU,
   libGL,
   libxext,
-  libXft,
+  libxft,
   libxfixes,
   mesa,
   xinput,
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     libxcursor
     libXrandr
     libxext
-    libXft
+    libxft
     libGLU
     libGL
     libxfixes
diff --git a/pkgs/development/libraries/libopenshot-audio/default.nix b/pkgs/development/libraries/libopenshot-audio/default.nix
index 7468fd2bc31e..8e85a68c963c 100644
--- a/pkgs/development/libraries/libopenshot-audio/default.nix
+++ b/pkgs/development/libraries/libopenshot-audio/default.nix
@@ -8,7 +8,7 @@
   libx11,
   libxcursor,
   libxext,
-  libXft,
+  libxft,
   libXinerama,
   libXrandr,
   pkg-config,
@@ -46,7 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
           libx11
           libxcursor
           libxext
-          libXft
+          libxft
           libXinerama
           libXrandr
         ]
diff --git a/pkgs/development/libraries/tk/generic.nix b/pkgs/development/libraries/tk/generic.nix
index 77b459ac56a9..65270be3e345 100644
--- a/pkgs/development/libraries/tk/generic.nix
+++ b/pkgs/development/libraries/tk/generic.nix
@@ -4,7 +4,7 @@
   src,
   pkg-config,
   tcl,
-  libXft,
+  libxft,
   zip,
   zlib,
   patches ? [ ],
@@ -80,7 +80,7 @@ tcl.mkTclDerivation {
   ];
 
   propagatedBuildInputs = [
-    libXft
+    libxft
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/development/ocaml-modules/graphics/default.nix b/pkgs/development/ocaml-modules/graphics/default.nix
index da407d97d0c5..8600b6082c89 100644
--- a/pkgs/development/ocaml-modules/graphics/default.nix
+++ b/pkgs/development/ocaml-modules/graphics/default.nix
@@ -4,7 +4,7 @@
   buildDunePackage,
   dune-configurator,
   libx11,
-  libXft,
+  libxft,
 }:
 
 buildDunePackage (finalAttrs: {
@@ -21,7 +21,7 @@ buildDunePackage (finalAttrs: {
   buildInputs = [ dune-configurator ];
   propagatedBuildInputs = [
     libx11
-    libXft
+    libxft
   ];
 
   meta = {
diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5f4e3d2040f1..5a385cb88255 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -494,7 +494,7 @@ let
       cargo
       rustc
     ];
-    devEMF = with pkgs; [ xorg.libXft.dev ];
+    devEMF = with pkgs; [ libxft.dev ];
     DEploid = [ pkgs.zlib.dev ];
     DEploid_utils = [ pkgs.zlib.dev ];
     diversitree = with pkgs; [
@@ -2458,7 +2458,7 @@ let
     });
 
     devEMF = old.devEMF.overrideAttrs (attrs: {
-      NIX_CFLAGS_LINK = "-L${pkgs.xorg.libXft.out}/lib -lXft";
+      NIX_CFLAGS_LINK = "-L${pkgs.libxft.out}/lib -lXft";
       NIX_LDFLAGS = "-lX11";
     });
 
diff --git a/pkgs/kde/plasma/plasma-desktop/default.nix b/pkgs/kde/plasma/plasma-desktop/default.nix
index e7b506e12a32..9386e6eb06c5 100644
--- a/pkgs/kde/plasma/plasma-desktop/default.nix
+++ b/pkgs/kde/plasma/plasma-desktop/default.nix
@@ -14,6 +14,7 @@
   SDL2,
   xkeyboard_config,
   xorg,
+  libxft,
   libxcursor,
   libcanberra,
   libwacom,
@@ -57,7 +58,7 @@ mkKdeDerivation {
     xkeyboard_config
 
     libxcursor
-    xorg.libXft
+    libxft
     xorg.xf86inputlibinput
     xorg.xf86inputevdev
     xorg.xorgserver
diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
index 101033e8637c..4ab6bf1a25fe 100644
--- a/pkgs/kde/plasma/plasma-workspace/default.nix
+++ b/pkgs/kde/plasma/plasma-workspace/default.nix
@@ -4,6 +4,7 @@
   replaceVars,
   fontconfig,
   xorg,
+  libxft,
   libxcursor,
   libsm,
   xrdb,
@@ -61,7 +62,7 @@ mkKdeDerivation {
     libsm
     libxcursor
     xorg.libXtst
-    xorg.libXft
+    libxft
 
     gpsd
   ];
diff --git a/pkgs/os-specific/linux/conky/default.nix b/pkgs/os-specific/linux/conky/default.nix
index eb50b3d59e5c..4bbd077de57c 100644
--- a/pkgs/os-specific/linux/conky/default.nix
+++ b/pkgs/os-specific/linux/conky/default.nix
@@ -29,7 +29,7 @@
   ncurses ? null,
   x11Support ? true,
   freetype,
-  xorg,
+  libxft,
   libxext,
   libx11,
   libsm,
@@ -139,7 +139,7 @@ stdenv.mkDerivation (finalAttrs: {
     libice
     libx11
     libxext
-    xorg.libXft
+    libxft
     libxfixes
     libsm
     expat
diff --git a/pkgs/top-level/nim-overrides.nix b/pkgs/top-level/nim-overrides.nix
index 9782db3cb4fe..dec82663f016 100644
--- a/pkgs/top-level/nim-overrides.nix
+++ b/pkgs/top-level/nim-overrides.nix
@@ -10,6 +10,7 @@
   SDL2,
   tkrzw,
   xorg,
+  libxft,
   libx11,
 }:
 
@@ -108,7 +109,7 @@
     {
       buildInputs = buildInputs ++ [
         libx11
-        xorg.libXft
+        libxft
         xorg.libXinerama
       ];
     };
