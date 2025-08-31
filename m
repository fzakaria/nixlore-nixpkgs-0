From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop ehmry
Date: Sun, 31 Aug 2025 14:54:32 +0000
Message-ID: <438936.patch.f09f724ef8cf@nixpkgs.nixlore.dev>
In-Reply-To: <438936@nixpkgs.nixlore.dev>
References: <438936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438936/commits/f09f724ef8cfb4d34bbb2fdab63dd4fdff20db85
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This user is blocked since May 2025, thus can't maintain any packages
anymore.
---
 maintainers/maintainer-list.nix                             | 6 ------
 maintainers/team-list.nix                                   | 1 -
 nixos/modules/programs/nncp.nix                             | 2 --
 nixos/modules/services/network-filesystems/eris-server.nix  | 2 --
 nixos/modules/services/network-filesystems/rsyncd.nix       | 2 --
 nixos/modules/services/networking/yggdrasil.nix             | 1 -
 nixos/tests/ccache.nix                                      | 3 ---
 nixos/tests/cjdns.nix                                       | 3 ---
 nixos/tests/eris-server.nix                                 | 1 -
 nixos/tests/molly-brown.nix                                 | 3 ---
 nixos/tests/rsyncd.nix                                      | 1 -
 pkgs/applications/misc/confclerk/default.nix                | 1 -
 pkgs/applications/misc/elf-dissector/default.nix            | 1 -
 pkgs/applications/networking/browsers/av-98/default.nix     | 1 -
 pkgs/applications/networking/browsers/kristall/default.nix  | 1 -
 pkgs/applications/search/recoll/default.nix                 | 1 -
 pkgs/by-name/al/alephone/package.nix                        | 1 -
 pkgs/by-name/ba/balls/package.nix                           | 1 -
 pkgs/by-name/ba/baresip/package.nix                         | 1 -
 pkgs/by-name/ba/base45/package.nix                          | 1 -
 pkgs/by-name/bo/bombadillo/package.nix                      | 1 -
 pkgs/by-name/bu/butt/package.nix                            | 1 -
 pkgs/by-name/c2/c2nim/package.nix                           | 1 -
 pkgs/by-name/cj/cjdns/package.nix                           | 1 -
 pkgs/by-name/co/collapseos-cvm/package.nix                  | 1 -
 pkgs/by-name/di/didder/package.nix                          | 1 -
 pkgs/by-name/dn/dnslink-std-go/package.nix                  | 1 -
 pkgs/by-name/ea/eaglemode/package.nix                       | 1 -
 pkgs/by-name/er/eris-go/package.nix                         | 1 -
 pkgs/by-name/er/eriscmd/package.nix                         | 1 -
 pkgs/by-name/er/erofs-utils/package.nix                     | 1 -
 pkgs/by-name/eu/eurofurence/package.nix                     | 1 -
 pkgs/by-name/f2/f2fs-tools/package.nix                      | 1 -
 pkgs/by-name/fi/figlet/package.nix                          | 1 -
 pkgs/by-name/fj/fjo/package.nix                             | 1 -
 pkgs/by-name/ge/getdns/package.nix                          | 1 -
 pkgs/by-name/gn/gnaural/package.nix                         | 1 -
 pkgs/by-name/gn/gnubg/package.nix                           | 1 -
 pkgs/by-name/gp/gptfdisk/package.nix                        | 1 -
 pkgs/by-name/gu/gubbi-font/package.nix                      | 1 -
 pkgs/by-name/hd/hdapsd/package.nix                          | 1 -
 pkgs/by-name/hj/hjson-go/package.nix                        | 1 -
 pkgs/by-name/ho/hottext/package.nix                         | 1 -
 pkgs/by-name/li/libdiscid/package.nix                       | 1 -
 pkgs/by-name/li/libogg/package.nix                          | 1 -
 pkgs/by-name/li/libtoxcore/package.nix                      | 1 -
 pkgs/by-name/li/libvorbis/package.nix                       | 1 -
 pkgs/by-name/lo/loudgain/package.nix                        | 1 -
 pkgs/by-name/lz/lziprecover/package.nix                     | 1 -
 pkgs/by-name/lz/lzlib/package.nix                           | 1 -
 pkgs/by-name/ma/ma/package.nix                              | 1 -
 pkgs/by-name/ma/maiko/package.nix                           | 1 -
 pkgs/by-name/ma/makebootfat/package.nix                     | 1 -
 pkgs/by-name/ma/mawk/package.nix                            | 1 -
 pkgs/by-name/mb/mbuffer/package.nix                         | 1 -
 pkgs/by-name/mi/min/package.nix                             | 1 -
 pkgs/by-name/mo/molly-brown/package.nix                     | 1 -
 pkgs/by-name/mo/mosdepth/package.nix                        | 1 -
 pkgs/by-name/na/navilu-font/package.nix                     | 1 -
 pkgs/by-name/nc/ncdc/package.nix                            | 1 -
 pkgs/by-name/ni/nim-unwrapped-2_2/package.nix               | 1 -
 pkgs/by-name/ni/nim_builder/package.nix                     | 1 -
 pkgs/by-name/ni/nim_lk/package.nix                          | 1 -
 pkgs/by-name/nn/nncp/package.nix                            | 1 -
 pkgs/by-name/pa/papeer/package.nix                          | 1 -
 pkgs/by-name/pc/pcapfix/package.nix                         | 1 -
 pkgs/by-name/ph/pharo/package.nix                           | 1 -
 pkgs/by-name/pl/plzip/package.nix                           | 1 -
 pkgs/by-name/pr/preserves-nim/package.nix                   | 1 -
 pkgs/by-name/pr/preserves-tools/package.nix                 | 1 -
 pkgs/by-name/pr/prevo-data/package.nix                      | 1 -
 pkgs/by-name/pr/prevo-tools/package.nix                     | 1 -
 pkgs/by-name/pr/prevo/package.nix                           | 1 -
 pkgs/by-name/ra/ratox/package.nix                           | 1 -
 pkgs/by-name/ra/raylib-games/package.nix                    | 1 -
 pkgs/by-name/sh/shapelib/package.nix                        | 1 -
 pkgs/by-name/so/sockdump/package.nix                        | 1 -
 pkgs/by-name/so/solo5/package.nix                           | 1 -
 pkgs/by-name/sp/splat/package.nix                           | 1 -
 pkgs/by-name/sy/syndicate-server/package.nix                | 1 -
 pkgs/by-name/sy/syndicate_utils/package.nix                 | 1 -
 pkgs/by-name/ta/tarlz/package.nix                           | 1 -
 pkgs/by-name/tk/tkrzw/package.nix                           | 1 -
 pkgs/by-name/to/toss/package.nix                            | 1 -
 pkgs/by-name/to/toxic/package.nix                           | 1 -
 pkgs/by-name/tr/transmission-remote-gtk/package.nix         | 1 -
 pkgs/by-name/tu/tup/package.nix                             | 1 -
 pkgs/by-name/ty/typodermic-free-fonts/package.nix           | 1 -
 pkgs/by-name/ty/typodermic-public-domain/package.nix        | 1 -
 pkgs/by-name/u9/u9fs/package.nix                            | 1 -
 pkgs/by-name/uh/uhub/package.nix                            | 1 -
 pkgs/by-name/un/unfonts-core/package.nix                    | 1 -
 pkgs/by-name/vi/vix/package.nix                             | 1 -
 pkgs/by-name/wi/windowlab/package.nix                       | 1 -
 pkgs/by-name/xa/xaos/package.nix                            | 1 -
 pkgs/by-name/xa/xastir/package.nix                          | 1 -
 pkgs/by-name/xc/xcruiser/package.nix                        | 1 -
 pkgs/by-name/yg/yggdrasil/package.nix                       | 1 -
 pkgs/by-name/yg/yggstack/package.nix                        | 1 -
 pkgs/by-name/ze/zerotierone/package.nix                     | 1 -
 pkgs/development/compilers/squeak/default.nix               | 1 -
 pkgs/development/ocaml-modules/diet/default.nix             | 1 -
 .../ocaml-modules/mirage-block-ramdisk/default.nix          | 1 -
 .../development/ocaml-modules/mirage-block-unix/default.nix | 1 -
 pkgs/development/python-modules/eris/default.nix            | 1 -
 .../discourse/plugins/discourse-oauth2-basic/default.nix    | 1 -
 pkgs/tools/audio/liquidsoap/full.nix                        | 1 -
 pkgs/tools/system/plan9port/default.nix                     | 1 -
 108 files changed, 122 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9a07f34cf265..8f4dc30b7145 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7306,12 +7306,6 @@
     githubId = 20847625;
     name = "Elizabeth Paź";
   };
