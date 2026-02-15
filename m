From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop codyopel
Date: Sun, 15 Feb 2026 17:33:01 +0000
Message-ID: <490762.patch.8e903b92c1e8@nixpkgs.nixlore.dev>
In-Reply-To: <490762@nixpkgs.nixlore.dev>
References: <490762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490762/commits/8e903b92c1e89d9af718cd1af5b7e5d42622f415
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                 | 6 ------
 pkgs/by-name/cu/cuetools/package.nix            | 1 -
 pkgs/by-name/fa/faac/package.nix                | 2 +-
 pkgs/by-name/fa/faad2/package.nix               | 2 +-
 pkgs/by-name/fd/fdk_aac/package.nix             | 2 +-
 pkgs/by-name/gs/gsm/package.nix                 | 1 -
 pkgs/by-name/la/lame/package.nix                | 2 +-
 pkgs/by-name/li/libass/package.nix              | 2 +-
 pkgs/by-name/li/libsass/package.nix             | 3 +--
 pkgs/by-name/li/libtorrent-rakshasa/package.nix | 1 -
 pkgs/by-name/li/libvpx/package.nix              | 2 +-
 pkgs/by-name/mk/mkvtoolnix/package.nix          | 1 -
 pkgs/by-name/op/openjpeg/package.nix            | 2 +-
 pkgs/by-name/rt/rtmpdump/package.nix            | 2 +-
 pkgs/by-name/rt/rtorrent/package.nix            | 1 -
 pkgs/by-name/sa/sakura/package.nix              | 3 +--
 pkgs/by-name/sa/sassc/package.nix               | 1 -
 pkgs/by-name/v4/v4l-utils/package.nix           | 1 -
 pkgs/by-name/wa/wavpack/package.nix             | 2 +-
 pkgs/by-name/x2/x265/package.nix                | 2 +-
 pkgs/by-name/xa/xavs/package.nix                | 2 +-
 pkgs/by-name/xv/xvidcore/package.nix            | 1 -
 pkgs/development/libraries/celt/generic.nix     | 1 -
 pkgs/development/libraries/libinput/default.nix | 2 +-
 pkgs/development/libraries/vid-stab/default.nix | 2 +-
 pkgs/development/libraries/wayland/default.nix  | 1 -
 pkgs/os-specific/linux/v86d/default.nix         | 2 +-
 27 files changed, 16 insertions(+), 34 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 66e219d96328..dceb66da7024 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5194,12 +5194,6 @@
     githubId = 27779510;
     keys = [ { fingerprint = "FDF5 EF67 8CC1 FE22 1845  6A22 CF7B BB5B C756 1BD3"; } ];
   };
