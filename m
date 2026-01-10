From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/16] xorg/generate-tarball: remove moved packages
Date: Sat, 10 Jan 2026 11:10:29 +0000
Message-ID: <478700.patch.475577cf2b0b@nixpkgs.nixlore.dev>
In-Reply-To: <478700@nixpkgs.nixlore.dev>
References: <478700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478700/commits/475577cf2b0b15f2727eb34cd3dbe8a808ace8ea
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../x11/xorg/generate-expr-from-tarballs.pl   | 27 -------------------
 1 file changed, 27 deletions(-)

diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index da4e061be95c..5c218aa098d0 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -37,7 +37,6 @@ $pcMap{"GL"} = "libGL";
 $pcMap{"gbm"} = "libgbm";
 $pcMap{"hwdata"} = "hwdata";
 $pcMap{"dmx"} = "libdmx";
-$pcMap{"fontenc"} = "libfontenc";
 $pcMap{"fontutil"} = "fontutil";
 $pcMap{"ice"} = "libICE";
 $pcMap{"libfs"} = "libFS";
@@ -333,10 +332,6 @@ print OUT <<EOF;
 # THIS IS A GENERATED FILE.  DO NOT EDIT!
 {
   lib,
-  appres,
-  bdftopcf,
-  bitmap,
-  editres,
   font-adobe-100dpi,
   font-adobe-75dpi,
   font-adobe-utopia-100dpi,
@@ -371,20 +366,12 @@ print OUT <<EOF;
   font-screen-cyrillic,
   font-sony-misc,
   font-sun-misc,
-  fonttosfnt,
   font-util,
   font-winitzki-cyrillic,
   font-xfree86-type1,
-  gccmakedep,
-  iceauth,
-  ico,
-  imake,
   libapplewm,
-  libdmx,
-  libfontenc,
   libfs,
   libice,
-  libpciaccess,
   libpthread-stubs,
   libsm,
   libwindowswm,
@@ -430,7 +417,6 @@ print OUT <<EOF;
   libxxf86vm,
   listres,
   lndir,
-  luit,
   makedepend,
   mkfontscale,
   oclock,
@@ -546,25 +532,12 @@ print OUT <<EOF;
 self: with self; {
 
   inherit
-    appres
-    bdftopcf
-    bitmap
-    editres
-    fonttosfnt
-    gccmakedep
-    iceauth
-    ico
-    imake
-    libdmx
-    libfontenc
-    libpciaccess
     libxcb
     libxcvt
     libxkbfile
     libxshmfence
     listres
     lndir
-    luit
     makedepend
     mkfontscale
     oclock