-  ehmry = {
-    email = "ehmry@posteo.net";
-    github = "ehmry";
-    githubId = 537775;
-    name = "Emery Hemingway";
-  };
   eigengrau = {
     email = "seb@schattenkopie.de";
     name = "Sebastian Reuße";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index f48d99648269..06a83170abc4 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -346,7 +346,6 @@ with lib.maintainers;
   dhall = {
     members = [
       Gabriella439
-      ehmry
     ];
     scope = "Maintain Dhall and related packages.";
     shortName = "Dhall";
diff --git a/nixos/modules/programs/nncp.nix b/nixos/modules/programs/nncp.nix
index dfb4499a615f..66761c27152c 100644
--- a/nixos/modules/programs/nncp.nix
+++ b/nixos/modules/programs/nncp.nix
@@ -89,6 +89,4 @@ in
       '';
     };
   };
-
-  meta.maintainers = with lib.maintainers; [ ehmry ];
 }
diff --git a/nixos/modules/services/network-filesystems/eris-server.nix b/nixos/modules/services/network-filesystems/eris-server.nix
index 688222a114ff..5782d76f2661 100644
--- a/nixos/modules/services/network-filesystems/eris-server.nix
+++ b/nixos/modules/services/network-filesystems/eris-server.nix
@@ -123,6 +123,4 @@ in
             };
       };
   };
-
-  meta.maintainers = with lib.maintainers; [ ehmry ];
 }
diff --git a/nixos/modules/services/network-filesystems/rsyncd.nix b/nixos/modules/services/network-filesystems/rsyncd.nix
index 209e826c37c9..c3d81cb15302 100644
--- a/nixos/modules/services/network-filesystems/rsyncd.nix
+++ b/nixos/modules/services/network-filesystems/rsyncd.nix
@@ -141,8 +141,6 @@ in
 
   };
 
-  meta.maintainers = with lib.maintainers; [ ehmry ];
-
   # TODO: socket activated rsyncd
 
 }
diff --git a/nixos/modules/services/networking/yggdrasil.nix b/nixos/modules/services/networking/yggdrasil.nix
index b9227b6ab464..5d1ecd7f4797 100644
--- a/nixos/modules/services/networking/yggdrasil.nix
+++ b/nixos/modules/services/networking/yggdrasil.nix
@@ -264,7 +264,6 @@ in
     doc = ./yggdrasil.md;
     maintainers = with lib.maintainers; [
       gazally
-      ehmry
       nagy
     ];
   };
diff --git a/nixos/tests/ccache.nix b/nixos/tests/ccache.nix
index a32d2a1e06aa..e78081a4e5fc 100644
--- a/nixos/tests/ccache.nix
+++ b/nixos/tests/ccache.nix
@@ -2,9 +2,6 @@ import ./make-test-python.nix (
   { pkgs, ... }:
   {
     name = "ccache";
-    meta = with pkgs.lib.maintainers; {
-      maintainers = [ ehmry ];
-    };
 
     nodes.machine =
       { ... }:
diff --git a/nixos/tests/cjdns.nix b/nixos/tests/cjdns.nix
index 4bff3b15035f..52f91a8256e9 100644
--- a/nixos/tests/cjdns.nix
+++ b/nixos/tests/cjdns.nix
@@ -21,9 +21,6 @@ in
 { pkgs, ... }:
 {
   name = "cjdns";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ ehmry ];
-  };
 
   nodes = {
     # Alice finds peers over over ETHInterface.
diff --git a/nixos/tests/eris-server.nix b/nixos/tests/eris-server.nix
index 55d02c1a9803..a87e5cad3400 100644
--- a/nixos/tests/eris-server.nix
+++ b/nixos/tests/eris-server.nix
@@ -1,7 +1,6 @@
 { pkgs, lib, ... }:
 {
   name = "eris-server";
-  meta.maintainers = with lib.maintainers; [ ehmry ];
 
   nodes.server = {
     environment.systemPackages = [
diff --git a/nixos/tests/molly-brown.nix b/nixos/tests/molly-brown.nix
index 56d969ae79bf..0d1d59beb874 100644
--- a/nixos/tests/molly-brown.nix
+++ b/nixos/tests/molly-brown.nix
@@ -6,9 +6,6 @@ in
 {
 
   name = "molly-brown";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ ehmry ];
-  };
 
   nodes = {
 
diff --git a/nixos/tests/rsyncd.nix b/nixos/tests/rsyncd.nix
index 3ccf22c2132b..6fe658058389 100644
--- a/nixos/tests/rsyncd.nix
+++ b/nixos/tests/rsyncd.nix
@@ -1,7 +1,6 @@
 { pkgs, ... }:
 {
   name = "rsyncd";
-  meta.maintainers = with pkgs.lib.maintainers; [ ehmry ];
 
   nodes =
     let
diff --git a/pkgs/applications/misc/confclerk/default.nix b/pkgs/applications/misc/confclerk/default.nix
index 0d7a4131e6fe..db5b552b6451 100644
--- a/pkgs/applications/misc/confclerk/default.nix
+++ b/pkgs/applications/misc/confclerk/default.nix
@@ -28,7 +28,6 @@ mkDerivation rec {
     mainProgram = "confclerk";
     homepage = "http://www.toastfreeware.priv.at/confclerk";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ ehmry ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/applications/misc/elf-dissector/default.nix b/pkgs/applications/misc/elf-dissector/default.nix
index 205defcfb693..96df768f8380 100644
--- a/pkgs/applications/misc/elf-dissector/default.nix
+++ b/pkgs/applications/misc/elf-dissector/default.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation {
     description = "Tools for inspecting, analyzing and optimizing ELF files";
     license = licenses.gpl2;
     maintainers = with maintainers; [
-      ehmry
       philiptaron
     ];
   };
diff --git a/pkgs/applications/networking/browsers/av-98/default.nix b/pkgs/applications/networking/browsers/av-98/default.nix
index 53f3ca0ab129..a4fe248efef3 100644
--- a/pkgs/applications/networking/browsers/av-98/default.nix
+++ b/pkgs/applications/networking/browsers/av-98/default.nix
@@ -28,7 +28,6 @@ python3Packages.buildPythonApplication {
     description = "Experimental console client for the Gemini protocol";
     mainProgram = "av98";
     license = licenses.bsd2;
-    maintainers = with maintainers; [ ehmry ];
 
     broken = true;
   };
diff --git a/pkgs/applications/networking/browsers/kristall/default.nix b/pkgs/applications/networking/browsers/kristall/default.nix
index ac6ac96c3fae..2e2c1cdea95b 100644
--- a/pkgs/applications/networking/browsers/kristall/default.nix
+++ b/pkgs/applications/networking/browsers/kristall/default.nix
@@ -51,7 +51,6 @@ stdenv.mkDerivation rec {
     description = "Graphical small-internet client, supports gemini, http, https, gopher, finger";
     mainProgram = "kristall";
     homepage = "https://random-projects.net/projects/kristall.gemini";
-    maintainers = with maintainers; [ ehmry ];
     license = licenses.gpl3Only;
     inherit (qtmultimedia.meta) platforms;
   };
diff --git a/pkgs/applications/search/recoll/default.nix b/pkgs/applications/search/recoll/default.nix
index 8e15a73a6757..449cf252c452 100644
--- a/pkgs/applications/search/recoll/default.nix
+++ b/pkgs/applications/search/recoll/default.nix
@@ -209,7 +209,6 @@ mkDerivation rec {
     platforms = platforms.unix;
     maintainers = with maintainers; [
       jcumming
-      ehmry
     ];
 
     # `Makefile.am` assumes the ability to run the hostPlatform's python binary at build time
diff --git a/pkgs/by-name/al/alephone/package.nix b/pkgs/by-name/al/alephone/package.nix
index 110be7dfb561..feab326ee464 100644
--- a/pkgs/by-name/al/alephone/package.nix
+++ b/pkgs/by-name/al/alephone/package.nix
@@ -99,7 +99,6 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "alephone";
     homepage = "https://alephone.lhowon.org/";
     license = [ lib.licenses.gpl3 ];
-    maintainers = with lib.maintainers; [ ehmry ];
     platforms = lib.platforms.linux;
   };
 
diff --git a/pkgs/by-name/ba/balls/package.nix b/pkgs/by-name/ba/balls/package.nix
index 60474f602224..915a03e72b67 100644
--- a/pkgs/by-name/ba/balls/package.nix
+++ b/pkgs/by-name/ba/balls/package.nix
@@ -51,6 +51,5 @@ buildNimPackage (finalAttrs: {
     mainProgram = "balls";
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ ehmry ];
   };
 })
diff --git a/pkgs/by-name/ba/baresip/package.nix b/pkgs/by-name/ba/baresip/package.nix
index 2065164936f4..2186b9a4fdd0 100644
--- a/pkgs/by-name/ba/baresip/package.nix
+++ b/pkgs/by-name/ba/baresip/package.nix
@@ -185,7 +185,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/baresip/baresip";
     maintainers = with lib.maintainers; [
       raskin
-      ehmry
       rnhmjoj
     ];
     mainProgram = "baresip";
diff --git a/pkgs/by-name/ba/base45/package.nix b/pkgs/by-name/ba/base45/package.nix
index 926f49912598..265bb9578e4c 100644
--- a/pkgs/by-name/ba/base45/package.nix
+++ b/pkgs/by-name/ba/base45/package.nix
@@ -17,6 +17,5 @@ buildNimPackage (finalAttrs: {
     description = "Base45 library for Nim";
     license = lib.licenses.unlicense;
     mainProgram = "base45";
-    maintainers = with lib.maintainers; [ ehmry ];
   };
 })
diff --git a/pkgs/by-name/bo/bombadillo/package.nix b/pkgs/by-name/bo/bombadillo/package.nix
index 74ae65823939..a601fce10ee5 100644
--- a/pkgs/by-name/bo/bombadillo/package.nix
+++ b/pkgs/by-name/bo/bombadillo/package.nix
@@ -33,6 +33,5 @@ buildGoModule rec {
     mainProgram = "bombadillo";
     homepage = "https://bombadillo.colorfield.space/";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ ehmry ];
   };
 }
diff --git a/pkgs/by-name/bu/butt/package.nix b/pkgs/by-name/bu/butt/package.nix
index 7dfe200f6354..53dc3e89440e 100644
--- a/pkgs/by-name/bu/butt/package.nix
+++ b/pkgs/by-name/bu/butt/package.nix
@@ -71,7 +71,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Easy to use, multi OS streaming tool";
     homepage = "https://danielnoethen.de/butt/";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ ehmry ];
     mainProgram = "butt";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/c2/c2nim/package.nix b/pkgs/by-name/c2/c2nim/package.nix
index 7aeee7f65058..b16870fab334 100644
--- a/pkgs/by-name/c2/c2nim/package.nix
+++ b/pkgs/by-name/c2/c2nim/package.nix
@@ -17,6 +17,5 @@ buildNimPackage (finalAttrs: {
     description = "Tool to translate Ansi C code to Nim";
     mainProgram = "c2nim";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.ehmry ];
   };
 })
