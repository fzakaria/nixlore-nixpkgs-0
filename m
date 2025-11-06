From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] maintainers: drop leenaars
Date: Thu, 06 Nov 2025 10:09:39 +0000
Message-ID: <459104.patch.b13e9ba96f99@nixpkgs.nixlore.dev>
In-Reply-To: <459104@nixpkgs.nixlore.dev>
References: <459104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459104/commits/b13e9ba96f9970cf71f77797e4e4c5d133b7a967
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did not react to maintainer pings since at least 2020.
---
 maintainers/maintainer-list.nix                             | 6 ------
 pkgs/by-name/_9/_90secondportraits/package.nix              | 1 -
 pkgs/by-name/ai/aileron/package.nix                         | 1 -
 pkgs/by-name/ar/argus-clients/package.nix                   | 1 -
 pkgs/by-name/ar/argus/package.nix                           | 1 -
 pkgs/by-name/ar/arpa2cm/package.nix                         | 1 -
 pkgs/by-name/b6/b612/package.nix                            | 1 -
 pkgs/by-name/cs/csv2odf/package.nix                         | 1 -
 pkgs/by-name/cu/cutee/package.nix                           | 1 -
 pkgs/by-name/da/datefudge/package.nix                       | 1 -
 pkgs/by-name/e2/e2tools/package.nix                         | 1 -
 pkgs/by-name/eo/eot_utilities/package.nix                   | 1 -
 pkgs/by-name/eu/eunomia/package.nix                         | 1 -
 pkgs/by-name/f5/f5_6/package.nix                            | 1 -
 pkgs/by-name/fe/ferrum/package.nix                          | 1 -
 pkgs/by-name/ge/getdns/package.nix                          | 3 +--
 pkgs/by-name/ha/hash-slinger/package.nix                    | 1 -
 pkgs/by-name/he/hexio/package.nix                           | 1 -
 pkgs/by-name/hy/hyperscrypt-font/package.nix                | 1 -
 pkgs/by-name/in/inriafonts/package.nix                      | 1 -
 pkgs/by-name/ip/ipgrep/package.nix                          | 1 -
 pkgs/by-name/kc/kcgi/package.nix                            | 1 -
 pkgs/by-name/kr/krop/package.nix                            | 1 -
 pkgs/by-name/li/liberation-sans-narrow/package.nix          | 1 -
 pkgs/by-name/lw/lwan/package.nix                            | 1 -
 pkgs/by-name/me/medio/package.nix                           | 1 -
 pkgs/by-name/mi/mimetic/package.nix                         | 1 -
 pkgs/by-name/no/norwester-font/package.nix                  | 1 -
 pkgs/by-name/op/openpa/package.nix                          | 1 -
 pkgs/by-name/or/orbitron/package.nix                        | 1 -
 pkgs/by-name/or/orthorobot/package.nix                      | 1 -
 pkgs/by-name/pd/pdftag/package.nix                          | 1 -
 pkgs/by-name/pe/penna/package.nix                           | 1 -
 pkgs/by-name/qs/qstopmotion/package.nix                     | 1 -
 pkgs/by-name/qu/quickder/package.nix                        | 1 -
 pkgs/by-name/ro/route159/package.nix                        | 1 -
 pkgs/by-name/se/seshat/package.nix                          | 1 -
 pkgs/by-name/sh/sha1collisiondetection/package.nix          | 1 -
 pkgs/by-name/si/sienna/package.nix                          | 1 -
 pkgs/by-name/so/softhsm/package.nix                         | 1 -
 pkgs/by-name/ss/ssrc/package.nix                            | 1 -
 pkgs/by-name/te/tenderness/package.nix                      | 1 -
 pkgs/by-name/te/termtekst/package.nix                       | 1 -
 pkgs/by-name/th/thonny/package.nix                          | 1 -
 pkgs/by-name/to/todoman/package.nix                         | 1 -
 pkgs/by-name/wa/wavrsocvt/package.nix                       | 1 -
 pkgs/development/python-modules/asn1ate/default.nix         | 1 -
 pkgs/development/python-modules/asttokens/default.nix       | 1 -
 pkgs/development/python-modules/authres/default.nix         | 1 -
 pkgs/development/python-modules/dkimpy/default.nix          | 1 -
 .../development/python-modules/dockerfile-parse/default.nix | 1 -
 pkgs/development/python-modules/fire/default.nix            | 1 -
 pkgs/development/python-modules/pybluez/default.nix         | 1 -
 pkgs/development/python-modules/pyunbound/default.nix       | 1 -
 pkgs/development/python-modules/sievelib/default.nix        | 1 -
 pkgs/development/python-modules/ydiff/default.nix           | 1 -
 pkgs/development/tools/asn2quickder/default.nix             | 1 -
 pkgs/games/duckmarines/default.nix                          | 1 -
 pkgs/tools/networking/spoofer/default.nix                   | 1 -
 59 files changed, 1 insertion(+), 65 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index f02920647b76..abcd1a758aa5 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14455,12 +14455,6 @@
     githubId = 736291;
     name = "Lee Machin";
   };
