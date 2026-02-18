From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: drop c0bw3b
Date: Wed, 18 Feb 2026 21:56:08 +0000
Message-ID: <491880.patch.5b5839ce5bc8@nixpkgs.nixlore.dev>
In-Reply-To: <491880@nixpkgs.nixlore.dev>
References: <491880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491880/commits/5b5839ce5bc86c65ee4cfff9db430cdd160071d4
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 maintainers/maintainer-list.nix                    | 6 ------
 pkgs/by-name/ap/apt-dater/package.nix              | 2 +-
 pkgs/by-name/bc/bcg729/package.nix                 | 2 +-
 pkgs/by-name/cr/crlfsuite/package.nix              | 1 -
 pkgs/by-name/cr/cryfs/package.nix                  | 1 -
 pkgs/by-name/cr/cryptopp/package.nix               | 2 +-
 pkgs/by-name/dn/dnsenum/package.nix                | 2 +-
 pkgs/by-name/dn/dnsrecon/package.nix               | 1 -
 pkgs/by-name/do/dos2unix/package.nix               | 2 +-
 pkgs/by-name/dr/dropwatch/package.nix              | 2 +-
 pkgs/by-name/fi/fierce/package.nix                 | 2 +-
 pkgs/by-name/ji/jitterentropy/package.nix          | 1 -
 pkgs/by-name/li/libpsl/package.nix                 | 2 +-
 pkgs/by-name/ma/mailcap/package.nix                | 2 +-
 pkgs/by-name/ng/nghttp2/package.nix                | 2 +-
 pkgs/by-name/pr/procdump/package.nix               | 2 +-
 pkgs/by-name/ps/pstree/package.nix                 | 2 +-
 pkgs/by-name/pu/publicsuffix-list/package.nix      | 2 +-
 pkgs/by-name/pw/pwsafe/package.nix                 | 1 -
 pkgs/by-name/rn/rng-tools/package.nix              | 1 -
 pkgs/by-name/sp/spdx-license-list-data/package.nix | 1 -
 pkgs/by-name/st/stress-ng/package.nix              | 1 -
 pkgs/by-name/th/theharvester/package.nix           | 1 -
 pkgs/tools/security/nsjail/default.nix             | 1 -
 pkgs/tools/text/glogg/default.nix                  | 2 +-
 25 files changed, 14 insertions(+), 30 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 8b701c9decbb..0321293f0a46 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4115,12 +4115,6 @@
     githubId = 486199;
     name = "Colin";
   };
-  c0bw3b = {
-    email = "c0bw3b@gmail.com";
-    github = "c0bw3b";
-    githubId = 24417923;
-    name = "Renaud";
-  };
   c0deaddict = {
     email = "josvanbakel@protonmail.com";
     github = "c0deaddict";
diff --git a/pkgs/by-name/ap/apt-dater/package.nix b/pkgs/by-name/ap/apt-dater/package.nix
index 882b67f1097f..4fbbc8b70fec 100644
--- a/pkgs/by-name/ap/apt-dater/package.nix
+++ b/pkgs/by-name/ap/apt-dater/package.nix
@@ -76,6 +76,6 @@ stdenv.mkDerivation {
     '';
     license = lib.licenses.gpl2Plus;
     mainProgram = "apt-dater";
-    maintainers = with lib.maintainers; [ c0bw3b ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/bc/bcg729/package.nix b/pkgs/by-name/bc/bcg729/package.nix
index f53eded8c0c5..88a72a5bcf4d 100644
--- a/pkgs/by-name/bc/bcg729/package.nix
+++ b/pkgs/by-name/bc/bcg729/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://linphone.org/technical-corner/bcg729";
     changelog = "https://gitlab.linphone.org/BC/public/bcg729/raw/${finalAttrs.version}/NEWS";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ c0bw3b ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/cr/crlfsuite/package.nix b/pkgs/by-name/cr/crlfsuite/package.nix
index a07d2d3b6139..56081ef05d6d 100644
--- a/pkgs/by-name/cr/crlfsuite/package.nix
+++ b/pkgs/by-name/cr/crlfsuite/package.nix
@@ -38,7 +38,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/Nefcore/CRLFsuite";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
-      c0bw3b
       fab
     ];
   };
diff --git a/pkgs/by-name/cr/cryfs/package.nix b/pkgs/by-name/cr/cryfs/package.nix
index 82f03fef669f..1daefa523781 100644
--- a/pkgs/by-name/cr/cryfs/package.nix
+++ b/pkgs/by-name/cr/cryfs/package.nix
@@ -96,7 +96,6 @@ stdenv.mkDerivation rec {
     license = lib.licenses.lgpl3Only;
     maintainers = with lib.maintainers; [
       peterhoeg
-      c0bw3b
       sigmasquadron
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/cr/cryptopp/package.nix b/pkgs/by-name/cr/cryptopp/package.nix
index a57949bea97c..4946132226ee 100644
--- a/pkgs/by-name/cr/cryptopp/package.nix
+++ b/pkgs/by-name/cr/cryptopp/package.nix
@@ -64,6 +64,6 @@ stdenv.mkDerivation rec {
       publicDomain
     ];
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ c0bw3b ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/dn/dnsenum/package.nix b/pkgs/by-name/dn/dnsenum/package.nix
index dfa56e97df6e..165a48b02b84 100644
--- a/pkgs/by-name/dn/dnsenum/package.nix
+++ b/pkgs/by-name/dn/dnsenum/package.nix
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/fwaeytens/dnsenum";
     description = "Tool to enumerate DNS information";
     mainProgram = "dnsenum";
-    maintainers = with lib.maintainers; [ c0bw3b ];
+    maintainers = [ ];
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/dn/dnsrecon/package.nix b/pkgs/by-name/dn/dnsrecon/package.nix
index b02eaec8d4ce..f6d045a77a9e 100644
--- a/pkgs/by-name/dn/dnsrecon/package.nix
+++ b/pkgs/by-name/dn/dnsrecon/package.nix
@@ -46,7 +46,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/darkoperator/dnsrecon/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
-      c0bw3b
       fab
     ];
     mainProgram = "dnsrecon";
diff --git a/pkgs/by-name/do/dos2unix/package.nix b/pkgs/by-name/do/dos2unix/package.nix
index 217f103da682..9835d7a27cb7 100644
--- a/pkgs/by-name/do/dos2unix/package.nix
+++ b/pkgs/by-name/do/dos2unix/package.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://waterlan.home.xs4all.nl/dos2unix.html";
     changelog = "https://sourceforge.net/p/dos2unix/dos2unix/ci/dos2unix-${finalAttrs.version}/tree/dos2unix/NEWS.txt?format=raw";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ c0bw3b ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/dr/dropwatch/package.nix b/pkgs/by-name/dr/dropwatch/package.nix
index ed6ccc99414a..43a0487a50a5 100644
--- a/pkgs/by-name/dr/dropwatch/package.nix
+++ b/pkgs/by-name/dr/dropwatch/package.nix
@@ -43,6 +43,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/nhorman/dropwatch";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ c0bw3b ];
+    maintainers = [ ];
   };
 })