diff --git a/pkgs/by-name/cj/cjdns/package.nix b/pkgs/by-name/cj/cjdns/package.nix
index 34199ed5b181..b52a910f59da 100644
--- a/pkgs/by-name/cj/cjdns/package.nix
+++ b/pkgs/by-name/cj/cjdns/package.nix
@@ -84,7 +84,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://github.com/cjdelisle/cjdns";
     description = "Encrypted networking for regular people";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ehmry ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
 }
diff --git a/pkgs/by-name/co/collapseos-cvm/package.nix b/pkgs/by-name/co/collapseos-cvm/package.nix
index 3d5a89de1744..ce97d00ab9d2 100644
--- a/pkgs/by-name/co/collapseos-cvm/package.nix
+++ b/pkgs/by-name/co/collapseos-cvm/package.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation rec {
     downloadPage = "http://collapseos.org/files/";
     homepage = "http://collapseos.org/";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ehmry ];
     mainProgram = "cos-serial";
   };
 }
diff --git a/pkgs/by-name/di/didder/package.nix b/pkgs/by-name/di/didder/package.nix
index 011fd3d662ab..af4a73f9f326 100644
--- a/pkgs/by-name/di/didder/package.nix
+++ b/pkgs/by-name/di/didder/package.nix
@@ -32,7 +32,6 @@ buildGoModule rec {
   meta = src.meta // {
     description = "Extensive, fast, and accurate command-line image dithering tool";
     license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ ehmry ];
     mainProgram = "didder";
   };
 }
diff --git a/pkgs/by-name/dn/dnslink-std-go/package.nix b/pkgs/by-name/dn/dnslink-std-go/package.nix
index 54a79a5a867f..49c841aff9a0 100644
--- a/pkgs/by-name/dn/dnslink-std-go/package.nix
+++ b/pkgs/by-name/dn/dnslink-std-go/package.nix
@@ -21,6 +21,5 @@ buildGoModule rec {
     homepage = "https://dnslink.org/";
     license = lib.licenses.mit;
     mainProgram = "dnslink";
-    maintainers = with lib.maintainers; [ ehmry ];
   };
 }
diff --git a/pkgs/by-name/ea/eaglemode/package.nix b/pkgs/by-name/ea/eaglemode/package.nix
index 17de44cc027e..9f240d0d3295 100644
--- a/pkgs/by-name/ea/eaglemode/package.nix
+++ b/pkgs/by-name/ea/eaglemode/package.nix
@@ -142,7 +142,6 @@ stdenv.mkDerivation rec {
     license = licenses.gpl3;
     maintainers = with maintainers; [
       chuangzhu
-      ehmry
     ];
     platforms = platforms.linux;
   };
diff --git a/pkgs/by-name/er/eris-go/package.nix b/pkgs/by-name/er/eris-go/package.nix
index 10c1444b79ae..c0f833a94e8d 100644
--- a/pkgs/by-name/er/eris-go/package.nix
+++ b/pkgs/by-name/er/eris-go/package.nix
@@ -41,7 +41,6 @@ buildGoModule rec {
     description = "Implementation of ERIS for Go";
     homepage = "https://codeberg.org/eris/eris-go";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ehmry ];
     mainProgram = "eris-go";
   };
 }
diff --git a/pkgs/by-name/er/eriscmd/package.nix b/pkgs/by-name/er/eriscmd/package.nix
index 570260dcbd6b..bc3b2ff66ffe 100644
--- a/pkgs/by-name/er/eriscmd/package.nix
+++ b/pkgs/by-name/er/eriscmd/package.nix
@@ -35,7 +35,6 @@ buildNimPackage (
     meta = final.src.meta // {
       homepage = "https://codeberg.org/eris/nim-eris";
       license = lib.licenses.unlicense;
-      maintainers = with lib.maintainers; [ ehmry ];
       mainProgram = "eriscmd";
       badPlatforms = lib.platforms.darwin;
     };
diff --git a/pkgs/by-name/er/erofs-utils/package.nix b/pkgs/by-name/er/erofs-utils/package.nix
index 7cca8736c35d..b9433a125d59 100644
--- a/pkgs/by-name/er/erofs-utils/package.nix
+++ b/pkgs/by-name/er/erofs-utils/package.nix
@@ -63,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://git.kernel.org/pub/scm/linux/kernel/git/xiang/erofs-utils.git/tree/ChangeLog?h=v${finalAttrs.version}";
     license = with lib.licenses; [ gpl2Plus ];
     maintainers = with lib.maintainers; [
-      ehmry
       nikstur
       jmbaur
     ];
diff --git a/pkgs/by-name/eu/eurofurence/package.nix b/pkgs/by-name/eu/eurofurence/package.nix
index 94e21df43a62..aa341e70a9ba 100644
--- a/pkgs/by-name/eu/eurofurence/package.nix
+++ b/pkgs/by-name/eu/eurofurence/package.nix
@@ -55,7 +55,6 @@ stdenvNoCC.mkDerivation {
   meta = {
     homepage = "https://web.archive.org/web/20200131023120/http://eurofurence.net/eurofurence.html";
     description = "Family of geometric rounded sans serif fonts";
-    maintainers = with lib.maintainers; [ ehmry ];
     license = lib.licenses.free;
   };
 }
diff --git a/pkgs/by-name/f2/f2fs-tools/package.nix b/pkgs/by-name/f2/f2fs-tools/package.nix
index 7426211f2914..2cd29afd8782 100644
--- a/pkgs/by-name/f2/f2fs-tools/package.nix
+++ b/pkgs/by-name/f2/f2fs-tools/package.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
-      ehmry
       jagajaga
     ];
   };