-  leenaars = {
-    email = "ml.software@leenaa.rs";
-    github = "leenaars";
-    githubId = 4158274;
-    name = "Michiel Leenaars";
-  };
   legojames = {
     github = "jrobinson-uk";
     githubId = 4701504;
diff --git a/pkgs/by-name/_9/_90secondportraits/package.nix b/pkgs/by-name/_9/_90secondportraits/package.nix
index 9226da55f699..d66541a0ebfa 100644
--- a/pkgs/by-name/_9/_90secondportraits/package.nix
+++ b/pkgs/by-name/_9/_90secondportraits/package.nix
@@ -78,7 +78,6 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Silly speed painting game";
     mainProgram = "90secondportraits";
-    maintainers = with maintainers; [ leenaars ];
     platforms = platforms.linux;
     license = with licenses; [
       zlib
diff --git a/pkgs/by-name/ai/aileron/package.nix b/pkgs/by-name/ai/aileron/package.nix
index f57c084e6eb5..a4e8245c7214 100644
--- a/pkgs/by-name/ai/aileron/package.nix
+++ b/pkgs/by-name/ai/aileron/package.nix
@@ -31,7 +31,6 @@ stdenvNoCC.mkDerivation {
     description = "Helvetica font in nine weights";
     platforms = platforms.all;
     maintainers = with maintainers; [
-      leenaars
       minijackson
     ];
     license = licenses.cc0;
diff --git a/pkgs/by-name/ar/argus-clients/package.nix b/pkgs/by-name/ar/argus-clients/package.nix
index 11e5235bc1c8..cc41700daa91 100644
--- a/pkgs/by-name/ar/argus-clients/package.nix
+++ b/pkgs/by-name/ar/argus-clients/package.nix
@@ -59,7 +59,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = "http://qosient.com/argus";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ leenaars ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ar/argus/package.nix b/pkgs/by-name/ar/argus/package.nix
index 2b7d5ad9b692..cf1562e523e3 100644
--- a/pkgs/by-name/ar/argus/package.nix
+++ b/pkgs/by-name/ar/argus/package.nix
@@ -71,7 +71,6 @@ stdenv.mkDerivation rec {
     '';
     homepage = "http://qosient.com/argus";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ leenaars ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/ar/arpa2cm/package.nix b/pkgs/by-name/ar/arpa2cm/package.nix
index 148d4df2c397..b9d0cfd67d7b 100644
--- a/pkgs/by-name/ar/arpa2cm/package.nix
+++ b/pkgs/by-name/ar/arpa2cm/package.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.com/arpa2/arpa2cm";
     license = licenses.bsd2;
     maintainers = with maintainers; [
-      leenaars
       fufexan
     ];
   };
diff --git a/pkgs/by-name/b6/b612/package.nix b/pkgs/by-name/b6/b612/package.nix
index 77e0b38f3c1b..a25eb51bdaf3 100644
--- a/pkgs/by-name/b6/b612/package.nix
+++ b/pkgs/by-name/b6/b612/package.nix
@@ -46,7 +46,6 @@ stdenvNoCC.mkDerivation rec {
       epl10
       bsd3
     ];
-    maintainers = with maintainers; [ leenaars ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/cs/csv2odf/package.nix b/pkgs/by-name/cs/csv2odf/package.nix
index 50643f2c2c17..879871ebc47f 100644
--- a/pkgs/by-name/cs/csv2odf/package.nix
+++ b/pkgs/by-name/cs/csv2odf/package.nix
@@ -34,6 +34,5 @@ python3.pkgs.buildPythonApplication rec {
       template file that you can design in your office application of choice.
     '';
     license = licenses.gpl3;
-    maintainers = with maintainers; [ leenaars ];
   };
 }
diff --git a/pkgs/by-name/cu/cutee/package.nix b/pkgs/by-name/cu/cutee/package.nix
index a25111f7a3dd..f14a6b637c70 100644
--- a/pkgs/by-name/cu/cutee/package.nix
+++ b/pkgs/by-name/cu/cutee/package.nix
@@ -25,7 +25,6 @@ stdenv.mkDerivation rec {
     mainProgram = "cutee";
     homepage = "https://www.codesink.org/cutee_unit_testing.html";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ leenaars ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/da/datefudge/package.nix b/pkgs/by-name/da/datefudge/package.nix
index 89b83a0284ce..de6ba351b9c5 100644
--- a/pkgs/by-name/da/datefudge/package.nix
+++ b/pkgs/by-name/da/datefudge/package.nix
@@ -45,7 +45,6 @@ stdenv.mkDerivation rec {
     homepage = "https://packages.qa.debian.org/d/datefudge.html";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ leenaars ];
     mainProgram = "datefudge";
   };
 }
diff --git a/pkgs/by-name/e2/e2tools/package.nix b/pkgs/by-name/e2/e2tools/package.nix
index 569fbbda60a7..040d45fa0025 100644
--- a/pkgs/by-name/e2/e2tools/package.nix
+++ b/pkgs/by-name/e2/e2tools/package.nix
@@ -32,6 +32,5 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Utilities to read/write/manipulate files in an ext2/ext3 filesystem";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.leenaars ];
   };
 })