diff --git a/pkgs/by-name/fi/fierce/package.nix b/pkgs/by-name/fi/fierce/package.nix
index d853116e3c38..1bf6664f304b 100644
--- a/pkgs/by-name/fi/fierce/package.nix
+++ b/pkgs/by-name/fi/fierce/package.nix
@@ -32,7 +32,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/mschwager/fierce";
     changelog = "https://github.com/mschwager/fierce/blob/${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ c0bw3b ];
+    maintainers = [ ];
     mainProgram = "fierce";
   };
 })
diff --git a/pkgs/by-name/ji/jitterentropy/package.nix b/pkgs/by-name/ji/jitterentropy/package.nix
index 2415a2e993a7..9514ac9c2abd 100644
--- a/pkgs/by-name/ji/jitterentropy/package.nix
+++ b/pkgs/by-name/ji/jitterentropy/package.nix
@@ -45,7 +45,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
     maintainers = with lib.maintainers; [
       johnazoidberg
-      c0bw3b
     ];
   };
 })
diff --git a/pkgs/by-name/li/libpsl/package.nix b/pkgs/by-name/li/libpsl/package.nix
index d986b47ff5b9..1a29128c1174 100644
--- a/pkgs/by-name/li/libpsl/package.nix
+++ b/pkgs/by-name/li/libpsl/package.nix
@@ -95,7 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://rockdaboot.github.io/libpsl/";
     changelog = "https://raw.githubusercontent.com/rockdaboot/libpsl/libpsl-${finalAttrs.version}/NEWS";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.c0bw3b ];
+    maintainers = [ ];
     mainProgram = "psl";
     platforms = lib.platforms.unix ++ lib.platforms.windows;
     pkgConfigModules = [ "libpsl" ];
diff --git a/pkgs/by-name/ma/mailcap/package.nix b/pkgs/by-name/ma/mailcap/package.nix
index 03a5c011d3d3..aa234c7471c8 100644
--- a/pkgs/by-name/ma/mailcap/package.nix
+++ b/pkgs/by-name/ma/mailcap/package.nix
@@ -60,7 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Helper application and MIME type associations for file types";
     homepage = "https://pagure.io/mailcap";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ c0bw3b ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 })
diff --git a/pkgs/by-name/ng/nghttp2/package.nix b/pkgs/by-name/ng/nghttp2/package.nix
index 161a32206c79..afd69a26dccb 100644
--- a/pkgs/by-name/ng/nghttp2/package.nix
+++ b/pkgs/by-name/ng/nghttp2/package.nix
@@ -133,7 +133,7 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/nghttp2/nghttp2/releases/tag/v${version}";
     # News articles with changes summary can be found here: https://nghttp2.org/blog/archives/
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ c0bw3b ];
+    maintainers = [ ];
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/pr/procdump/package.nix b/pkgs/by-name/pr/procdump/package.nix
index a1fe660402c8..ca24ebeb987e 100644
--- a/pkgs/by-name/pr/procdump/package.nix
+++ b/pkgs/by-name/pr/procdump/package.nix
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     mainProgram = "procdump";
     homepage = "https://github.com/Microsoft/ProcDump-for-Linux";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ c0bw3b ];