diff --git a/pkgs/by-name/fi/figlet/package.nix b/pkgs/by-name/fi/figlet/package.nix
index edc900d718b1..f50a128894d4 100644
--- a/pkgs/by-name/fi/figlet/package.nix
+++ b/pkgs/by-name/fi/figlet/package.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Program for making large letters out of ordinary text";
     homepage = "http://www.figlet.org/";
     license = lib.licenses.afl21;
-    maintainers = with lib.maintainers; [ ehmry ];
     platforms = lib.platforms.unix;
     mainProgram = "figlet";
   };
diff --git a/pkgs/by-name/fj/fjo/package.nix b/pkgs/by-name/fj/fjo/package.nix
index 4d4ac652a85e..6d73be045dce 100644
--- a/pkgs/by-name/fj/fjo/package.nix
+++ b/pkgs/by-name/fj/fjo/package.nix
@@ -29,7 +29,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://codeberg.org/VoiDD/fjo";
     license = lib.licenses.agpl3Only;
     mainProgram = "berg";
-    maintainers = with lib.maintainers; [ ehmry ];
     broken = stdenv.hostPlatform.isDarwin;
   };
 }
diff --git a/pkgs/by-name/ge/getdns/package.nix b/pkgs/by-name/ge/getdns/package.nix
index 71395863b39a..d4f7d87de6ea 100644
--- a/pkgs/by-name/ge/getdns/package.nix
+++ b/pkgs/by-name/ge/getdns/package.nix
@@ -66,7 +66,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://getdnsapi.net";
     maintainers = with lib.maintainers; [
       leenaars
-      ehmry
     ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/gn/gnaural/package.nix b/pkgs/by-name/gn/gnaural/package.nix
index 1463ff0b9576..918f0d770d25 100644
--- a/pkgs/by-name/gn/gnaural/package.nix
+++ b/pkgs/by-name/gn/gnaural/package.nix
@@ -44,7 +44,6 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Programmable auditory binaural-beat synthesizer";
     homepage = "https://gnaural.sourceforge.net/";
-    maintainers = with maintainers; [ ehmry ];
     license = with licenses; [ gpl2Only ];
     mainProgram = "gnaural";
   };
diff --git a/pkgs/by-name/gn/gnubg/package.nix b/pkgs/by-name/gn/gnubg/package.nix
index 020f042546f1..d682af7778e4 100644
--- a/pkgs/by-name/gn/gnubg/package.nix
+++ b/pkgs/by-name/gn/gnubg/package.nix
@@ -59,7 +59,6 @@ stdenv.mkDerivation rec {
     description = "World class backgammon application";
     homepage = "https://www.gnu.org/software/gnubg/";
     license = licenses.gpl3;
-    maintainers = [ maintainers.ehmry ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/gp/gptfdisk/package.nix b/pkgs/by-name/gp/gptfdisk/package.nix
index e376f5fddb56..4fdecc41a843 100644
--- a/pkgs/by-name/gp/gptfdisk/package.nix
+++ b/pkgs/by-name/gp/gptfdisk/package.nix
@@ -65,6 +65,5 @@ stdenv.mkDerivation rec {
     license = licenses.gpl2Plus;
     homepage = "https://www.rodsbooks.com/gdisk/";
     platforms = platforms.all;
-    maintainers = [ maintainers.ehmry ];
   };
 }
diff --git a/pkgs/by-name/gu/gubbi-font/package.nix b/pkgs/by-name/gu/gubbi-font/package.nix
index dbc5109a318e..c70e58cb75e0 100644
--- a/pkgs/by-name/gu/gubbi-font/package.nix
+++ b/pkgs/by-name/gu/gubbi-font/package.nix
@@ -29,6 +29,5 @@ stdenv.mkDerivation rec {
     description = "Kannada font";
     license = licenses.gpl3Plus;
     platforms = platforms.all;
-    maintainers = with maintainers; [ ehmry ];
   };
 }
diff --git a/pkgs/by-name/hd/hdapsd/package.nix b/pkgs/by-name/hd/hdapsd/package.nix
index 2783c2ddaf0f..36f95a56bed3 100644
--- a/pkgs/by-name/hd/hdapsd/package.nix
+++ b/pkgs/by-name/hd/hdapsd/package.nix
@@ -28,6 +28,5 @@ stdenv.mkDerivation rec {
     homepage = "http://hdaps.sf.net/";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = [ maintainers.ehmry ];
   };
 }
diff --git a/pkgs/by-name/hj/hjson-go/package.nix b/pkgs/by-name/hj/hjson-go/package.nix
index 5c76699faba8..1cc06abd4f47 100644
--- a/pkgs/by-name/hj/hjson-go/package.nix
+++ b/pkgs/by-name/hj/hjson-go/package.nix
@@ -26,7 +26,6 @@ buildGoModule rec {
     description = "Utility to convert JSON to and from HJSON";
     homepage = "https://hjson.github.io/";
     changelog = "https://github.com/hjson/hjson-go/releases/tag/v${version}";
-    maintainers = with lib.maintainers; [ ehmry ];
     license = lib.licenses.mit;
     mainProgram = "hjson-cli";
   };
diff --git a/pkgs/by-name/ho/hottext/package.nix b/pkgs/by-name/ho/hottext/package.nix
index 7bdcaa578201..02851dfb4af1 100644
--- a/pkgs/by-name/ho/hottext/package.nix
+++ b/pkgs/by-name/ho/hottext/package.nix
@@ -37,7 +37,6 @@ buildNimPackage (finalAttrs: {
     description = "Simple RSVP speed-reading utility";
     license = lib.licenses.unlicense;
     homepage = "https://git.sr.ht/~ehmry/hottext";
-    maintainers = with lib.maintainers; [ ehmry ];
     mainProgram = "hottext";
   };
 })
diff --git a/pkgs/by-name/li/libdiscid/package.nix b/pkgs/by-name/li/libdiscid/package.nix
index d3fca599aa51..689b72e8aa33 100644
--- a/pkgs/by-name/li/libdiscid/package.nix
+++ b/pkgs/by-name/li/libdiscid/package.nix
@@ -30,7 +30,6 @@ stdenv.mkDerivation (finalAttrs: {
   meta = with lib; {
     description = "C library for creating MusicBrainz DiscIDs from audio CDs";
     homepage = "https://musicbrainz.org/doc/libdiscid";
-    maintainers = with maintainers; [ ehmry ];
     license = licenses.lgpl21;
     platforms = platforms.all;
   };
diff --git a/pkgs/by-name/li/libogg/package.nix b/pkgs/by-name/li/libogg/package.nix
index bdd0ba621967..59ed361398c8 100644
--- a/pkgs/by-name/li/libogg/package.nix
+++ b/pkgs/by-name/li/libogg/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://xiph.org/ogg/";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ ehmry ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/li/libtoxcore/package.nix b/pkgs/by-name/li/libtoxcore/package.nix
index a24ea4588357..334d8e85b8c5 100644
--- a/pkgs/by-name/li/libtoxcore/package.nix
+++ b/pkgs/by-name/li/libtoxcore/package.nix
@@ -64,7 +64,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [
       peterhoeg
-      ehmry
     ];
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/li/libvorbis/package.nix b/pkgs/by-name/li/libvorbis/package.nix
index c5104cafc433..e3d74ba1260a 100644
--- a/pkgs/by-name/li/libvorbis/package.nix
+++ b/pkgs/by-name/li/libvorbis/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation rec {
     description = "Vorbis audio compression reference implementation";
     homepage = "https://xiph.org/vorbis/";
     license = licenses.bsd3;
-    maintainers = [ maintainers.ehmry ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/lo/loudgain/package.nix b/pkgs/by-name/lo/loudgain/package.nix
index 0a16ff5a706e..653440a5f11b 100644
--- a/pkgs/by-name/lo/loudgain/package.nix
+++ b/pkgs/by-name/lo/loudgain/package.nix
@@ -54,6 +54,5 @@ stdenv.mkDerivation rec {
 
   meta = src.meta // {
     license = lib.licenses.free;
-    maintainers = with lib.maintainers; [ ehmry ];
   };
 }
diff --git a/pkgs/by-name/lz/lziprecover/package.nix b/pkgs/by-name/lz/lziprecover/package.nix
index bc9b3248e2c0..af7c2a948b35 100644
--- a/pkgs/by-name/lz/lziprecover/package.nix
+++ b/pkgs/by-name/lz/lziprecover/package.nix
@@ -33,7 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
       vlaci
-      ehmry
     ];
     platforms = lib.platforms.all;
     mainProgram = "lziprecover";
diff --git a/pkgs/by-name/lz/lzlib/package.nix b/pkgs/by-name/lz/lzlib/package.nix
index 18ca21fdc8da..3285e843b7b6 100644
--- a/pkgs/by-name/lz/lzlib/package.nix
+++ b/pkgs/by-name/lz/lzlib/package.nix
@@ -42,6 +42,5 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Data compression library providing in-memory LZMA compression and decompression functions, including integrity checking of the decompressed data";
     license = lib.licenses.bsd2;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ ehmry ];
   };
 })