diff --git a/pkgs/by-name/eo/eot_utilities/package.nix b/pkgs/by-name/eo/eot_utilities/package.nix
index 0de37da5c83d..d14456f33bab 100644
--- a/pkgs/by-name/eo/eot_utilities/package.nix
+++ b/pkgs/by-name/eo/eot_utilities/package.nix
@@ -20,7 +20,6 @@ stdenv.mkDerivation rec {
     homepage = "https://www.w3.org/Tools/eot-utils/";
     description = "Create Embedded Open Type from OpenType or TrueType font";
     license = lib.licenses.w3c;
-    maintainers = with lib.maintainers; [ leenaars ];
     platforms = with lib.platforms; unix;
   };
 }
diff --git a/pkgs/by-name/eu/eunomia/package.nix b/pkgs/by-name/eu/eunomia/package.nix
index c995d10cbe7d..d285c5d4adba 100644
--- a/pkgs/by-name/eu/eunomia/package.nix
+++ b/pkgs/by-name/eu/eunomia/package.nix
@@ -31,7 +31,6 @@ stdenvNoCC.mkDerivation {
     description = "Futuristic decorative font";
     platforms = platforms.all;
     maintainers = with maintainers; [
-      leenaars
       minijackson
     ];
     license = licenses.ofl;
diff --git a/pkgs/by-name/f5/f5_6/package.nix b/pkgs/by-name/f5/f5_6/package.nix
index 2671eaede627..ec7447e6df74 100644
--- a/pkgs/by-name/f5/f5_6/package.nix
+++ b/pkgs/by-name/f5/f5_6/package.nix
@@ -31,7 +31,6 @@ stdenvNoCC.mkDerivation {
     description = "Weighted decorative font";
     platforms = platforms.all;
     maintainers = with maintainers; [
-      leenaars
       minijackson
     ];
     license = licenses.ofl;
diff --git a/pkgs/by-name/fe/ferrum/package.nix b/pkgs/by-name/fe/ferrum/package.nix
index 3841a4abf595..181baccf1e5a 100644
--- a/pkgs/by-name/fe/ferrum/package.nix
+++ b/pkgs/by-name/fe/ferrum/package.nix
@@ -31,7 +31,6 @@ stdenvNoCC.mkDerivation {
     description = "Decorative font";
     platforms = platforms.all;
     maintainers = with maintainers; [
-      leenaars
       minijackson
     ];
     license = licenses.cc0;
diff --git a/pkgs/by-name/ge/getdns/package.nix b/pkgs/by-name/ge/getdns/package.nix
index d4f7d87de6ea..47cb811e8942 100644
--- a/pkgs/by-name/ge/getdns/package.nix
+++ b/pkgs/by-name/ge/getdns/package.nix
@@ -64,8 +64,7 @@ stdenv.mkDerivation (finalAttrs: {
       their applications.
     '';
     homepage = "https://getdnsapi.net";
-    maintainers = with lib.maintainers; [
-      leenaars
+    maintainers = [
     ];
     license = lib.licenses.bsd3;
     platforms = lib.platforms.all;
diff --git a/pkgs/by-name/ha/hash-slinger/package.nix b/pkgs/by-name/ha/hash-slinger/package.nix
index 2cd281fc1565..2e62224e14bd 100644
--- a/pkgs/by-name/ha/hash-slinger/package.nix
+++ b/pkgs/by-name/ha/hash-slinger/package.nix
@@ -60,6 +60,5 @@ stdenv.mkDerivation rec {
     description = "Various tools to generate special DNS records";
     homepage = "https://github.com/letoams/hash-slinger";
     license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ leenaars ];
   };
 }
diff --git a/pkgs/by-name/he/hexio/package.nix b/pkgs/by-name/he/hexio/package.nix
index b4bb5997df3a..ecc690779c12 100644
--- a/pkgs/by-name/he/hexio/package.nix
+++ b/pkgs/by-name/he/hexio/package.nix
@@ -47,6 +47,5 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/vanrein/hexio";
     license = licenses.bsd2;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ leenaars ];
   };
 }
diff --git a/pkgs/by-name/hy/hyperscrypt-font/package.nix b/pkgs/by-name/hy/hyperscrypt-font/package.nix
index 51517cf1b3ed..9f6e8a76a333 100644
--- a/pkgs/by-name/hy/hyperscrypt-font/package.nix
+++ b/pkgs/by-name/hy/hyperscrypt-font/package.nix
@@ -41,7 +41,6 @@ stdenvNoCC.mkDerivation rec {
       layouts.
     '';
     license = licenses.ofl;
-    maintainers = with maintainers; [ leenaars ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/in/inriafonts/package.nix b/pkgs/by-name/in/inriafonts/package.nix
index 4504c41967b6..64d0d98c6d4d 100644
--- a/pkgs/by-name/in/inriafonts/package.nix
+++ b/pkgs/by-name/in/inriafonts/package.nix
@@ -38,7 +38,6 @@ stdenvNoCC.mkDerivation rec {
       serif. Both members comes in 3 weights with matching italics.
     '';
     license = licenses.ofl;
-    maintainers = with maintainers; [ leenaars ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/ip/ipgrep/package.nix b/pkgs/by-name/ip/ipgrep/package.nix
index 048f9de40d72..a97745f7b242 100644
--- a/pkgs/by-name/ip/ipgrep/package.nix
+++ b/pkgs/by-name/ip/ipgrep/package.nix
@@ -40,7 +40,6 @@ python3Packages.buildPythonApplication rec {
       from text, resolves host names, and prints them, sorted by ASN.
     '';
     license = licenses.mit;
-    maintainers = with maintainers; [ leenaars ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/kc/kcgi/package.nix b/pkgs/by-name/kc/kcgi/package.nix
index b39d5581630c..94044168851b 100644
--- a/pkgs/by-name/kc/kcgi/package.nix
+++ b/pkgs/by-name/kc/kcgi/package.nix
@@ -35,7 +35,6 @@ stdenv.mkDerivation rec {
     description = "Minimal CGI and FastCGI library for C/C++";
     license = licenses.isc;
     platforms = platforms.all;
-    maintainers = [ maintainers.leenaars ];
     mainProgram = "kfcgi";
   };
 }
diff --git a/pkgs/by-name/kr/krop/package.nix b/pkgs/by-name/kr/krop/package.nix
index bab2271141f2..228805e12472 100644
--- a/pkgs/by-name/kr/krop/package.nix
+++ b/pkgs/by-name/kr/krop/package.nix
@@ -49,7 +49,6 @@ python3Packages.buildPythonApplication rec {
       interface.
     '';
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ leenaars ];
     platforms = lib.platforms.linux;
     mainProgram = "krop";
   };
diff --git a/pkgs/by-name/li/liberation-sans-narrow/package.nix b/pkgs/by-name/li/liberation-sans-narrow/package.nix
index d984362686ce..199dc6977335 100644
--- a/pkgs/by-name/li/liberation-sans-narrow/package.nix
+++ b/pkgs/by-name/li/liberation-sans-narrow/package.nix
@@ -44,6 +44,5 @@ stdenv.mkDerivation rec {
 
     license = licenses.gpl2;
     homepage = "https://github.com/liberationfonts";
-    maintainers = [ maintainers.leenaars ];
   };
 }
diff --git a/pkgs/by-name/lw/lwan/package.nix b/pkgs/by-name/lw/lwan/package.nix
index fc93de1a31b2..ac6a9be1748f 100644
--- a/pkgs/by-name/lw/lwan/package.nix
+++ b/pkgs/by-name/lw/lwan/package.nix
@@ -48,6 +48,5 @@ stdenv.mkDerivation rec {
     homepage = "https://lwan.ws/";
     license = licenses.gpl2Plus;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ leenaars ];
   };
 }
diff --git a/pkgs/by-name/me/medio/package.nix b/pkgs/by-name/me/medio/package.nix
index efbce5c494a3..a91de839bb56 100644
--- a/pkgs/by-name/me/medio/package.nix
+++ b/pkgs/by-name/me/medio/package.nix
@@ -36,7 +36,6 @@ stdenvNoCC.mkDerivation {
     '';
     platforms = platforms.all;
     maintainers = with maintainers; [
-      leenaars
       minijackson
     ];
     license = licenses.cc0;
diff --git a/pkgs/by-name/mi/mimetic/package.nix b/pkgs/by-name/mi/mimetic/package.nix
index 9a8f60d94b8e..60ef6a6ff6cc 100644
--- a/pkgs/by-name/mi/mimetic/package.nix
+++ b/pkgs/by-name/mi/mimetic/package.nix
@@ -30,7 +30,6 @@ stdenv.mkDerivation rec {
     description = "MIME handling library";
     homepage = "https://www.codesink.org/mimetic_mime_library.html";
     license = licenses.mit;
-    maintainers = with maintainers; [ leenaars ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/no/norwester-font/package.nix b/pkgs/by-name/no/norwester-font/package.nix
index acac0b78e125..c8b0d2e0d3f4 100644
--- a/pkgs/by-name/no/norwester-font/package.nix
+++ b/pkgs/by-name/no/norwester-font/package.nix
@@ -26,7 +26,6 @@ stdenvNoCC.mkDerivation rec {
   meta = with lib; {
     homepage = "http://jamiewilson.io/norwester";
     description = "Condensed geometric sans serif by Jamie Wilson";
-    maintainers = with maintainers; [ leenaars ];
     license = licenses.ofl;
     platforms = platforms.all;
   };
diff --git a/pkgs/by-name/op/openpa/package.nix b/pkgs/by-name/op/openpa/package.nix
index bc0c037fb666..c12e5f8fd791 100644
--- a/pkgs/by-name/op/openpa/package.nix
+++ b/pkgs/by-name/op/openpa/package.nix
@@ -22,7 +22,6 @@ stdenv.mkDerivation rec {
     description = "Atomic primitives for high performance, concurrent software";
     homepage = "https://trac.mpich.org/projects/openpa";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ leenaars ];
     platforms = lib.platforms.unix;
     longDescription = ''
       OPA (or sometimes OpenPA or Open Portable Atomics) is an
diff --git a/pkgs/by-name/or/orbitron/package.nix b/pkgs/by-name/or/orbitron/package.nix
index 8adca1d63a33..67838b01fecb 100644
--- a/pkgs/by-name/or/orbitron/package.nix
+++ b/pkgs/by-name/or/orbitron/package.nix
@@ -48,7 +48,6 @@ stdenvNoCC.mkDerivation {
     license = licenses.ofl;
     platforms = platforms.all;
     maintainers = with lib.maintainers; [
-      leenaars
       minijackson
     ];
   };
diff --git a/pkgs/by-name/or/orthorobot/package.nix b/pkgs/by-name/or/orthorobot/package.nix
index b2cb33ddff43..30342fe88487 100644
--- a/pkgs/by-name/or/orthorobot/package.nix
+++ b/pkgs/by-name/or/orthorobot/package.nix
@@ -80,7 +80,6 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Recharge the robot";
     mainProgram = "orthorobot";
-    maintainers = with lib.maintainers; [ leenaars ];
     platforms = lib.platforms.linux;
     license = lib.licenses.wtfpl;
     downloadPage = "https://stabyourself.net/orthorobot/";
diff --git a/pkgs/by-name/pd/pdftag/package.nix b/pkgs/by-name/pd/pdftag/package.nix
index f42ea7b7465c..bb8d7e0bbbe1 100644
--- a/pkgs/by-name/pd/pdftag/package.nix
+++ b/pkgs/by-name/pd/pdftag/package.nix
@@ -37,7 +37,6 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "Edit metadata found in PDFs";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ leenaars ];
     platforms = platforms.unix;
     mainProgram = "pdftag";
   };
diff --git a/pkgs/by-name/pe/penna/package.nix b/pkgs/by-name/pe/penna/package.nix
index b6f433534774..d760dd672cbd 100644
--- a/pkgs/by-name/pe/penna/package.nix
+++ b/pkgs/by-name/pe/penna/package.nix
@@ -36,7 +36,6 @@ stdenvNoCC.mkDerivation {
     '';
     platforms = platforms.all;
     maintainers = with maintainers; [
-      leenaars
       minijackson
     ];
     license = licenses.cc0;
diff --git a/pkgs/by-name/qs/qstopmotion/package.nix b/pkgs/by-name/qs/qstopmotion/package.nix
index 52e0d17f564b..c127d0814be4 100644
--- a/pkgs/by-name/qs/qstopmotion/package.nix
+++ b/pkgs/by-name/qs/qstopmotion/package.nix
@@ -91,7 +91,6 @@ stdenv.mkDerivation (finalAttrs: {
       animation to different video formats such as mpeg or avi.
     '';
     license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.leenaars ];
     platforms = lib.platforms.gnu ++ lib.platforms.linux;
     mainProgram = "qstopmotion";
   };
diff --git a/pkgs/by-name/qu/quickder/package.nix b/pkgs/by-name/qu/quickder/package.nix
index 981fa635a30b..053f3e89f38c 100644
--- a/pkgs/by-name/qu/quickder/package.nix
+++ b/pkgs/by-name/qu/quickder/package.nix
@@ -77,6 +77,5 @@ stdenv.mkDerivation rec {
     homepage = "https://gitlab.com/arpa2/quick-der/";
     license = licenses.bsd2;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ leenaars ];
   };
 }
diff --git a/pkgs/by-name/ro/route159/package.nix b/pkgs/by-name/ro/route159/package.nix
index 28ca44711b1e..21b3d4c374c0 100644
--- a/pkgs/by-name/ro/route159/package.nix
+++ b/pkgs/by-name/ro/route159/package.nix
@@ -31,7 +31,6 @@ stdenvNoCC.mkDerivation {
     description = "Weighted sans serif font";
     platforms = platforms.all;
     maintainers = with maintainers; [
-      leenaars
       minijackson
     ];
     license = licenses.ofl;
diff --git a/pkgs/by-name/se/seshat/package.nix b/pkgs/by-name/se/seshat/package.nix
index aaaedde2ee00..ac16668402ca 100644
--- a/pkgs/by-name/se/seshat/package.nix
+++ b/pkgs/by-name/se/seshat/package.nix
@@ -41,7 +41,6 @@ stdenvNoCC.mkDerivation {
     '';
     platforms = platforms.all;
     maintainers = with maintainers; [
-      leenaars
       minijackson
     ];
     license = licenses.cc0;
diff --git a/pkgs/by-name/sh/sha1collisiondetection/package.nix b/pkgs/by-name/sh/sha1collisiondetection/package.nix
index eed1b14d274b..e737e6e7a0d8 100644
--- a/pkgs/by-name/sh/sha1collisiondetection/package.nix
+++ b/pkgs/by-name/sh/sha1collisiondetection/package.nix
@@ -37,7 +37,6 @@ stdenv.mkDerivation rec {
       of time as regular SHA-1.
     '';
     platforms = platforms.all;
-    maintainers = with maintainers; [ leenaars ];
     license = licenses.mit;
     mainProgram = "sha1dcsum";
   };
diff --git a/pkgs/by-name/si/sienna/package.nix b/pkgs/by-name/si/sienna/package.nix
index e1a5a39f12ff..967e93ea55a1 100644
--- a/pkgs/by-name/si/sienna/package.nix
+++ b/pkgs/by-name/si/sienna/package.nix
@@ -56,7 +56,6 @@ stdenv.mkDerivation rec {
     description = "Fast-paced one button platformer";
     mainProgram = "sienna";
     homepage = "https://tangramgames.dk/games/sienna";
-    maintainers = with maintainers; [ leenaars ];
     platforms = platforms.linux;
     license = licenses.free;
   };
diff --git a/pkgs/by-name/so/softhsm/package.nix b/pkgs/by-name/so/softhsm/package.nix
index 77a2e6a56f07..ee272c7f5d1f 100644
--- a/pkgs/by-name/so/softhsm/package.nix
+++ b/pkgs/by-name/so/softhsm/package.nix
@@ -58,7 +58,6 @@ stdenv.mkDerivation rec {
       programme of The Commons Conservancy.
     ";
     license = licenses.bsd2;
-    maintainers = [ maintainers.leenaars ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/by-name/ss/ssrc/package.nix b/pkgs/by-name/ss/ssrc/package.nix
index 0b8a453d80b3..1781cb672ff3 100644
--- a/pkgs/by-name/ss/ssrc/package.nix
+++ b/pkgs/by-name/ss/ssrc/package.nix
@@ -39,7 +39,6 @@ stdenv.mkDerivation rec {
     version = version;
     homepage = "https://shibatch.sourceforge.net/";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ leenaars ];
     platforms = platforms.linux;
   };
 }
diff --git a/pkgs/by-name/te/tenderness/package.nix b/pkgs/by-name/te/tenderness/package.nix
index 59d0fa5f6114..96d80399b2c0 100644
--- a/pkgs/by-name/te/tenderness/package.nix
+++ b/pkgs/by-name/te/tenderness/package.nix
@@ -31,7 +31,6 @@ stdenvNoCC.mkDerivation {
     description = "Serif font designed by Sora Sagano with old-style figures";
     platforms = platforms.all;
     maintainers = with maintainers; [
-      leenaars
       minijackson
     ];
     license = licenses.ofl;
diff --git a/pkgs/by-name/te/termtekst/package.nix b/pkgs/by-name/te/termtekst/package.nix
index 9605d3097adc..b87111db4cf7 100644
--- a/pkgs/by-name/te/termtekst/package.nix
+++ b/pkgs/by-name/te/termtekst/package.nix
@@ -40,7 +40,6 @@ python3Packages.buildPythonApplication rec {
       graphics.
     '';
     license = licenses.mit;
-    maintainers = with maintainers; [ leenaars ];
     platforms = platforms.all;
   };
 }
diff --git a/pkgs/by-name/th/thonny/package.nix b/pkgs/by-name/th/thonny/package.nix
index b5d9c0e7b0df..183952995a8b 100644
--- a/pkgs/by-name/th/thonny/package.nix
+++ b/pkgs/by-name/th/thonny/package.nix
@@ -84,7 +84,6 @@ python3.pkgs.buildPythonApplication rec {
     '';
     homepage = "https://www.thonny.org/";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ leenaars ];
     platforms = lib.platforms.unix;
     mainProgram = "thonny";
   };
diff --git a/pkgs/by-name/to/todoman/package.nix b/pkgs/by-name/to/todoman/package.nix
index 6460fdd606a8..f6cad8f38a0c 100644
--- a/pkgs/by-name/to/todoman/package.nix
+++ b/pkgs/by-name/to/todoman/package.nix
@@ -115,7 +115,6 @@ python3.pkgs.buildPythonApplication rec {
     }";
     license = lib.licenses.isc;
     maintainers = with lib.maintainers; [
-      leenaars
       antonmosich
     ];
     mainProgram = "todo";
diff --git a/pkgs/by-name/wa/wavrsocvt/package.nix b/pkgs/by-name/wa/wavrsocvt/package.nix
index 5844537db252..b53200ac903f 100644
--- a/pkgs/by-name/wa/wavrsocvt/package.nix
+++ b/pkgs/by-name/wa/wavrsocvt/package.nix
@@ -36,7 +36,6 @@ stdenv.mkDerivation {
     '';
     homepage = "https://bricxcc.sourceforge.net/";
     license = licenses.mpl11;
-    maintainers = with maintainers; [ leenaars ];
     platforms = with platforms; linux;
   };
 }
diff --git a/pkgs/development/python-modules/asn1ate/default.nix b/pkgs/development/python-modules/asn1ate/default.nix
index 5eab9ca74f67..e03495d5f558 100644
--- a/pkgs/development/python-modules/asn1ate/default.nix
+++ b/pkgs/development/python-modules/asn1ate/default.nix
@@ -24,6 +24,5 @@ buildPythonPackage rec {
     mainProgram = "asn1ate";
     license = licenses.bsd3;
     platforms = platforms.unix;
-    maintainers = with maintainers; [ leenaars ];
   };
 }
diff --git a/pkgs/development/python-modules/asttokens/default.nix b/pkgs/development/python-modules/asttokens/default.nix
index b5033d05664e..b8ec38924bbc 100644
--- a/pkgs/development/python-modules/asttokens/default.nix
+++ b/pkgs/development/python-modules/asttokens/default.nix
@@ -43,6 +43,5 @@ buildPythonPackage rec {
     description = "Annotate Python AST trees with source text and token information";
     homepage = "https://github.com/gristlabs/asttokens";
     license = licenses.asl20;
-    maintainers = with maintainers; [ leenaars ];
   };
 }
diff --git a/pkgs/development/python-modules/authres/default.nix b/pkgs/development/python-modules/authres/default.nix
index 3c9a9d367968..5efeceea41bf 100644
--- a/pkgs/development/python-modules/authres/default.nix
+++ b/pkgs/development/python-modules/authres/default.nix
@@ -29,6 +29,5 @@ buildPythonPackage rec {
     '';
     homepage = "https://launchpad.net/authentication-results-python";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ leenaars ];
   };
 }