-  codyopel = {
-    email = "codyopel@gmail.com";
-    github = "codyopel";
-    githubId = 5561189;
-    name = "Cody Opel";
-  };
   coffeeispower = {
     email = "tiagodinis33@proton.me";
     github = "coffeeispower";
diff --git a/pkgs/by-name/cu/cuetools/package.nix b/pkgs/by-name/cu/cuetools/package.nix
index 7a569beffb1d..897eb590cce8 100644
--- a/pkgs/by-name/cu/cuetools/package.nix
+++ b/pkgs/by-name/cu/cuetools/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/svend/cuetools";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
-      codyopel
       jcumming
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/fa/faac/package.nix b/pkgs/by-name/fa/faac/package.nix
index d05bea62dd8a..2485ed166e76 100644
--- a/pkgs/by-name/fa/faac/package.nix
+++ b/pkgs/by-name/fa/faac/package.nix
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open source MPEG-4 and MPEG-2 AAC encoder";
     homepage = "https://github.com/knik0/faac";
     license = lib.licenses.unfreeRedistributable;
-    maintainers = with lib.maintainers; [ codyopel ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/fa/faad2/package.nix b/pkgs/by-name/fa/faad2/package.nix
index 00870ca2f764..1fc7d3a54261 100644
--- a/pkgs/by-name/fa/faad2/package.nix
+++ b/pkgs/by-name/fa/faad2/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Open source MPEG-4 and MPEG-2 AAC decoder";
     homepage = "https://sourceforge.net/projects/faac/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ codyopel ];
+    maintainers = [ ];
     mainProgram = "faad";
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/fd/fdk_aac/package.nix b/pkgs/by-name/fd/fdk_aac/package.nix
index 58cba50ce4ad..105f194ef142 100644
--- a/pkgs/by-name/fd/fdk_aac/package.nix
+++ b/pkgs/by-name/fd/fdk_aac/package.nix
@@ -27,7 +27,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "High-quality implementation of the AAC codec from Android";
     homepage = "https://sourceforge.net/projects/opencore-amr/";
     license = lib.licenses.fraunhofer-fdk;
-    maintainers = with lib.maintainers; [ codyopel ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/gs/gsm/package.nix b/pkgs/by-name/gs/gsm/package.nix
index b17f87e837fc..5e08a0556cbb 100644
--- a/pkgs/by-name/gs/gsm/package.nix
+++ b/pkgs/by-name/gs/gsm/package.nix
@@ -63,7 +63,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.quut.com/gsm/";
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [
-      codyopel
       raskin
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/la/lame/package.nix b/pkgs/by-name/la/lame/package.nix
index 2ecbb61f0199..7b557369e71f 100644
--- a/pkgs/by-name/la/lame/package.nix
+++ b/pkgs/by-name/la/lame/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "High quality MPEG Audio Layer III (MP3) encoder";
     homepage = "http://lame.sourceforge.net";
     license = lib.licenses.lgpl2;
-    maintainers = with lib.maintainers; [ codyopel ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     mainProgram = "lame";
   };
diff --git a/pkgs/by-name/li/libass/package.nix b/pkgs/by-name/li/libass/package.nix
index ce6b6e675852..d3dc3d6053dc 100644
--- a/pkgs/by-name/li/libass/package.nix
+++ b/pkgs/by-name/li/libass/package.nix
@@ -54,6 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/libass/libass";
     license = lib.licenses.isc;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ codyopel ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/li/libsass/package.nix b/pkgs/by-name/li/libsass/package.nix
index 440c7d00463f..e40a1345d073 100644
--- a/pkgs/by-name/li/libsass/package.nix
+++ b/pkgs/by-name/li/libsass/package.nix
@@ -44,8 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "C/C++ implementation of a Sass compiler";
     homepage = "https://github.com/sass/libsass";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      codyopel
+    maintainers = [
     ];
     pkgConfigModules = [ "libsass" ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/li/libtorrent-rakshasa/package.nix b/pkgs/by-name/li/libtorrent-rakshasa/package.nix
index 0770aa76427e..06dce39a4f07 100644
--- a/pkgs/by-name/li/libtorrent-rakshasa/package.nix
+++ b/pkgs/by-name/li/libtorrent-rakshasa/package.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/rakshasa/libtorrent";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      codyopel
       thiagokokada
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/li/libvpx/package.nix b/pkgs/by-name/li/libvpx/package.nix
index 68f4dba31644..6b34b9d099a3 100644
--- a/pkgs/by-name/li/libvpx/package.nix
+++ b/pkgs/by-name/li/libvpx/package.nix
@@ -267,7 +267,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.webmproject.org/";
     changelog = "https://github.com/webmproject/libvpx/raw/v${finalAttrs.version}/CHANGELOG";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ codyopel ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/mk/mkvtoolnix/package.nix b/pkgs/by-name/mk/mkvtoolnix/package.nix
index 59917c149fb4..bb2397556d4b 100644
--- a/pkgs/by-name/mk/mkvtoolnix/package.nix
+++ b/pkgs/by-name/mk/mkvtoolnix/package.nix
@@ -142,7 +142,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Only;
     mainProgram = if withGUI then "mkvtoolnix-gui" else "mkvtoolnix";
     maintainers = with lib.maintainers; [
-      codyopel
       rnhmjoj
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/op/openjpeg/package.nix b/pkgs/by-name/op/openjpeg/package.nix
index 8d4ca00ca6df..bce784c942d7 100644
--- a/pkgs/by-name/op/openjpeg/package.nix
+++ b/pkgs/by-name/op/openjpeg/package.nix
@@ -116,7 +116,7 @@ stdenv.mkDerivation rec {
     description = "Open-source JPEG 2000 codec written in C language";
     homepage = "https://www.openjpeg.org/";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ codyopel ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
     changelog = "https://github.com/uclouvain/openjpeg/blob/v${version}/CHANGELOG.md";
   };
diff --git a/pkgs/by-name/rt/rtmpdump/package.nix b/pkgs/by-name/rt/rtmpdump/package.nix
index a8687b2d838d..b84a0f644b31 100644
--- a/pkgs/by-name/rt/rtmpdump/package.nix
+++ b/pkgs/by-name/rt/rtmpdump/package.nix
@@ -56,6 +56,6 @@ stdenv.mkDerivation {
     homepage = "https://rtmpdump.mplayerhq.hu/";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ codyopel ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/rt/rtorrent/package.nix b/pkgs/by-name/rt/rtorrent/package.nix
index 40b81c5d32e4..a1b9407e2a6f 100644
--- a/pkgs/by-name/rt/rtorrent/package.nix
+++ b/pkgs/by-name/rt/rtorrent/package.nix
@@ -81,7 +81,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     mainProgram = "rtorrent";
     maintainers = with lib.maintainers; [
-      codyopel
       thiagokokada
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/sa/sakura/package.nix b/pkgs/by-name/sa/sakura/package.nix
index 6b1f56587b2b..61e99b14bb43 100644
--- a/pkgs/by-name/sa/sakura/package.nix
+++ b/pkgs/by-name/sa/sakura/package.nix
@@ -67,8 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
       options. No more no less.
     '';
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [
-      codyopel
+    maintainers = [
     ];
     platforms = lib.platforms.linux;
     mainProgram = "sakura";
diff --git a/pkgs/by-name/sa/sassc/package.nix b/pkgs/by-name/sa/sassc/package.nix
index 42ce1fc188d5..ee72d5670534 100644
--- a/pkgs/by-name/sa/sassc/package.nix
+++ b/pkgs/by-name/sa/sassc/package.nix
@@ -33,7 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.mit;
     mainProgram = "sassc";
     maintainers = with lib.maintainers; [
-      codyopel
       pjones
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/v4/v4l-utils/package.nix b/pkgs/by-name/v4/v4l-utils/package.nix
index 06c7db58d0f5..774c4be3784b 100644
--- a/pkgs/by-name/v4/v4l-utils/package.nix
+++ b/pkgs/by-name/v4/v4l-utils/package.nix
@@ -129,7 +129,6 @@ stdenv.mkDerivation (finalAttrs: {
       gpl2Plus
     ];
     maintainers = with lib.maintainers; [
-      codyopel
       yarny
     ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/wa/wavpack/package.nix b/pkgs/by-name/wa/wavpack/package.nix
index 34f776249442..fc23d24625a1 100644
--- a/pkgs/by-name/wa/wavpack/package.nix
+++ b/pkgs/by-name/wa/wavpack/package.nix
@@ -41,6 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/dbry/WavPack/releases/tag/${finalAttrs.version}";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ codyopel ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/x2/x265/package.nix b/pkgs/by-name/x2/x265/package.nix
index 08cd86aaac54..9edaa146ad44 100644
--- a/pkgs/by-name/x2/x265/package.nix
+++ b/pkgs/by-name/x2/x265/package.nix
@@ -209,7 +209,7 @@ stdenv.mkDerivation (finalAttrs: {
       lib.strings.replaceStrings [ "." ] [ "-" ] finalAttrs.version
     }";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ codyopel ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/xa/xavs/package.nix b/pkgs/by-name/xa/xavs/package.nix
index 0d0f52dea1e1..28e2766902ea 100644
--- a/pkgs/by-name/xa/xavs/package.nix
+++ b/pkgs/by-name/xa/xavs/package.nix
@@ -49,6 +49,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://xavs.sourceforge.net/";
     license = lib.licenses.lgpl2;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ codyopel ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/xv/xvidcore/package.nix b/pkgs/by-name/xv/xvidcore/package.nix
index 05711bf2e003..622b9e4b6714 100644
--- a/pkgs/by-name/xv/xvidcore/package.nix
+++ b/pkgs/by-name/xv/xvidcore/package.nix
@@ -74,7 +74,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://www.xvid.com/";
     license = lib.licenses.gpl2;
     maintainers = with lib.maintainers; [
-      codyopel
       lovek323
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/development/libraries/celt/generic.nix b/pkgs/development/libraries/celt/generic.nix
index 86d3d4987b6b..6bfd35160632 100644
--- a/pkgs/development/libraries/celt/generic.nix
+++ b/pkgs/development/libraries/celt/generic.nix
@@ -33,7 +33,6 @@ stdenv.mkDerivation {
     homepage = "https://gitlab.xiph.org/xiph/celt"; # http://www.celt-codec.org/ is gone
     license = lib.licenses.bsd2;
     maintainers = with lib.maintainers; [
-      codyopel
       raskin
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/development/libraries/libinput/default.nix b/pkgs/development/libraries/libinput/default.nix
index 23abc5eff6f4..2d474b660a1d 100644
--- a/pkgs/development/libraries/libinput/default.nix
+++ b/pkgs/development/libraries/libinput/default.nix
@@ -153,7 +153,7 @@ stdenv.mkDerivation rec {
     homepage = "https://www.freedesktop.org/wiki/Software/libinput/";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ codyopel ];
+    maintainers = [ ];
     teams = [ lib.teams.freedesktop ];
     changelog = "https://gitlab.freedesktop.org/libinput/libinput/-/releases/${version}";
     badPlatforms = [
diff --git a/pkgs/development/libraries/vid-stab/default.nix b/pkgs/development/libraries/vid-stab/default.nix
index f6cef4c4a7d1..45572f8ee12b 100644
--- a/pkgs/development/libraries/vid-stab/default.nix
+++ b/pkgs/development/libraries/vid-stab/default.nix
@@ -33,7 +33,7 @@ stdenv.mkDerivation {
     description = "Video stabilization library";
     homepage = "http://public.hronopik.de/vid.stab/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ codyopel ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/development/libraries/wayland/default.nix b/pkgs/development/libraries/wayland/default.nix
index d01307962b0b..ae052da63084 100644
--- a/pkgs/development/libraries/wayland/default.nix
+++ b/pkgs/development/libraries/wayland/default.nix
@@ -110,7 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
     # requires more work: https://gitlab.freedesktop.org/wayland/wayland/-/merge_requests/481
     badPlatforms = lib.platforms.darwin;
     maintainers = with lib.maintainers; [
-      codyopel
       qyliss
     ];
     pkgConfigModules = [
diff --git a/pkgs/os-specific/linux/v86d/default.nix b/pkgs/os-specific/linux/v86d/default.nix
index eb80c0d9cdb7..266d73185422 100644
--- a/pkgs/os-specific/linux/v86d/default.nix
+++ b/pkgs/os-specific/linux/v86d/default.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation {
     mainProgram = "v86d";
     homepage = "https://github.com/mjanusz/v86d";
     license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ codyopel ];
+    maintainers = [ ];
     platforms = [
       "i686-linux"
       "x86_64-linux"