diff --git a/pkgs/by-name/ma/ma/package.nix b/pkgs/by-name/ma/ma/package.nix
index aeea3928ebe1..738b6efc091b 100644
--- a/pkgs/by-name/ma/ma/package.nix
+++ b/pkgs/by-name/ma/ma/package.nix
@@ -43,7 +43,6 @@ stdenv.mkDerivation {
     description = "Minimalistic variant of the Acme editor";
     homepage = "http://call-with-current-continuation.org/ma/ma.html";
     mainProgram = "ma";
-    maintainers = with lib.maintainers; [ ehmry ];
     # Per the README:
     # > All of MA's source code is hereby placed in the public domain
     license = lib.licenses.publicDomain;
diff --git a/pkgs/by-name/ma/maiko/package.nix b/pkgs/by-name/ma/maiko/package.nix
index 94ec3953d72d..831dde3c7a5f 100644
--- a/pkgs/by-name/ma/maiko/package.nix
+++ b/pkgs/by-name/ma/maiko/package.nix
@@ -32,7 +32,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://interlisp.org/";
     changelog = "https://github.com/Interlisp/maiko/releases";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ehmry ];
     inherit (xorg.libX11.meta) platforms;
   };
 })
diff --git a/pkgs/by-name/ma/makebootfat/package.nix b/pkgs/by-name/ma/makebootfat/package.nix
index a4aeb138ab27..167a18ed3929 100644
--- a/pkgs/by-name/ma/makebootfat/package.nix
+++ b/pkgs/by-name/ma/makebootfat/package.nix
@@ -17,7 +17,6 @@ stdenv.mkDerivation rec {
     description = "Create bootable USB disks using the FAT filesystem and syslinux";
     homepage = "http://advancemame.sourceforge.net/boot-readme.html";
     license = licenses.gpl2Plus;
-    maintainers = [ maintainers.ehmry ];
     platforms = platforms.linux;
     mainProgram = "makebootfat";
   };
diff --git a/pkgs/by-name/ma/mawk/package.nix b/pkgs/by-name/ma/mawk/package.nix
index 482d6940c7c8..020435e7a420 100644
--- a/pkgs/by-name/ma/mawk/package.nix
+++ b/pkgs/by-name/ma/mawk/package.nix
@@ -38,7 +38,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Interpreter for the AWK Programming Language";
     license = lib.licenses.gpl2Only;
     mainProgram = "mawk";
-    maintainers = with lib.maintainers; [ ehmry ];
     platforms = lib.platforms.unix;
   };
 })
diff --git a/pkgs/by-name/mb/mbuffer/package.nix b/pkgs/by-name/mb/mbuffer/package.nix
index 3342c812ca25..eeffaae5fb52 100644
--- a/pkgs/by-name/mb/mbuffer/package.nix
+++ b/pkgs/by-name/mb/mbuffer/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Tool for buffering data streams with a large set of unique features";
     homepage = "https://www.maier-komor.de/mbuffer.html";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ehmry ];
     platforms = lib.platforms.linux; # Maybe other non-darwin Unix
     mainProgram = "mbuffer";
   };
diff --git a/pkgs/by-name/mi/min/package.nix b/pkgs/by-name/mi/min/package.nix
index 5897d391e42a..b9c1e02be666 100644
--- a/pkgs/by-name/mi/min/package.nix
+++ b/pkgs/by-name/mi/min/package.nix
@@ -39,7 +39,6 @@ buildNimPackage (finalAttrs: {
     changelog = "https://github.com/h3rald/min/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
     mainProgram = "min";
-    maintainers = with lib.maintainers; [ ehmry ];
   };
 
 })
diff --git a/pkgs/by-name/mo/molly-brown/package.nix b/pkgs/by-name/mo/molly-brown/package.nix
index 6e1770104d47..3fcdd2bacab7 100644
--- a/pkgs/by-name/mo/molly-brown/package.nix
+++ b/pkgs/by-name/mo/molly-brown/package.nix
@@ -28,7 +28,6 @@ buildGoModule {
     description = "Full-featured Gemini server";
     mainProgram = "molly-brown";
     homepage = "https://tildegit.org/solderpunk/molly-brown";
-    maintainers = with maintainers; [ ehmry ];
     license = licenses.bsd2;
   };
 }
diff --git a/pkgs/by-name/mo/mosdepth/package.nix b/pkgs/by-name/mo/mosdepth/package.nix
index 6a3d521c00a8..9c17f0d1510b 100644
--- a/pkgs/by-name/mo/mosdepth/package.nix
+++ b/pkgs/by-name/mo/mosdepth/package.nix
@@ -33,7 +33,6 @@ buildNimPackage (finalAttrs: {
     homepage = "https://github.com/brentp/mosdepth";
     maintainers = with maintainers; [
       jbedo
-      ehmry
     ];
     platforms = platforms.linux;
   };
diff --git a/pkgs/by-name/na/navilu-font/package.nix b/pkgs/by-name/na/navilu-font/package.nix
index 4d9ba79067e9..ebc79d5fd283 100644
--- a/pkgs/by-name/na/navilu-font/package.nix
+++ b/pkgs/by-name/na/navilu-font/package.nix
@@ -31,6 +31,5 @@ stdenvNoCC.mkDerivation rec {
       description = "Kannada handwriting font";
       license = licenses.gpl3Plus;
       platforms = platforms.all;
-      maintainers = with maintainers; [ ehmry ];
     };
 }
diff --git a/pkgs/by-name/nc/ncdc/package.nix b/pkgs/by-name/nc/ncdc/package.nix
index e5c3c4d8c082..b5d9f151ce28 100644
--- a/pkgs/by-name/nc/ncdc/package.nix
+++ b/pkgs/by-name/nc/ncdc/package.nix
@@ -48,7 +48,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Modern and lightweight direct connect client with a friendly ncurses interface";
     homepage = "https://dev.yorhel.nl/ncdc";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ehmry ];
     mainProgram = "ncdc";
   };
 })
diff --git a/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix b/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
index eeed61094494..b3bfa71a0a38 100644
--- a/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
+++ b/pkgs/by-name/ni/nim-unwrapped-2_2/package.nix
@@ -177,7 +177,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = licenses.mit;
     mainProgram = "nim";
     maintainers = with maintainers; [
-      ehmry
       eveeifyeve
     ];
   };
diff --git a/pkgs/by-name/ni/nim_builder/package.nix b/pkgs/by-name/ni/nim_builder/package.nix
index 017fe548aa58..2ee524e1501f 100644
--- a/pkgs/by-name/ni/nim_builder/package.nix
+++ b/pkgs/by-name/ni/nim_builder/package.nix
@@ -19,6 +19,5 @@ stdenv.mkDerivation {
   meta = {
     description = "Internal Nixpkgs utility for buildNimPackage";
     mainProgram = "nim_builder";
-    maintainers = [ lib.maintainers.ehmry ];
   };
 }
diff --git a/pkgs/by-name/ni/nim_lk/package.nix b/pkgs/by-name/ni/nim_lk/package.nix
index d4d80e83143c..99e921819f17 100644
--- a/pkgs/by-name/ni/nim_lk/package.nix
+++ b/pkgs/by-name/ni/nim_lk/package.nix
@@ -40,6 +40,5 @@ buildNimSbom (finalAttrs: {
     mainProgram = "nim_lk";
     license = lib.licenses.bsd3;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ ehmry ];
   };
 }) ./sbom.json
diff --git a/pkgs/by-name/nn/nncp/package.nix b/pkgs/by-name/nn/nncp/package.nix
index e02a4421dcd0..8860b501afe3 100644
--- a/pkgs/by-name/nn/nncp/package.nix
+++ b/pkgs/by-name/nn/nncp/package.nix
@@ -77,7 +77,6 @@ stdenv.mkDerivation (finalAttrs: {
       transmission exists.
     '';
     maintainers = with lib.maintainers; [
-      ehmry
       woffs
     ];
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/pa/papeer/package.nix b/pkgs/by-name/pa/papeer/package.nix
index 8c4183f5f37d..7140941b31d6 100644
--- a/pkgs/by-name/pa/papeer/package.nix
+++ b/pkgs/by-name/pa/papeer/package.nix
@@ -24,6 +24,5 @@ buildGoModule rec {
     mainProgram = "papeer";
     homepage = "https://papeer.tech/";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ ehmry ];
   };
 }