diff --git a/pkgs/development/python-modules/dkimpy/default.nix b/pkgs/development/python-modules/dkimpy/default.nix
index b22d1cbc884e..37e195cba2e3 100644
--- a/pkgs/development/python-modules/dkimpy/default.nix
+++ b/pkgs/development/python-modules/dkimpy/default.nix
@@ -48,6 +48,5 @@ buildPythonPackage rec {
     '';
     homepage = "https://launchpad.net/dkimpy";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ leenaars ];
   };
 }
diff --git a/pkgs/development/python-modules/dockerfile-parse/default.nix b/pkgs/development/python-modules/dockerfile-parse/default.nix
index ae829a65e71d..7e7797ad6294 100644
--- a/pkgs/development/python-modules/dockerfile-parse/default.nix
+++ b/pkgs/development/python-modules/dockerfile-parse/default.nix
@@ -32,6 +32,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/DBuildService/dockerfile-parse";
     changelog = "https://github.com/containerbuildsystem/dockerfile-parse/releases/tag/${version}";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ leenaars ];
   };
 }
diff --git a/pkgs/development/python-modules/fire/default.nix b/pkgs/development/python-modules/fire/default.nix
index 0fa34497315f..757fce57706f 100644
--- a/pkgs/development/python-modules/fire/default.nix
+++ b/pkgs/development/python-modules/fire/default.nix
@@ -65,6 +65,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/google/python-fire";
     changelog = "https://github.com/google/python-fire/releases/tag/v${version}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ leenaars ];
   };
 }