+    maintainers = [ ];
     platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/ps/pstree/package.nix b/pkgs/by-name/ps/pstree/package.nix
index e48e06e94643..9ab45b646084 100644
--- a/pkgs/by-name/ps/pstree/package.nix
+++ b/pkgs/by-name/ps/pstree/package.nix
@@ -35,7 +35,7 @@ stdenv.mkDerivation rec {
     description = "Show the set of running processes as a tree";
     homepage = "http://www.thp.uni-duisburg.de/pstree/";
     license = lib.licenses.gpl2;
-    maintainers = [ lib.maintainers.c0bw3b ];
+    maintainers = [ ];
     platforms = lib.platforms.unix;
     priority = 5; # Lower than psmisc also providing pstree on Linux platforms
     mainProgram = "pstree";
diff --git a/pkgs/by-name/pu/publicsuffix-list/package.nix b/pkgs/by-name/pu/publicsuffix-list/package.nix
index 4d53a001b997..70606a7269d5 100644
--- a/pkgs/by-name/pu/publicsuffix-list/package.nix
+++ b/pkgs/by-name/pu/publicsuffix-list/package.nix
@@ -33,6 +33,6 @@ stdenvNoCC.mkDerivation {
     description = "Cross-vendor public domain suffix database";
     platforms = lib.platforms.all;
     license = lib.licenses.mpl20;
-    maintainers = [ lib.maintainers.c0bw3b ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/pw/pwsafe/package.nix b/pkgs/by-name/pw/pwsafe/package.nix
index 5187b3bfc81b..dedc0249bba7 100644
--- a/pkgs/by-name/pw/pwsafe/package.nix
+++ b/pkgs/by-name/pw/pwsafe/package.nix
@@ -111,7 +111,6 @@ stdenv.mkDerivation (finalAttrs: {
     '';
     homepage = "https://pwsafe.org/";
     maintainers = with lib.maintainers; [
-      c0bw3b
       pjones
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/rn/rng-tools/package.nix b/pkgs/by-name/rn/rng-tools/package.nix
index 05138f765422..7d82d6399b64 100644
--- a/pkgs/by-name/rn/rng-tools/package.nix
+++ b/pkgs/by-name/rn/rng-tools/package.nix
@@ -110,7 +110,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [
       johnazoidberg
-      c0bw3b
     ];
   };
 })
diff --git a/pkgs/by-name/sp/spdx-license-list-data/package.nix b/pkgs/by-name/sp/spdx-license-list-data/package.nix
index d6dba6e518dc..b539576ed0af 100644
--- a/pkgs/by-name/sp/spdx-license-list-data/package.nix
+++ b/pkgs/by-name/sp/spdx-license-list-data/package.nix
@@ -56,7 +56,6 @@ stdenvNoCC.mkDerivation rec {
     license = lib.licenses.cc0;
     maintainers = with lib.maintainers; [
       oxzi
-      c0bw3b
     ];
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/st/stress-ng/package.nix b/pkgs/by-name/st/stress-ng/package.nix
index 7fb31b4769fa..46ddca8c2afa 100644
--- a/pkgs/by-name/st/stress-ng/package.nix
+++ b/pkgs/by-name/st/stress-ng/package.nix
@@ -95,7 +95,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/ColinIanKing/stress-ng/raw/V${finalAttrs.version}/debian/changelog";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [
-      c0bw3b
       dbeley
     ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/th/theharvester/package.nix b/pkgs/by-name/th/theharvester/package.nix
index a82aab714acf..13b49f446d5e 100644
--- a/pkgs/by-name/th/theharvester/package.nix
+++ b/pkgs/by-name/th/theharvester/package.nix
@@ -75,7 +75,6 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/laramies/theHarvester/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [
-      c0bw3b
       fab
       treemo
     ];
diff --git a/pkgs/tools/security/nsjail/default.nix b/pkgs/tools/security/nsjail/default.nix
index 16a96ffe8970..80c384ef7188 100644
--- a/pkgs/tools/security/nsjail/default.nix
+++ b/pkgs/tools/security/nsjail/default.nix
@@ -64,7 +64,6 @@ stdenv.mkDerivation rec {
     maintainers = with lib.maintainers; [
       arturcygan
       bosu
-      c0bw3b
     ];
     platforms = lib.platforms.linux;
     mainProgram = "nsjail";
diff --git a/pkgs/tools/text/glogg/default.nix b/pkgs/tools/text/glogg/default.nix
index 4242c3e00d62..23e84e7dc90a 100644
--- a/pkgs/tools/text/glogg/default.nix
+++ b/pkgs/tools/text/glogg/default.nix
@@ -46,6 +46,6 @@ stdenv.mkDerivation rec {
     homepage = "https://glogg.bonnefon.org/";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ c0bw3b ];
+    maintainers = [ ];
   };
 }