diff --git a/pkgs/by-name/pc/pcapfix/package.nix b/pkgs/by-name/pc/pcapfix/package.nix
index 9818b57125a1..a5eeb47023aa 100644
--- a/pkgs/by-name/pc/pcapfix/package.nix
+++ b/pkgs/by-name/pc/pcapfix/package.nix
@@ -19,7 +19,6 @@ stdenv.mkDerivation rec {
     homepage = "https://f00l.de/pcapfix/";
     description = "Repair your broken pcap and pcapng files";
     license = licenses.gpl3;
-    maintainers = [ maintainers.ehmry ];
     platforms = platforms.all;
     mainProgram = "pcapfix";
   };
diff --git a/pkgs/by-name/ph/pharo/package.nix b/pkgs/by-name/ph/pharo/package.nix
index b5ed2cb7b5c3..7ee7aed608ba 100644
--- a/pkgs/by-name/ph/pharo/package.nix
+++ b/pkgs/by-name/ph/pharo/package.nix
@@ -104,7 +104,6 @@ stdenv.mkDerivation (finalAttrs: {
       system, excellent dev tools, and maintained releases, Pharo is an
       attractive platform to build and deploy mission critical applications.
     '';
-    maintainers = with lib.maintainers; [ ehmry ];
     mainProgram = "pharo";
     platforms = lib.platforms.linux;
   };
diff --git a/pkgs/by-name/pl/plzip/package.nix b/pkgs/by-name/pl/plzip/package.nix
index ca1458bc1541..2c78db0facfc 100644
--- a/pkgs/by-name/pl/plzip/package.nix
+++ b/pkgs/by-name/pl/plzip/package.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [
       _360ied
-      ehmry
     ];
     mainProgram = "plzip";
   };
diff --git a/pkgs/by-name/pr/preserves-nim/package.nix b/pkgs/by-name/pr/preserves-nim/package.nix
index dd1f4f0319a6..93e9ebe0535e 100644
--- a/pkgs/by-name/pr/preserves-nim/package.nix
+++ b/pkgs/by-name/pr/preserves-nim/package.nix
@@ -30,6 +30,5 @@ buildNimSbom (finalAttrs: {
     description = "Utilities for working with Preserves documents and schemas";
     license = lib.licenses.unlicense;
     homepage = "https://git.syndicate-lang.org/ehmry/preserves-nim";
-    maintainers = with lib.maintainers; [ ehmry ];
   };
 }) ./sbom.json
diff --git a/pkgs/by-name/pr/preserves-tools/package.nix b/pkgs/by-name/pr/preserves-tools/package.nix
index a17afdcbad0c..9d0cab01237e 100644
--- a/pkgs/by-name/pr/preserves-tools/package.nix
+++ b/pkgs/by-name/pr/preserves-tools/package.nix
@@ -29,7 +29,6 @@ rustPlatform.buildRustPackage rec {
     description = "Command-line utilities for working with Preserves documents";
     homepage = "https://preserves.dev/doc/preserves-tool.html";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ ehmry ];
     mainProgram = "preserves-tool";
   };
 }
diff --git a/pkgs/by-name/pr/prevo-data/package.nix b/pkgs/by-name/pr/prevo-data/package.nix
index 9e491ee5a457..7cbdde981412 100644
--- a/pkgs/by-name/pr/prevo-data/package.nix
+++ b/pkgs/by-name/pr/prevo-data/package.nix
@@ -41,7 +41,6 @@ stdenv.mkDerivation {
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
       das-g
-      ehmry
     ];
   };
 }
diff --git a/pkgs/by-name/pr/prevo-tools/package.nix b/pkgs/by-name/pr/prevo-tools/package.nix
index 5f8b9502d957..ff4759c8d5a7 100644
--- a/pkgs/by-name/pr/prevo-tools/package.nix
+++ b/pkgs/by-name/pr/prevo-tools/package.nix
@@ -59,7 +59,6 @@ stdenv.mkDerivation rec {
     mainProgram = "prevo";
     maintainers = with lib.maintainers; [
       das-g
-      ehmry
     ];
     platforms = lib.platforms.unix;
   };
diff --git a/pkgs/by-name/pr/prevo/package.nix b/pkgs/by-name/pr/prevo/package.nix
index bc66a2109c55..0c04592008e5 100644
--- a/pkgs/by-name/pr/prevo/package.nix
+++ b/pkgs/by-name/pr/prevo/package.nix
@@ -33,7 +33,6 @@ symlinkJoin rec {
     mainProgram = "prevo";
     maintainers = with lib.maintainers; [
       das-g
-      ehmry
     ];
   };
 }
diff --git a/pkgs/by-name/ra/ratox/package.nix b/pkgs/by-name/ra/ratox/package.nix
index 77e6b356a339..f6c8e3d1d2bb 100644
--- a/pkgs/by-name/ra/ratox/package.nix
+++ b/pkgs/by-name/ra/ratox/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation {
     mainProgram = "ratox";
     homepage = "http://ratox.2f30.org/";
     license = licenses.isc;
-    maintainers = with maintainers; [ ehmry ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ra/raylib-games/package.nix b/pkgs/by-name/ra/raylib-games/package.nix
index 6e282a2089d0..d9066fc7322e 100644
--- a/pkgs/by-name/ra/raylib-games/package.nix
+++ b/pkgs/by-name/ra/raylib-games/package.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation {
     description = "Collection of games made with raylib";
     homepage = "https://www.raylib.com/games.html";
     license = licenses.zlib;
-    maintainers = with maintainers; [ ehmry ];
     inherit (raylib.meta) platforms;
   };
 }
diff --git a/pkgs/by-name/sh/shapelib/package.nix b/pkgs/by-name/sh/shapelib/package.nix
index daf948af95c1..7a465f60d17d 100644
--- a/pkgs/by-name/sh/shapelib/package.nix
+++ b/pkgs/by-name/sh/shapelib/package.nix
@@ -22,7 +22,6 @@ stdenv.mkDerivation rec {
     description = "C Library for reading, writing and updating ESRI Shapefiles";
     homepage = "http://shapelib.maptools.org/";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ ehmry ];
     teams = [ teams.geospatial ];
     changelog = "http://shapelib.maptools.org/release.html";
   };
diff --git a/pkgs/by-name/so/sockdump/package.nix b/pkgs/by-name/so/sockdump/package.nix
index e9223fa2cf70..56565a495927 100644
--- a/pkgs/by-name/so/sockdump/package.nix
+++ b/pkgs/by-name/so/sockdump/package.nix
@@ -27,7 +27,6 @@ python3.pkgs.buildPythonApplication rec {
     mainProgram = "sockdump";
     license = lib.licenses.unlicense;
     maintainers = with lib.maintainers; [
-      ehmry
       picnoir
     ];
   };