diff --git a/pkgs/development/python-modules/pybluez/default.nix b/pkgs/development/python-modules/pybluez/default.nix
index 3f9ae13c516b..5918a3dd5923 100644
--- a/pkgs/development/python-modules/pybluez/default.nix
+++ b/pkgs/development/python-modules/pybluez/default.nix
@@ -35,7 +35,6 @@ buildPythonPackage {
     description = "Bluetooth Python extension module";
     homepage = "https://github.com/pybluez/pybluez";
     license = licenses.gpl2;
-    maintainers = with maintainers; [ leenaars ];
     broken = stdenv.hostPlatform.isDarwin; # requires pyobjc-core, pyobjc-framework-Cocoa
   };
 }
diff --git a/pkgs/development/python-modules/pyunbound/default.nix b/pkgs/development/python-modules/pyunbound/default.nix
index fb1b2cfad75a..085d9b070471 100644
--- a/pkgs/development/python-modules/pyunbound/default.nix
+++ b/pkgs/development/python-modules/pyunbound/default.nix
@@ -85,7 +85,6 @@ buildPythonPackage rec {
     description = "Python library for Unbound, the validating, recursive, and caching DNS resolver";
     license = licenses.bsd3;
     homepage = "https://www.unbound.net";
-    maintainers = with maintainers; [ leenaars ];
     platforms = platforms.unix;
   };
 }
