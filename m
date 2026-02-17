From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop lovek323
Date: Tue, 17 Feb 2026 22:02:44 +0000
Message-ID: <491526.patch.99e6d1bfbbfa@nixpkgs.nixlore.dev>
In-Reply-To: <491526@nixpkgs.nixlore.dev>
References: <491526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491526/commits/99e6d1bfbbfa71585ca9d1a2523f76d70947f235
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/github-teams.json                               | 1 -
 maintainers/maintainer-list.nix                             | 6 ------
 pkgs/applications/editors/emacs/sources.nix                 | 1 -
 pkgs/applications/version-management/subversion/default.nix | 2 +-
 pkgs/applications/window-managers/awesome/default.nix       | 3 +--
 pkgs/by-name/ae/aescrypt/package.nix                        | 1 -
 pkgs/by-name/au/audiofile/package.nix                       | 2 +-
 pkgs/by-name/av/avahi/package.nix                           | 3 +--
 pkgs/by-name/ba/bacula/package.nix                          | 1 -
 pkgs/by-name/bi/bindfs/package.nix                          | 1 -
 pkgs/by-name/co/cogl/package.nix                            | 2 +-
 pkgs/by-name/cr/cracklib/package.nix                        | 2 +-
 pkgs/by-name/cu/curlMinimal/package.nix                     | 1 -
 pkgs/by-name/di/dico/package.nix                            | 2 +-
 pkgs/by-name/fa/fail2ban/package.nix                        | 2 +-
 pkgs/by-name/fl/fluidsynth/package.nix                      | 1 -
 pkgs/by-name/gi/ginac/package.nix                           | 2 +-
 pkgs/by-name/gl/glib/package.nix                            | 1 -
 pkgs/by-name/go/goreplay/package.nix                        | 2 +-
 pkgs/by-name/gr/grc/package.nix                             | 1 -
 pkgs/by-name/gt/gtk2/package.nix                            | 1 -
 pkgs/by-name/ir/irssi/package.nix                           | 1 -
 pkgs/by-name/js/json_c/package.nix                          | 2 +-
 pkgs/by-name/li/libgsf/package.nix                          | 2 +-
 pkgs/by-name/li/libmad/package.nix                          | 2 +-
 pkgs/by-name/li/libmikmod/package.nix                       | 3 +--
 pkgs/by-name/li/libmpack/package.nix                        | 2 +-
 pkgs/by-name/li/liboil/package.nix                          | 2 +-
 pkgs/by-name/li/libsamplerate/package.nix                   | 2 +-
 pkgs/by-name/li/libsndfile/package.nix                      | 2 +-
 pkgs/by-name/li/libxcb-cursor/package.nix                   | 2 +-
 pkgs/by-name/mp/mpdcron/package.nix                         | 3 +--
 pkgs/by-name/nc/ncmpcpp/package.nix                         | 1 -
 pkgs/by-name/po/portaudio/package.nix                       | 2 +-
 pkgs/by-name/sc/scss-lint/package.nix                       | 1 -
 pkgs/by-name/sd/sdcv/package.nix                            | 2 +-
 pkgs/by-name/sh/shishi/package.nix                          | 2 +-
 pkgs/by-name/st/stfl/package.nix                            | 2 +-
 pkgs/by-name/xv/xvidcore/package.nix                        | 4 +---
 pkgs/desktops/gnome-2/platform/ORBit2/default.nix           | 2 +-
 .../development/libraries/gobject-introspection/default.nix | 1 -
 pkgs/development/libraries/pangomm/2.42.nix                 | 1 -
 pkgs/development/libraries/pangomm/2.48.nix                 | 1 -
 pkgs/development/libraries/pangomm/default.nix              | 1 -
 pkgs/development/python-modules/cogapp/default.nix          | 2 +-
 pkgs/development/python-modules/eyed3/default.nix           | 2 +-
 pkgs/development/python-modules/faker/default.nix           | 2 +-
 pkgs/development/python-modules/fs/default.nix              | 2 +-
 pkgs/development/python-modules/hcs-utils/default.nix       | 2 +-
 pkgs/development/python-modules/keyring/default.nix         | 1 -
 pkgs/development/python-modules/matplotlib/default.nix      | 1 -
 pkgs/development/python-modules/mpmath/default.nix          | 2 +-
 pkgs/development/python-modules/paver/default.nix           | 2 +-
 pkgs/development/python-modules/pync/default.nix            | 2 +-
 pkgs/development/python-modules/pytest/7.nix                | 1 -
 pkgs/development/python-modules/sabyenc3/default.nix        | 2 +-
 pkgs/development/python-modules/sip/4.x.nix                 | 3 +--
 pkgs/development/python-modules/sympy/default.nix           | 2 +-
 pkgs/servers/http/apache-httpd/2.4.nix                      | 2 +-
 pkgs/servers/pulseaudio/default.nix                         | 2 +-
 pkgs/servers/pulseaudio/qpaeq.nix                           | 2 +-
 pkgs/tools/graphics/gnuplot/default.nix                     | 2 +-
 pkgs/tools/security/pass/default.nix                        | 1 -
 pkgs/tools/security/pass/extensions/import.nix              | 1 -
 pkgs/tools/security/pass/extensions/tomb.nix                | 1 -
 pkgs/tools/security/pass/extensions/update.nix              | 1 -
 pkgs/tools/typesetting/tex/tetex/default.nix                | 2 +-
 pkgs/tools/typesetting/tex/texlive/bin.nix                  | 1 -
 68 files changed, 42 insertions(+), 80 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index 7600899c8c84..eb2d6bfd24c7 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -563,7 +563,6 @@
     "members": {
       "Ericson2314": 1055245,
       "emilazy": 18535642,
-      "lovek323": 265084,
       "rrbutani": 7833358,
       "sternenseemann": 3154475
     },
diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1d0d9e792952..6045fb6c0708 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15471,12 +15471,6 @@
     githubId = 4969294;
     name = "Louis Tim Larsen";
   };
-  lovek323 = {
-    email = "jason@oconal.id.au";
-    github = "lovek323";
-    githubId = 265084;
-    name = "Jason O'Conal";
-  };
   lovesegfault = {
     email = "meurerbernardo@gmail.com";
     matrix = "@lovesegfault:matrix.org";
diff --git a/pkgs/applications/editors/emacs/sources.nix b/pkgs/applications/editors/emacs/sources.nix
index 468ea813ee42..0b6b3ad7a563 100644
--- a/pkgs/applications/editors/emacs/sources.nix
+++ b/pkgs/applications/editors/emacs/sources.nix
@@ -85,7 +85,6 @@ let
               AndersonTorres
               adisbladis
               jwiegley
-              lovek323
               panchoh
             ];
             "macport" = with lib.maintainers; [
diff --git a/pkgs/applications/version-management/subversion/default.nix b/pkgs/applications/version-management/subversion/default.nix
index 5e0b96969a82..58a84a759c1b 100644
--- a/pkgs/applications/version-management/subversion/default.nix
+++ b/pkgs/applications/version-management/subversion/default.nix
@@ -171,7 +171,7 @@ let
         license = lib.licenses.asl20;
         homepage = "https://subversion.apache.org/";
         mainProgram = "svn";
-        maintainers = with lib.maintainers; [ lovek323 ];
+        maintainers = [ ];
         platforms = lib.platforms.linux ++ lib.platforms.darwin;
       };
     };