diff --git a/pkgs/by-name/so/solo5/package.nix b/pkgs/by-name/so/solo5/package.nix
index ac12a6e7ed97..2cf85885c954 100644
--- a/pkgs/by-name/so/solo5/package.nix
+++ b/pkgs/by-name/so/solo5/package.nix
@@ -95,7 +95,6 @@ stdenv.mkDerivation {
     description = "Sandboxed execution environment";
     homepage = "https://github.com/solo5/solo5";
     license = licenses.isc;
-    maintainers = [ maintainers.ehmry ];
     platforms = mapCartesianProduct ({ arch, os }: "${arch}-${os}") {
       arch = [
         "aarch64"
diff --git a/pkgs/by-name/sp/splat/package.nix b/pkgs/by-name/sp/splat/package.nix
index 1ef1ce014a51..11bb9b3a39aa 100644
--- a/pkgs/by-name/sp/splat/package.nix
+++ b/pkgs/by-name/sp/splat/package.nix
@@ -62,7 +62,6 @@ stdenv.mkDerivation rec {
     description = "RF Signal Propagation, Loss, And Terrain analysis tool for the electromagnetic spectrum between 20 MHz and 20 GHz";
     license = licenses.gpl2Only;
     homepage = "https://www.qsl.net/kd2bd/splat.html";
-    maintainers = with maintainers; [ ehmry ];
     platforms = platforms.x86_64;
   };
 
diff --git a/pkgs/by-name/sy/syndicate-server/package.nix b/pkgs/by-name/sy/syndicate-server/package.nix
index 3152e8daee5c..025b446e0e81 100644
--- a/pkgs/by-name/sy/syndicate-server/package.nix
+++ b/pkgs/by-name/sy/syndicate-server/package.nix
@@ -35,7 +35,6 @@ rustPlatform.buildRustPackage rec {
     homepage = "https://synit.org/";
     license = lib.licenses.asl20;
     mainProgram = "syndicate-server";
-    maintainers = with lib.maintainers; [ ehmry ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/sy/syndicate_utils/package.nix b/pkgs/by-name/sy/syndicate_utils/package.nix
index ee314bdb22bb..fb819917d425 100644
--- a/pkgs/by-name/sy/syndicate_utils/package.nix
+++ b/pkgs/by-name/sy/syndicate_utils/package.nix
@@ -31,7 +31,6 @@ buildNimSbom (finalAttrs: {
   meta = finalAttrs.src.meta // {
     description = "Utilities for the Syndicated Actor Model";
     homepage = "https://git.syndicate-lang.org/ehmry/syndicate_utils";
-    maintainers = [ lib.maintainers.ehmry ];
     license = lib.licenses.unlicense;
   };
 }) ./sbom.json
diff --git a/pkgs/by-name/ta/tarlz/package.nix b/pkgs/by-name/ta/tarlz/package.nix
index 5ce46b3cb209..71cc5647a814 100644
--- a/pkgs/by-name/ta/tarlz/package.nix
+++ b/pkgs/by-name/ta/tarlz/package.nix
@@ -40,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Massively parallel combined implementation of the tar archiver and the lzip compressor";
     license = licenses.gpl2Plus;
     platforms = platforms.all;
-    maintainers = with maintainers; [ ehmry ];
     mainProgram = "tarlz";
   };
 })
diff --git a/pkgs/by-name/tk/tkrzw/package.nix b/pkgs/by-name/tk/tkrzw/package.nix
index 97f2d05efe66..0172a5f489c5 100644
--- a/pkgs/by-name/tk/tkrzw/package.nix
+++ b/pkgs/by-name/tk/tkrzw/package.nix
@@ -26,7 +26,6 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Set of implementations of DBM";
     homepage = "https://dbmx.net/tkrzw/";
-    maintainers = with maintainers; [ ehmry ];
     license = licenses.asl20;
     platforms = platforms.all;
   };
diff --git a/pkgs/by-name/to/toss/package.nix b/pkgs/by-name/to/toss/package.nix
index f2e62bbf153c..a35dad1a1301 100644
--- a/pkgs/by-name/to/toss/package.nix
+++ b/pkgs/by-name/to/toss/package.nix
@@ -20,7 +20,6 @@ stdenv.mkDerivation rec {
     // {
       description = "Dead simple LAN file transfers from the command line";
       license = with licenses; [ mit ];
-      maintainers = with maintainers; [ ehmry ];
       platforms = platforms.unix;
     };
 }