diff --git a/pkgs/development/python-modules/sievelib/default.nix b/pkgs/development/python-modules/sievelib/default.nix
index f7291edee6e7..6c47f138c706 100644
--- a/pkgs/development/python-modules/sievelib/default.nix
+++ b/pkgs/development/python-modules/sievelib/default.nix
@@ -48,6 +48,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/tonioo/sievelib";
     changelog = "https://github.com/tonioo/sievelib/releases/tag/${version}";
     license = licenses.mit;
-    maintainers = with maintainers; [ leenaars ];
   };
 }
diff --git a/pkgs/development/python-modules/ydiff/default.nix b/pkgs/development/python-modules/ydiff/default.nix
index 00648d8f2ef1..6f1b2ecc831d 100644
--- a/pkgs/development/python-modules/ydiff/default.nix
+++ b/pkgs/development/python-modules/ydiff/default.nix
@@ -55,7 +55,6 @@ buildPythonPackage rec {
     '';
     homepage = "https://github.com/ymattw/ydiff";
     license = licenses.bsd3;
-    maintainers = with maintainers; [ leenaars ];
     teams = [ teams.deshaw ];
   };
 }
diff --git a/pkgs/development/tools/asn2quickder/default.nix b/pkgs/development/tools/asn2quickder/default.nix
index db43294356fa..bd179fc4a27d 100644
--- a/pkgs/development/tools/asn2quickder/default.nix
+++ b/pkgs/development/tools/asn2quickder/default.nix
@@ -50,6 +50,5 @@ buildPythonApplication rec {
     homepage = "https://gitlab.com/arpa2/quick-der";
     license = licenses.bsd3;
     platforms = platforms.linux;
-    maintainers = with maintainers; [ leenaars ];
   };
 }
diff --git a/pkgs/games/duckmarines/default.nix b/pkgs/games/duckmarines/default.nix
index 5513731e2283..aaa32419cb7e 100644
--- a/pkgs/games/duckmarines/default.nix
+++ b/pkgs/games/duckmarines/default.nix
@@ -55,7 +55,6 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Duck-themed action puzzle video game";
-    maintainers = with maintainers; [ leenaars ];
     platforms = platforms.linux;
     hydraPlatforms = [ ];
     license = licenses.free;
diff --git a/pkgs/tools/networking/spoofer/default.nix b/pkgs/tools/networking/spoofer/default.nix
index 83a282e074a6..6be56b4901e5 100644
--- a/pkgs/tools/networking/spoofer/default.nix
+++ b/pkgs/tools/networking/spoofer/default.nix
@@ -54,7 +54,6 @@ stdenv.mkDerivation rec {
     '';
     platforms = platforms.all;
     license = licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ leenaars ];
     mainProgram = "spoofer-prober";
   };
 }