diff --git a/pkgs/applications/window-managers/awesome/default.nix b/pkgs/applications/window-managers/awesome/default.nix
index 4d9db85dbc2f..2891e7a9f529 100644
--- a/pkgs/applications/window-managers/awesome/default.nix
+++ b/pkgs/applications/window-managers/awesome/default.nix
@@ -179,8 +179,7 @@ stdenv.mkDerivation rec {
     description = "Highly configurable, dynamic window manager for X";
     homepage = "https://awesomewm.org/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      lovek323
+    maintainers = [
     ];
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/ae/aescrypt/package.nix b/pkgs/by-name/ae/aescrypt/package.nix
index 3d83142a94a1..eb62d9061d88 100644
--- a/pkgs/by-name/ae/aescrypt/package.nix
+++ b/pkgs/by-name/ae/aescrypt/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.aescrypt.com/";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
-      lovek323
       qknight
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/au/audiofile/package.nix b/pkgs/by-name/au/audiofile/package.nix
index 4a14e99965d8..1223e52a49ab 100644
--- a/pkgs/by-name/au/audiofile/package.nix
+++ b/pkgs/by-name/au/audiofile/package.nix
@@ -128,7 +128,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Library for reading and writing audio files in various formats";
     homepage = "http://www.68k.org/~michael/audiofile/";
     license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/av/avahi/package.nix b/pkgs/by-name/av/avahi/package.nix
index bff96b955396..09b9a602af55 100644
--- a/pkgs/by-name/av/avahi/package.nix
+++ b/pkgs/by-name/av/avahi/package.nix
@@ -232,8 +232,7 @@ stdenv.mkDerivation rec {
     homepage = "http://avahi.org";
     license = lib.licenses.lgpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      lovek323
+    maintainers = [
     ];
 
     longDescription = ''
diff --git a/pkgs/by-name/ba/bacula/package.nix b/pkgs/by-name/ba/bacula/package.nix
index 6e1f0c1562da..3fa8bc29d497 100644
--- a/pkgs/by-name/ba/bacula/package.nix
+++ b/pkgs/by-name/ba/bacula/package.nix
@@ -82,7 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
       bsd2
     ];
     maintainers = with lib.maintainers; [
-      lovek323
       eleanor
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/bi/bindfs/package.nix b/pkgs/by-name/bi/bindfs/package.nix
index aa1b715bbd70..5cc6c5028bc2 100644
--- a/pkgs/by-name/bi/bindfs/package.nix
+++ b/pkgs/by-name/bi/bindfs/package.nix
@@ -49,7 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://bindfs.org";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
-      lovek323
       lovesegfault
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/co/cogl/package.nix b/pkgs/by-name/co/cogl/package.nix
index 0625735ec621..07574e7282ac 100644
--- a/pkgs/by-name/co/cogl/package.nix
+++ b/pkgs/by-name/co/cogl/package.nix
@@ -137,7 +137,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Small open source library for using 3D graphics hardware for rendering";
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
 
     longDescription = ''
       Cogl is a small open source library for using 3D graphics hardware for
diff --git a/pkgs/by-name/cr/cracklib/package.nix b/pkgs/by-name/cr/cracklib/package.nix
index 886428ae7652..9a1c37363f51 100644
--- a/pkgs/by-name/cr/cracklib/package.nix
+++ b/pkgs/by-name/cr/cracklib/package.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Password checking library";
     changelog = "https://github.com/cracklib/cracklib/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.lgpl21;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/cu/curlMinimal/package.nix b/pkgs/by-name/cu/curlMinimal/package.nix
index 422f2ff3a7bf..8826a80a752f 100644
--- a/pkgs/by-name/cu/curlMinimal/package.nix
+++ b/pkgs/by-name/cu/curlMinimal/package.nix
@@ -283,7 +283,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://curl.se/";
     license = lib.licenses.curl;
     maintainers = with lib.maintainers; [
-      lovek323
       Scrumplex
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/di/dico/package.nix b/pkgs/by-name/di/dico/package.nix
index d6a393762f5a..0c39ca041d66 100644
--- a/pkgs/by-name/di/dico/package.nix
+++ b/pkgs/by-name/di/dico/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Flexible dictionary server and client implementing RFC 2229";
     homepage = "https://www.gnu.org/software/dico/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
 
     longDescription = ''
diff --git a/pkgs/by-name/fa/fail2ban/package.nix b/pkgs/by-name/fa/fail2ban/package.nix
index 391b24b27f08..e851036fbafa 100644
--- a/pkgs/by-name/fa/fail2ban/package.nix
+++ b/pkgs/by-name/fa/fail2ban/package.nix
@@ -113,6 +113,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "https://www.fail2ban.org/";
     description = "Program that scans log files for repeated failing login attempts and bans IP addresses";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/fl/fluidsynth/package.nix b/pkgs/by-name/fl/fluidsynth/package.nix
index 00fe283c9c45..f14cd75e2c04 100644
--- a/pkgs/by-name/fl/fluidsynth/package.nix
+++ b/pkgs/by-name/fl/fluidsynth/package.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.fluidsynth.org";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [
-      lovek323
       guylamar2006
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/gi/ginac/package.nix b/pkgs/by-name/gi/ginac/package.nix
index d67f294402bb..1021b935e875 100644
--- a/pkgs/by-name/gi/ginac/package.nix
+++ b/pkgs/by-name/gi/ginac/package.nix
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "GiNaC C++ library for symbolic manipulations";
     homepage = "https://www.ginac.de/";
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     license = lib.licenses.gpl2;
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/gl/glib/package.nix b/pkgs/by-name/gl/glib/package.nix
index c9f8ba26d34b..44b9c0f87d1b 100644
--- a/pkgs/by-name/gl/glib/package.nix
+++ b/pkgs/by-name/gl/glib/package.nix
@@ -374,7 +374,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.gnome.org/GNOME/glib";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [
-      lovek323
       raskin
     ];
     teams = [ lib.teams.gnome ];
diff --git a/pkgs/by-name/go/goreplay/package.nix b/pkgs/by-name/go/goreplay/package.nix
index d1c033d9b143..7ec6997e7301 100644
--- a/pkgs/by-name/go/goreplay/package.nix
+++ b/pkgs/by-name/go/goreplay/package.nix
@@ -40,7 +40,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/buger/goreplay";
     license = lib.licenses.lgpl3Only;
     description = "Open-source tool for capturing and replaying live HTTP traffic";
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     mainProgram = "goreplay";
   };
 })