diff --git a/pkgs/by-name/to/toxic/package.nix b/pkgs/by-name/to/toxic/package.nix
index 1c419ec45538..8f4decacdda3 100644
--- a/pkgs/by-name/to/toxic/package.nix
+++ b/pkgs/by-name/to/toxic/package.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation rec {
     mainProgram = "toxic";
     homepage = "https://github.com/TokTok/toxic";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ehmry ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/tr/transmission-remote-gtk/package.nix b/pkgs/by-name/tr/transmission-remote-gtk/package.nix
index ff1e00036749..c25017e45d9f 100644
--- a/pkgs/by-name/tr/transmission-remote-gtk/package.nix
+++ b/pkgs/by-name/tr/transmission-remote-gtk/package.nix
@@ -64,7 +64,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/transmission-remote-gtk/transmission-remote-gtk";
     changelog = "https://github.com/transmission-remote-gtk/transmission-remote-gtk/releases/tag/${version}";
     license = lib.licenses.gpl2;
-    maintainers = with lib.maintainers; [ ehmry ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/tu/tup/package.nix b/pkgs/by-name/tu/tup/package.nix
index c7731bbf7100..348f706bf1fb 100644
--- a/pkgs/by-name/tu/tup/package.nix
+++ b/pkgs/by-name/tu/tup/package.nix
@@ -97,7 +97,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://gittup.org/tup/";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ ehmry ];
     platforms = platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
   };
diff --git a/pkgs/by-name/ty/typodermic-free-fonts/package.nix b/pkgs/by-name/ty/typodermic-free-fonts/package.nix
index 7be932eba9db..554a369632f2 100644
--- a/pkgs/by-name/ty/typodermic-free-fonts/package.nix
+++ b/pkgs/by-name/ty/typodermic-free-fonts/package.nix
@@ -30,7 +30,6 @@ stdenvNoCC.mkDerivation {
   meta = {
     homepage = "https://typodermicfonts.com/";
     description = "Typodermic fonts";
-    maintainers = with lib.maintainers; [ ehmry ];
     license = lib.licenses.unfree // {
       fullName = "Font Software for Desktop End User License Agreement";
       url = "https://typodermicfonts.com/end-user-license-agreement/";
diff --git a/pkgs/by-name/ty/typodermic-public-domain/package.nix b/pkgs/by-name/ty/typodermic-public-domain/package.nix
index 201dd0a64a75..7cb52113b50e 100644
--- a/pkgs/by-name/ty/typodermic-public-domain/package.nix
+++ b/pkgs/by-name/ty/typodermic-public-domain/package.nix
@@ -30,7 +30,6 @@ stdenvNoCC.mkDerivation {
   meta = {
     homepage = "https://typodermicfonts.com/";
     description = "Vintage Typodermic fonts";
-    maintainers = with lib.maintainers; [ ehmry ];
     license = lib.licenses.cc0;
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/u9/u9fs/package.nix b/pkgs/by-name/u9/u9fs/package.nix
index 62a2e2777379..9e1f843e6e86 100644
--- a/pkgs/by-name/u9/u9fs/package.nix
+++ b/pkgs/by-name/u9/u9fs/package.nix
@@ -24,7 +24,6 @@ stdenv.mkDerivation {
     description = "Serve 9P from Unix";
     homepage = "http://p9f.org/magic/man2html?man=u9fs&sect=4";
     license = licenses.dtoa;
-    maintainers = [ maintainers.ehmry ];
     platforms = platforms.unix;
     mainProgram = "u9fs";
   };
diff --git a/pkgs/by-name/uh/uhub/package.nix b/pkgs/by-name/uh/uhub/package.nix
index 1818b724c140..0cf1f8d2e8ba 100644
--- a/pkgs/by-name/uh/uhub/package.nix
+++ b/pkgs/by-name/uh/uhub/package.nix
@@ -48,7 +48,6 @@ stdenv.mkDerivation {
     description = "High performance peer-to-peer hub for the ADC network";
     homepage = "https://www.uhub.org/";
     license = licenses.gpl3;
-    maintainers = [ maintainers.ehmry ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/by-name/un/unfonts-core/package.nix b/pkgs/by-name/un/unfonts-core/package.nix
index 0b983085c947..3ff4171f0bb7 100644
--- a/pkgs/by-name/un/unfonts-core/package.nix
+++ b/pkgs/by-name/un/unfonts-core/package.nix
@@ -31,6 +31,5 @@ stdenvNoCC.mkDerivation rec {
     '';
     license = licenses.gpl2;
     platforms = platforms.all;
-    maintainers = [ maintainers.ehmry ];
   };
 }
diff --git a/pkgs/by-name/vi/vix/package.nix b/pkgs/by-name/vi/vix/package.nix
index 84cebdb17017..80f7e2307633 100644
--- a/pkgs/by-name/vi/vix/package.nix
+++ b/pkgs/by-name/vi/vix/package.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation {
     description = "Visual Interface heXadecimal dump";
     homepage = "http://actinid.org/vix/";
     license = licenses.gpl3;
-    maintainers = [ maintainers.ehmry ];
     mainProgram = "vix";
     # sys/io.h missing on other platforms
     platforms = [ "x86_64-linux" ];
diff --git a/pkgs/by-name/wi/windowlab/package.nix b/pkgs/by-name/wi/windowlab/package.nix
index c6eeaced2509..6d49b8355e6d 100644
--- a/pkgs/by-name/wi/windowlab/package.nix
+++ b/pkgs/by-name/wi/windowlab/package.nix
@@ -42,7 +42,6 @@ stdenv.mkDerivation {
     description = "Small and simple stacking window manager";
     homepage = "http://nickgravgaard.com/windowlab/";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ ehmry ];
     platforms = platforms.linux;
     mainProgram = "windowlab";
   };
diff --git a/pkgs/by-name/xa/xaos/package.nix b/pkgs/by-name/xa/xaos/package.nix
index ce4c27c92a7b..29359f95161a 100644
--- a/pkgs/by-name/xa/xaos/package.nix
+++ b/pkgs/by-name/xa/xaos/package.nix
@@ -68,6 +68,5 @@ stdenv.mkDerivation rec {
     homepage = "https://xaos-project.github.io/";
     license = lib.licenses.gpl2Plus;
     platforms = [ "x86_64-linux" ];
-    maintainers = with lib.maintainers; [ ehmry ];
   };
 }
diff --git a/pkgs/by-name/xa/xastir/package.nix b/pkgs/by-name/xa/xastir/package.nix
index ae8908f7f15c..5291e5565ff6 100644
--- a/pkgs/by-name/xa/xastir/package.nix
+++ b/pkgs/by-name/xa/xastir/package.nix
@@ -88,7 +88,6 @@ stdenv.mkDerivation rec {
     description = "Graphical APRS client";
     homepage = "https://github.com/xastir/xastir";
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.ehmry ];
     platforms = lib.platforms.linux;
   };
 }
diff --git a/pkgs/by-name/xc/xcruiser/package.nix b/pkgs/by-name/xc/xcruiser/package.nix
index c85ccb8cd124..e8b21114892d 100644
--- a/pkgs/by-name/xc/xcruiser/package.nix
+++ b/pkgs/by-name/xc/xcruiser/package.nix
@@ -59,7 +59,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = "https://xcruiser.sourceforge.net/";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ ehmry ];
     platforms = with platforms; linux;
     mainProgram = "xcruiser";
   };
diff --git a/pkgs/by-name/yg/yggdrasil/package.nix b/pkgs/by-name/yg/yggdrasil/package.nix
index fb197529abfe..0c67cad0637a 100644
--- a/pkgs/by-name/yg/yggdrasil/package.nix
+++ b/pkgs/by-name/yg/yggdrasil/package.nix
@@ -39,7 +39,6 @@ buildGoModule rec {
     homepage = "https://yggdrasil-network.github.io/";
     license = licenses.lgpl3;
     maintainers = with maintainers; [
-      ehmry
       gazally
       lassulus
       peigongdsd
diff --git a/pkgs/by-name/yg/yggstack/package.nix b/pkgs/by-name/yg/yggstack/package.nix
index 8a1ed1ccd5fd..dba3777c1519 100644
--- a/pkgs/by-name/yg/yggstack/package.nix
+++ b/pkgs/by-name/yg/yggstack/package.nix
@@ -34,7 +34,6 @@ buildGoModule rec {
     homepage = "https://yggdrasil-network.github.io/";
     license = licenses.lgpl3;
     maintainers = with maintainers; [
-      ehmry
       peigongdsd
     ];
   };
diff --git a/pkgs/by-name/ze/zerotierone/package.nix b/pkgs/by-name/ze/zerotierone/package.nix
index c14f4213aa0c..6b258b96a046 100644
--- a/pkgs/by-name/ze/zerotierone/package.nix
+++ b/pkgs/by-name/ze/zerotierone/package.nix
@@ -151,7 +151,6 @@ stdenv.mkDerivation {
     maintainers = with maintainers; [
       sjmackenzie
       zimbatm
-      ehmry
       obadz
       danielfullmer
       mic92 # also can test darwin
diff --git a/pkgs/development/compilers/squeak/default.nix b/pkgs/development/compilers/squeak/default.nix
index 9a72465115af..70ff250f77a4 100644
--- a/pkgs/development/compilers/squeak/default.nix
+++ b/pkgs/development/compilers/squeak/default.nix
@@ -243,7 +243,6 @@ stdenv.mkDerivation {
       asl20
       mit
     ];
-    maintainers = with lib.maintainers; [ ehmry ];
     platforms = [ "x86_64-linux" ];
   };
 }
diff --git a/pkgs/development/ocaml-modules/diet/default.nix b/pkgs/development/ocaml-modules/diet/default.nix
index 5e78e03f5683..62d962235637 100644
--- a/pkgs/development/ocaml-modules/diet/default.nix
+++ b/pkgs/development/ocaml-modules/diet/default.nix
@@ -27,6 +27,5 @@ buildDunePackage rec {
     homepage = "https://github.com/mirage/ocaml-diet";
     description = "Simple implementation of Discrete Interval Encoding Trees";
     license = licenses.isc;
-    maintainers = with maintainers; [ ehmry ];
   };
 }
diff --git a/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix b/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
index 09eb4b0a4682..fac5b9cf20fc 100644
--- a/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-block-ramdisk/default.nix
@@ -34,6 +34,5 @@ buildDunePackage rec {
     description = "In-memory BLOCK device for MirageOS";
     homepage = "https://github.com/mirage/mirage-block-ramdisk";
     license = licenses.isc;
-    maintainers = with maintainers; [ ehmry ];
   };
 }
diff --git a/pkgs/development/ocaml-modules/mirage-block-unix/default.nix b/pkgs/development/ocaml-modules/mirage-block-unix/default.nix
index 8efbe3a4bc9d..6d5ed1aceefc 100644
--- a/pkgs/development/ocaml-modules/mirage-block-unix/default.nix
+++ b/pkgs/development/ocaml-modules/mirage-block-unix/default.nix
@@ -41,6 +41,5 @@ buildDunePackage rec {
     description = "MirageOS disk block driver for Unix";
     homepage = "https://github.com/mirage/mirage-block-unix";
     license = licenses.isc;
-    maintainers = with maintainers; [ ehmry ];
   };
 }
diff --git a/pkgs/development/python-modules/eris/default.nix b/pkgs/development/python-modules/eris/default.nix
index 62317ae759f9..957f438296a6 100644
--- a/pkgs/development/python-modules/eris/default.nix
+++ b/pkgs/development/python-modules/eris/default.nix
@@ -24,6 +24,5 @@ buildPythonPackage rec {
     description = "Python implementation of the Encoding for Robust Immutable Storage (ERIS)";
     homepage = "https://eris.codeberg.page/python-eris/";
     license = [ lib.licenses.agpl3Plus ];
-    maintainers = with lib.maintainers; [ ehmry ];
   };
 }
diff --git a/pkgs/servers/web-apps/discourse/plugins/discourse-oauth2-basic/default.nix b/pkgs/servers/web-apps/discourse/plugins/discourse-oauth2-basic/default.nix
index a938d6ea1ae6..9cad18c9eb5b 100644
--- a/pkgs/servers/web-apps/discourse/plugins/discourse-oauth2-basic/default.nix
+++ b/pkgs/servers/web-apps/discourse/plugins/discourse-oauth2-basic/default.nix
@@ -15,7 +15,6 @@ mkDiscoursePlugin rec {
   };
   meta = with lib; {
     homepage = "https://github.com/discourse/${name}";
-    maintainers = with maintainers; [ ehmry ];
     license = licenses.mit;
     description = "Basic OAuth2 plugin for use with Discourse";
   };
diff --git a/pkgs/tools/audio/liquidsoap/full.nix b/pkgs/tools/audio/liquidsoap/full.nix
index a9417c111d48..cd3163bdb4bc 100644
--- a/pkgs/tools/audio/liquidsoap/full.nix
+++ b/pkgs/tools/audio/liquidsoap/full.nix
@@ -170,7 +170,6 @@ stdenv.mkDerivation {
     changelog = "https://raw.githubusercontent.com/savonet/liquidsoap/main/CHANGES.md";
     maintainers = with lib.maintainers; [
       dandellion
-      ehmry
     ];
     license = lib.licenses.gpl2Plus;
     platforms = ocamlPackages.ocaml.meta.platforms or [ ];
diff --git a/pkgs/tools/system/plan9port/default.nix b/pkgs/tools/system/plan9port/default.nix
index 99152ddc974a..44c192d1ee6d 100644
--- a/pkgs/tools/system/plan9port/default.nix
+++ b/pkgs/tools/system/plan9port/default.nix
@@ -135,7 +135,6 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [
       bbarker
-      ehmry
       ftrvxmtrx
       kovirobi
       matthewdargan