diff --git a/pkgs/by-name/gr/grc/package.nix b/pkgs/by-name/gr/grc/package.nix
index 0e27a537686b..4ddd21ce51e3 100644
--- a/pkgs/by-name/gr/grc/package.nix
+++ b/pkgs/by-name/gr/grc/package.nix
@@ -54,7 +54,6 @@ python3Packages.buildPythonApplication (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       azahi
-      lovek323
       peterhoeg
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/gt/gtk2/package.nix b/pkgs/by-name/gt/gtk2/package.nix
index 18db8a17783d..3f05469c1afc 100644
--- a/pkgs/by-name/gt/gtk2/package.nix
+++ b/pkgs/by-name/gt/gtk2/package.nix
@@ -164,7 +164,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://gitlab.gnome.org/GNOME/gtk/-/raw/${finalAttrs.version}/NEWS";
     license = lib.licenses.lgpl2Plus;
     maintainers = with lib.maintainers; [
-      lovek323
       raskin
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/ir/irssi/package.nix b/pkgs/by-name/ir/irssi/package.nix
index a31f93863f41..f6e3b47d1956 100644
--- a/pkgs/by-name/ir/irssi/package.nix
+++ b/pkgs/by-name/ir/irssi/package.nix
@@ -54,7 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       fab
-      lovek323
     ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/js/json_c/package.nix b/pkgs/by-name/js/json_c/package.nix
index 44fe5db5ba5e..9cddf3fa93dc 100644
--- a/pkgs/by-name/js/json_c/package.nix
+++ b/pkgs/by-name/js/json_c/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/json-c/json-c/wiki";
     changelog = "https://github.com/json-c/json-c/blob/${finalAttrs.src.rev}/ChangeLog";
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     license = lib.licenses.mit;
   };
diff --git a/pkgs/by-name/li/libgsf/package.nix b/pkgs/by-name/li/libgsf/package.nix
index 6d073e648605..aede43ff621f 100644
--- a/pkgs/by-name/li/libgsf/package.nix
+++ b/pkgs/by-name/li/libgsf/package.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.gnome.org/GNOME/libgsf";
     changelog = "https://gitlab.gnome.org/GNOME/libgsf/-/blob/${finalAttrs.src.tag}/ChangeLog";
     license = lib.licenses.lgpl21Only;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
 
     longDescription = ''
diff --git a/pkgs/by-name/li/libmad/package.nix b/pkgs/by-name/li/libmad/package.nix
index de7aa13cb928..e2f1cf59cc2e 100644
--- a/pkgs/by-name/li/libmad/package.nix
+++ b/pkgs/by-name/li/libmad/package.nix
@@ -87,7 +87,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://sourceforge.net/projects/mad/";
     description = "High-quality, fixed-point MPEG audio decoder supporting MPEG-1 and MPEG-2";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/li/libmikmod/package.nix b/pkgs/by-name/li/libmikmod/package.nix
index f16a9286fe24..4666ed47a7da 100644
--- a/pkgs/by-name/li/libmikmod/package.nix
+++ b/pkgs/by-name/li/libmikmod/package.nix
@@ -44,8 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "libmikmod-config";
     homepage = "https://mikmod.shlomifish.org/";
     license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [
-      lovek323
+    maintainers = [
     ];
     platforms = lib.platforms.unix;
 
diff --git a/pkgs/by-name/li/libmpack/package.nix b/pkgs/by-name/li/libmpack/package.nix
index 8a64dd0e3f7e..3e50880ecde5 100644
--- a/pkgs/by-name/li/libmpack/package.nix
+++ b/pkgs/by-name/li/libmpack/package.nix
@@ -25,7 +25,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Simple implementation of msgpack in C";
     homepage = "https://github.com/tarruda/libmpack/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 })
diff --git a/pkgs/by-name/li/liboil/package.nix b/pkgs/by-name/li/liboil/package.nix
index 787a893e6abc..1d9789a75a9c 100644
--- a/pkgs/by-name/li/liboil/package.nix
+++ b/pkgs/by-name/li/liboil/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "oil-bugreport";
     homepage = "https://liboil.freedesktop.org";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/li/libsamplerate/package.nix b/pkgs/by-name/li/libsamplerate/package.nix
index 2840f7b39beb..7064c788bcf2 100644
--- a/pkgs/by-name/li/libsamplerate/package.nix
+++ b/pkgs/by-name/li/libsamplerate/package.nix
@@ -29,7 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Sample Rate Converter for audio";
     homepage = "https://libsndfile.github.io/libsamplerate/";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     # Linker is unhappy with the `.def` file.
     broken = stdenv.hostPlatform.isMinGW;
diff --git a/pkgs/by-name/li/libsndfile/package.nix b/pkgs/by-name/li/libsndfile/package.nix
index cb3297ee0902..18beb16107b4 100644
--- a/pkgs/by-name/li/libsndfile/package.nix
+++ b/pkgs/by-name/li/libsndfile/package.nix
@@ -111,7 +111,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://libsndfile.github.io/libsndfile/";
     changelog = "https://github.com/libsndfile/libsndfile/releases/tag/${finalAttrs.version}";
     license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
 
     longDescription = ''
diff --git a/pkgs/by-name/li/libxcb-cursor/package.nix b/pkgs/by-name/li/libxcb-cursor/package.nix
index c6068d05b232..c946cb1013d7 100644
--- a/pkgs/by-name/li/libxcb-cursor/package.nix
+++ b/pkgs/by-name/li/libxcb-cursor/package.nix
@@ -57,7 +57,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "XCB port of libxcursor";
     homepage = "https://gitlab.freedesktop.org/xorg/lib/libxcb-cursor";
     license = lib.licenses.x11;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     pkgConfigModules = [ "xcb-cursor" ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/mp/mpdcron/package.nix b/pkgs/by-name/mp/mpdcron/package.nix
index 8b74a4eb86a8..d158d4a91f75 100644
--- a/pkgs/by-name/mp/mpdcron/package.nix
+++ b/pkgs/by-name/mp/mpdcron/package.nix
@@ -63,8 +63,7 @@ stdenv.mkDerivation {
     homepage = "http://alip.github.io/mpdcron/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [
-      lovek323
+    maintainers = [
     ];
   };
 }
diff --git a/pkgs/by-name/nc/ncmpcpp/package.nix b/pkgs/by-name/nc/ncmpcpp/package.nix
index deb4fa6a1d90..b52d07f5a2d4 100644
--- a/pkgs/by-name/nc/ncmpcpp/package.nix
+++ b/pkgs/by-name/nc/ncmpcpp/package.nix
@@ -81,7 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       koral
-      lovek323
     ];
     platforms = lib.platforms.all;
     mainProgram = "ncmpcpp";
diff --git a/pkgs/by-name/po/portaudio/package.nix b/pkgs/by-name/po/portaudio/package.nix
index 48e6a2883533..0da5ab231b15 100644
--- a/pkgs/by-name/po/portaudio/package.nix
+++ b/pkgs/by-name/po/portaudio/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.portaudio.com/";
     # Not exactly a bsd license, but alike
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 
diff --git a/pkgs/by-name/sc/scss-lint/package.nix b/pkgs/by-name/sc/scss-lint/package.nix
index 9957fe44cfcd..99050ed45ac4 100644
--- a/pkgs/by-name/sc/scss-lint/package.nix
+++ b/pkgs/by-name/sc/scss-lint/package.nix
@@ -16,7 +16,6 @@ bundlerApp {
     homepage = "https://github.com/brigade/scss-lint";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      lovek323
       nicknovitski
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/sd/sdcv/package.nix b/pkgs/by-name/sd/sdcv/package.nix
index 5fc3ce0d999d..6545f22be100 100644
--- a/pkgs/by-name/sd/sdcv/package.nix
+++ b/pkgs/by-name/sd/sdcv/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     homepage = "https://dushistov.github.io/sdcv/";
     description = "Console version of StarDict";
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     license = lib.licenses.gpl2;
     platforms = lib.platforms.unix;
     mainProgram = "sdcv";
diff --git a/pkgs/by-name/sh/shishi/package.nix b/pkgs/by-name/sh/shishi/package.nix
index 71b3c96b2477..7b826ca7bba0 100644
--- a/pkgs/by-name/sh/shishi/package.nix
+++ b/pkgs/by-name/sh/shishi/package.nix
@@ -83,7 +83,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.gnu.org/software/shishi/";
     description = "Implementation of the Kerberos 5 network security system";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/st/stfl/package.nix b/pkgs/by-name/st/stfl/package.nix
index ef8e8b5b191a..7334b5ba4d7d 100644
--- a/pkgs/by-name/st/stfl/package.nix
+++ b/pkgs/by-name/st/stfl/package.nix
@@ -61,7 +61,7 @@ stdenv.mkDerivation {
   meta = {
     homepage = "https://web.archive.org/web/20211113222004/http://www.clifford.at/stfl/";
     description = "Library which implements a curses-based widget set for text terminals";
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     license = lib.licenses.lgpl3;
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/xv/xvidcore/package.nix b/pkgs/by-name/xv/xvidcore/package.nix
index 622b9e4b6714..57e100c0b306 100644
--- a/pkgs/by-name/xv/xvidcore/package.nix
+++ b/pkgs/by-name/xv/xvidcore/package.nix
@@ -73,9 +73,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "MPEG-4 video codec for PC";
     homepage = "https://www.xvid.com/";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [
-      lovek323
-    ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/desktops/gnome-2/platform/ORBit2/default.nix b/pkgs/desktops/gnome-2/platform/ORBit2/default.nix
index 965a83747ae2..0308a3135396 100644
--- a/pkgs/desktops/gnome-2/platform/ORBit2/default.nix
+++ b/pkgs/desktops/gnome-2/platform/ORBit2/default.nix
@@ -86,7 +86,7 @@ stdenv.mkDerivation rec {
     homepage = "https://developer-old.gnome.org/ORBit2/";
     description = "CORBA 2.4-compliant Object Request Broker";
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
 
     longDescription = ''
       ORBit2 is a CORBA 2.4-compliant Object Request Broker (ORB) featuring
diff --git a/pkgs/development/libraries/gobject-introspection/default.nix b/pkgs/development/libraries/gobject-introspection/default.nix
index 49c0852c3236..eaf7cf401709 100644
--- a/pkgs/development/libraries/gobject-introspection/default.nix
+++ b/pkgs/development/libraries/gobject-introspection/default.nix
@@ -177,7 +177,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Middleware layer between C libraries and language bindings";
     homepage = "https://gi.readthedocs.io/";
     maintainers = with lib.maintainers; [
-      lovek323
       artturin
     ];
     teams = [ lib.teams.gnome ];
diff --git a/pkgs/development/libraries/pangomm/2.42.nix b/pkgs/development/libraries/pangomm/2.42.nix
index ee82d7458730..7353f68357ab 100644
--- a/pkgs/development/libraries/pangomm/2.42.nix
+++ b/pkgs/development/libraries/pangomm/2.42.nix
@@ -67,7 +67,6 @@ stdenv.mkDerivation rec {
       lgpl21
     ];
     maintainers = with lib.maintainers; [
-      lovek323
       raskin
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/development/libraries/pangomm/2.48.nix b/pkgs/development/libraries/pangomm/2.48.nix
index bcaee631a005..3cc2d8a93b28 100644
--- a/pkgs/development/libraries/pangomm/2.48.nix
+++ b/pkgs/development/libraries/pangomm/2.48.nix
@@ -61,7 +61,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.pango.org/";
     license = lib.licenses.lgpl21Plus;
     maintainers = with lib.maintainers; [
-      lovek323
       raskin
     ];
     teams = [ lib.teams.gnome ];
diff --git a/pkgs/development/libraries/pangomm/default.nix b/pkgs/development/libraries/pangomm/default.nix
index c572f36ced93..7e2c5f652a14 100644
--- a/pkgs/development/libraries/pangomm/default.nix
+++ b/pkgs/development/libraries/pangomm/default.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation rec {
       lgpl21
     ];
     maintainers = with lib.maintainers; [
-      lovek323
       raskin
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/development/python-modules/cogapp/default.nix b/pkgs/development/python-modules/cogapp/default.nix
index 84eeceeeb9c9..1c45e6152ee3 100644
--- a/pkgs/development/python-modules/cogapp/default.nix
+++ b/pkgs/development/python-modules/cogapp/default.nix
@@ -29,6 +29,6 @@ buildPythonPackage rec {
     homepage = "https://nedbatchelder.com/code/cog";
     changelog = "https://github.com/nedbat/cog/blob/${src.tag}/CHANGELOG.rst";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/eyed3/default.nix b/pkgs/development/python-modules/eyed3/default.nix
index 033ead543807..56fdbb9cc594 100644
--- a/pkgs/development/python-modules/eyed3/default.nix
+++ b/pkgs/development/python-modules/eyed3/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     downloadPage = "https://github.com/nicfit/eyeD3";
     homepage = "https://eyed3.nicfit.net/";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     longDescription = ''
       eyeD3 is a Python module and command line program for processing ID3
diff --git a/pkgs/development/python-modules/faker/default.nix b/pkgs/development/python-modules/faker/default.nix
index c15988dbd5c4..7a5549113695 100644
--- a/pkgs/development/python-modules/faker/default.nix
+++ b/pkgs/development/python-modules/faker/default.nix
@@ -48,6 +48,6 @@ buildPythonPackage rec {
     mainProgram = "faker";
     homepage = "http://faker.rtfd.org";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
index 61ecabf3b925..c0c97a5849e6 100644
--- a/pkgs/development/python-modules/fs/default.nix
+++ b/pkgs/development/python-modules/fs/default.nix
@@ -91,7 +91,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/PyFilesystem/pyfilesystem2";
     changelog = "https://github.com/PyFilesystem/pyfilesystem2/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/hcs-utils/default.nix b/pkgs/development/python-modules/hcs-utils/default.nix
index fdbf4f48199b..b66e11bc5f27 100644
--- a/pkgs/development/python-modules/hcs-utils/default.nix
+++ b/pkgs/development/python-modules/hcs-utils/default.nix
@@ -40,6 +40,6 @@ buildPythonPackage {
     description = "Library collecting some useful snippets";
     homepage = "https://gitlab.com/hcs/hcs_utils";
     license = lib.licenses.isc;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/keyring/default.nix b/pkgs/development/python-modules/keyring/default.nix
index f08c690823ef..ad1c10a1b2ce 100644
--- a/pkgs/development/python-modules/keyring/default.nix
+++ b/pkgs/development/python-modules/keyring/default.nix
@@ -81,7 +81,6 @@ buildPythonPackage rec {
     license = lib.licenses.mit;
     mainProgram = "keyring";
     maintainers = with lib.maintainers; [
-      lovek323
       dotlambda
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/development/python-modules/matplotlib/default.nix b/pkgs/development/python-modules/matplotlib/default.nix
index d07dfb2c0254..3f737f14eef7 100644
--- a/pkgs/development/python-modules/matplotlib/default.nix
+++ b/pkgs/development/python-modules/matplotlib/default.nix
@@ -204,7 +204,6 @@ buildPythonPackage rec {
       bsd0
     ];
     maintainers = with lib.maintainers; [
-      lovek323
       veprbl
     ];
   };
diff --git a/pkgs/development/python-modules/mpmath/default.nix b/pkgs/development/python-modules/mpmath/default.nix
index d76ec52cb8bf..a78d24afe9d2 100644
--- a/pkgs/development/python-modules/mpmath/default.nix
+++ b/pkgs/development/python-modules/mpmath/default.nix
@@ -39,7 +39,7 @@ buildPythonPackage rec {
     homepage = "https://mpmath.org/";
     description = "Pure-Python library for multiprecision floating arithmetic";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/paver/default.nix b/pkgs/development/python-modules/paver/default.nix
index 3d18bdbfb804..5259b70f5937 100644
--- a/pkgs/development/python-modules/paver/default.nix
+++ b/pkgs/development/python-modules/paver/default.nix
@@ -46,6 +46,6 @@ buildPythonPackage rec {
     mainProgram = "paver";
     homepage = "https://github.com/paver/paver";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pync/default.nix b/pkgs/development/python-modules/pync/default.nix
index 4a7f17dced0d..77d23b4cb627 100644
--- a/pkgs/development/python-modules/pync/default.nix
+++ b/pkgs/development/python-modules/pync/default.nix
@@ -30,6 +30,6 @@ buildPythonPackage rec {
     homepage = "https://pypi.python.org/pypi/pync";
     license = lib.licenses.mit;
     platforms = lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/pytest/7.nix b/pkgs/development/python-modules/pytest/7.nix
index 6641f4097222..ea3b98783ba1 100644
--- a/pkgs/development/python-modules/pytest/7.nix
+++ b/pkgs/development/python-modules/pytest/7.nix
@@ -100,7 +100,6 @@ let
       homepage = "https://docs.pytest.org";
       changelog = "https://github.com/pytest-dev/pytest/releases/tag/${version}";
       maintainers = with lib.maintainers; [
-        lovek323
         madjar
       ];
       license = lib.licenses.mit;
diff --git a/pkgs/development/python-modules/sabyenc3/default.nix b/pkgs/development/python-modules/sabyenc3/default.nix
index caa47fb8bde8..d43da3a34288 100644
--- a/pkgs/development/python-modules/sabyenc3/default.nix
+++ b/pkgs/development/python-modules/sabyenc3/default.nix
@@ -23,6 +23,6 @@ buildPythonPackage rec {
     description = "yEnc Decoding for Python 3";
     homepage = "https://github.com/sabnzbd/sabyenc/";
     license = lib.licenses.lgpl3Plus;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/development/python-modules/sip/4.x.nix b/pkgs/development/python-modules/sip/4.x.nix
index e787bf2decb9..d4a2cfadd22d 100644
--- a/pkgs/development/python-modules/sip/4.x.nix
+++ b/pkgs/development/python-modules/sip/4.x.nix
@@ -62,8 +62,7 @@ buildPythonPackage rec {
     mainProgram = "sip";
     homepage = "https://riverbankcomputing.com/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [
-      lovek323
+    maintainers = [
     ];
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/development/python-modules/sympy/default.nix b/pkgs/development/python-modules/sympy/default.nix
index a06f80ce2a2f..ef1e4183e307 100644
--- a/pkgs/development/python-modules/sympy/default.nix
+++ b/pkgs/development/python-modules/sympy/default.nix
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     mainProgram = "isympy";
     homepage = "https://www.sympy.org/";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     teams = [ lib.teams.sage ];
   };
 }
diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
index 0fdcd9c680ab..7fb86808a605 100644
--- a/pkgs/servers/http/apache-httpd/2.4.nix
+++ b/pkgs/servers/http/apache-httpd/2.4.nix
@@ -164,6 +164,6 @@ stdenv.mkDerivation rec {
     homepage = "https://httpd.apache.org/";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/servers/pulseaudio/default.nix b/pkgs/servers/pulseaudio/default.nix
index f0cb92c52684..16446fd21597 100644
--- a/pkgs/servers/pulseaudio/default.nix
+++ b/pkgs/servers/pulseaudio/default.nix
@@ -287,7 +287,7 @@ stdenv.mkDerivation rec {
     description = "Sound server for POSIX and Win32 systems";
     homepage = "http://www.pulseaudio.org/";
     license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
 
     # https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/1089
diff --git a/pkgs/servers/pulseaudio/qpaeq.nix b/pkgs/servers/pulseaudio/qpaeq.nix
index 85de713bcc54..1b9b19f8c41f 100644
--- a/pkgs/servers/pulseaudio/qpaeq.nix
+++ b/pkgs/servers/pulseaudio/qpaeq.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation {
     mainProgram = "qpaeq";
     homepage = "http://www.pulseaudio.org/";
     license = lib.licenses.lgpl2Plus;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/tools/graphics/gnuplot/default.nix b/pkgs/tools/graphics/gnuplot/default.nix
index 0bfe40708a63..c1c75403d5fa 100644
--- a/pkgs/tools/graphics/gnuplot/default.nix
+++ b/pkgs/tools/graphics/gnuplot/default.nix
@@ -128,7 +128,7 @@ stdenv.mkDerivation rec {
     description = "Portable command-line driven graphing utility for many platforms";
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     license = lib.licenses.gnuplot;
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     mainProgram = "gnuplot";
   };
 }
diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
index f38a0445daf9..962bbbf1fc17 100644
--- a/pkgs/tools/security/pass/default.nix
+++ b/pkgs/tools/security/pass/default.nix
@@ -194,7 +194,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Plus;
     mainProgram = "pass";
     maintainers = with lib.maintainers; [
-      lovek323
       fpletz
       tadfisher
       globin
diff --git a/pkgs/tools/security/pass/extensions/import.nix b/pkgs/tools/security/pass/extensions/import.nix
index aa59df137e2f..8c41116bb333 100644
--- a/pkgs/tools/security/pass/extensions/import.nix
+++ b/pkgs/tools/security/pass/extensions/import.nix
@@ -59,7 +59,6 @@ python3Packages.buildPythonApplication rec {
     changelog = "https://github.com/roddhjav/pass-import/blob/v${version}/CHANGELOG.rst";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
-      lovek323
       fpletz
       tadfisher
     ];
diff --git a/pkgs/tools/security/pass/extensions/tomb.nix b/pkgs/tools/security/pass/extensions/tomb.nix
index 16d0b6858e1f..2a8c62757e7a 100644
--- a/pkgs/tools/security/pass/extensions/tomb.nix
+++ b/pkgs/tools/security/pass/extensions/tomb.nix
@@ -32,7 +32,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/roddhjav/pass-tomb";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
-      lovek323
       fpletz
       tadfisher
     ];
diff --git a/pkgs/tools/security/pass/extensions/update.nix b/pkgs/tools/security/pass/extensions/update.nix
index 767be885f613..af8725c70f10 100644
--- a/pkgs/tools/security/pass/extensions/update.nix
+++ b/pkgs/tools/security/pass/extensions/update.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/roddhjav/pass-update";
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
-      lovek323
       fpletz
       tadfisher
     ];
diff --git a/pkgs/tools/typesetting/tex/tetex/default.nix b/pkgs/tools/typesetting/tex/tetex/default.nix
index f2c6be3a08b6..dd283c8aa0de 100644
--- a/pkgs/tools/typesetting/tex/tetex/default.nix
+++ b/pkgs/tools/typesetting/tex/tetex/default.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation rec {
   meta = {
     description = "Full-featured (La)TeX distribution";
     homepage = "http://www.tug.org/tetex/";
-    maintainers = with lib.maintainers; [ lovek323 ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     hydraPlatforms = [ ];
   };
diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
index 71c598a69680..ab8dec7e63c1 100644
--- a/pkgs/tools/typesetting/tex/texlive/bin.nix
+++ b/pkgs/tools/typesetting/tex/texlive/bin.nix
@@ -357,7 +357,6 @@ rec {
       license = lib.licenses.gpl2Plus;
       maintainers = with lib.maintainers; [
         veprbl
-        lovek323
         raskin
         jwiegley
       ];
