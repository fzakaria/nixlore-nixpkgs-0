From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] homeC
Date: Sun, 23 Nov 2025 23:19:01 +0000
Message-ID: <464410.patch.ebb4cacd21a5@nixpkgs.nixlore.dev>
In-Reply-To: <464410@nixpkgs.nixlore.dev>
References: <464410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464410/commits/ebb4cacd21a537fa5d33bd7cb7e769d496f2135d
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cantarell-fonts/package.nix    | 1 +
 pkgs/by-name/ca/catdoc/package.nix             | 1 +
 pkgs/by-name/cg/cgui/package.nix               | 1 +
 pkgs/by-name/ci/cidrgrep/package.nix           | 1 +
 pkgs/by-name/ck/ckdl/package.nix               | 1 +
 pkgs/by-name/cl/clearlyU/package.nix           | 1 +
 pkgs/by-name/co/conspy/package.nix             | 1 +
 pkgs/by-name/co/convchain/package.nix          | 1 +
 pkgs/by-name/co/convmv/package.nix             | 1 +
 pkgs/by-name/cr/crrcsim/package.nix            | 1 +
 pkgs/by-name/ct/ctrtool/package.nix            | 1 +
 pkgs/by-name/cu/cups-idprt-barcode/package.nix | 1 +
 pkgs/by-name/cu/cups-idprt-mt888/package.nix   | 1 +
 pkgs/by-name/cu/cups-idprt-mt890/package.nix   | 1 +
 pkgs/by-name/cu/cups-idprt-sp900/package.nix   | 1 +
 pkgs/by-name/cu/cups-idprt-tspl/package.nix    | 1 +
 16 files changed, 16 insertions(+)

diff --git a/pkgs/by-name/ca/cantarell-fonts/package.nix b/pkgs/by-name/ca/cantarell-fonts/package.nix
index cf984f80286d..99ba0d2026f8 100644
--- a/pkgs/by-name/ca/cantarell-fonts/package.nix
+++ b/pkgs/by-name/ca/cantarell-fonts/package.nix
@@ -51,6 +51,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Default typeface used in the user interface of GNOME since version 3.0";
+    homepage = "https://cantarell.gnome.org/";
     platforms = lib.platforms.all;
     license = lib.licenses.ofl;
     maintainers = [ ];
diff --git a/pkgs/by-name/ca/catdoc/package.nix b/pkgs/by-name/ca/catdoc/package.nix
index 998d3e74841e..8b075cb03656 100644
--- a/pkgs/by-name/ca/catdoc/package.nix
+++ b/pkgs/by-name/ca/catdoc/package.nix
@@ -31,6 +31,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "MS-Word/Excel/PowerPoint to text converter";
+    homepage = "https://www.wagner.pp.ru/~vitus/software/catdoc/";
     platforms = platforms.all;
     license = licenses.gpl2Only;
     maintainers = [ ];
diff --git a/pkgs/by-name/cg/cgui/package.nix b/pkgs/by-name/cg/cgui/package.nix
index ed6425d2290b..fab43e37256a 100644
--- a/pkgs/by-name/cg/cgui/package.nix
+++ b/pkgs/by-name/cg/cgui/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Multiplatform basic GUI library";
+    homepage = "https://cgui.sourceforge.net/";
     maintainers = [ maintainers.raskin ];
     platforms = platforms.linux;
     license = licenses.free;
diff --git a/pkgs/by-name/ci/cidrgrep/package.nix b/pkgs/by-name/ci/cidrgrep/package.nix
index 9047a4e9b54b..4138935d5b4f 100644
--- a/pkgs/by-name/ci/cidrgrep/package.nix
+++ b/pkgs/by-name/ci/cidrgrep/package.nix
@@ -23,6 +23,7 @@ buildGoModule {
 
   meta = {
     description = "Like grep but for IPv4 CIDRs";
+    homepage = "https://github.com/tomdoherty/cidrgrep";
     mainProgram = "cidrgrep";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ das_j ];
diff --git a/pkgs/by-name/ck/ckdl/package.nix b/pkgs/by-name/ck/ckdl/package.nix
index 65254375c634..130287c9dc31 100644
--- a/pkgs/by-name/ck/ckdl/package.nix
+++ b/pkgs/by-name/ck/ckdl/package.nix
@@ -59,6 +59,7 @@ pkgs.stdenv.mkDerivation {
 
   meta = {
     description = "C library that implements reading and writing the KDL Document Language";
+    homepage = "https://github.com/tjol/ckdl";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
   };
diff --git a/pkgs/by-name/cl/clearlyU/package.nix b/pkgs/by-name/cl/clearlyU/package.nix
index 8bd54eac6cef..92481d8d9c3b 100644
--- a/pkgs/by-name/cl/clearlyU/package.nix
+++ b/pkgs/by-name/cl/clearlyU/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
 
   meta = with lib; {
     description = "Unicode font";
+    homepage = "https://web.archive.org/web/20090327112842/http://crl.nmsu.edu/~mleisher/cu.html";
     license = licenses.mit;
     maintainers = [ maintainers.raskin ];
   };
diff --git a/pkgs/by-name/co/conspy/package.nix b/pkgs/by-name/co/conspy/package.nix
index bf0d57b840d9..aa50e09ae611 100644
--- a/pkgs/by-name/co/conspy/package.nix
+++ b/pkgs/by-name/co/conspy/package.nix
@@ -35,6 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Linux text console viewer";
+    homepage = "https://conspy.sourceforge.net/";
     mainProgram = "conspy";
     license = lib.licenses.epl10;
     maintainers = with lib.maintainers; [ raskin ];
diff --git a/pkgs/by-name/co/convchain/package.nix b/pkgs/by-name/co/convchain/package.nix
index c6bc8559fac8..e1d6d4ba95bd 100644
--- a/pkgs/by-name/co/convchain/package.nix
+++ b/pkgs/by-name/co/convchain/package.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation {
   buildInputs = [ mono ];
   meta = {
     description = "Bitmap generation from a single example with convolutions and MCMC";
+    homepage = "https://github.com/mxgmn/ConvChain";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.raskin ];
     platforms = lib.platforms.linux;
diff --git a/pkgs/by-name/co/convmv/package.nix b/pkgs/by-name/co/convmv/package.nix
index 50036f87495f..fced812099c4 100644
--- a/pkgs/by-name/co/convmv/package.nix
+++ b/pkgs/by-name/co/convmv/package.nix
@@ -63,6 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = with lib; {
     description = "Converts filenames from one encoding to another";
+    homepage = "https://www.j3e.de/linux/convmv/man/";
     downloadPage = "https://www.j3e.de/linux/convmv/";
     license = with licenses; [
       gpl2Only
diff --git a/pkgs/by-name/cr/crrcsim/package.nix b/pkgs/by-name/cr/crrcsim/package.nix
index c4bd7f1e1a14..5770c2bd52e2 100644
--- a/pkgs/by-name/cr/crrcsim/package.nix
+++ b/pkgs/by-name/cr/crrcsim/package.nix
@@ -36,6 +36,7 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Model-airplane flight simulator";
+    homepage = "https://sourceforge.net/projects/crrcsim/";
     mainProgram = "crrcsim";
     maintainers = with lib.maintainers; [ raskin ];
     platforms = [
diff --git a/pkgs/by-name/ct/ctrtool/package.nix b/pkgs/by-name/ct/ctrtool/package.nix
index 0d0c545fd303..a7e187f0739a 100644
--- a/pkgs/by-name/ct/ctrtool/package.nix
+++ b/pkgs/by-name/ct/ctrtool/package.nix
@@ -37,6 +37,7 @@ stdenv.mkDerivation rec {
   meta = {
     license = lib.licenses.mit;
     description = "Tool to extract data from a 3ds rom";
+    homepage = "https://github.com/jackron/Project_CTR";
     platforms = with lib.platforms; linux ++ darwin;
     maintainers = with lib.maintainers; [ marius851000 ];
     mainProgram = "ctrtool";
diff --git a/pkgs/by-name/cu/cups-idprt-barcode/package.nix b/pkgs/by-name/cu/cups-idprt-barcode/package.nix
index a5e3a85b5a94..8f2eef8cc412 100644
--- a/pkgs/by-name/cu/cups-idprt-barcode/package.nix
+++ b/pkgs/by-name/cu/cups-idprt-barcode/package.nix
@@ -44,6 +44,7 @@ stdenvNoCC.mkDerivation {
 
   meta = {
     description = "CUPS drivers for iDPRT barcode printers (iD2P, iD2X, iD4P, iD4S, iE2P, iE2X, iE4P, iE4S, iT4B, iT4E, iT4P, iT4S, iT4X, iX4E, iX4L, iX4P, iX4E, iX6P)";
+    homepage = "https://www.idprt.com/";
     platforms = [
       "x86_64-linux"
       "x86-linux"
diff --git a/pkgs/by-name/cu/cups-idprt-mt888/package.nix b/pkgs/by-name/cu/cups-idprt-mt888/package.nix
index 0fa4fd146d06..c99a9af4605d 100644
--- a/pkgs/by-name/cu/cups-idprt-mt888/package.nix
+++ b/pkgs/by-name/cu/cups-idprt-mt888/package.nix
@@ -44,6 +44,7 @@ stdenvNoCC.mkDerivation {
 
   meta = {
     description = "CUPS driver for the iDPRT MT888";
+    homepage = "https://www.idprt.com/";
     platforms = [
       "x86_64-linux"
       "x86-linux"
diff --git a/pkgs/by-name/cu/cups-idprt-mt890/package.nix b/pkgs/by-name/cu/cups-idprt-mt890/package.nix
index 96ca74b35ee6..67a67c27a608 100644
--- a/pkgs/by-name/cu/cups-idprt-mt890/package.nix
+++ b/pkgs/by-name/cu/cups-idprt-mt890/package.nix
@@ -45,6 +45,7 @@ stdenvNoCC.mkDerivation {
 
   meta = {
     description = "CUPS driver for the iDPRT MT890";
+    homepage = "https://www.idprt.com/";
     platforms = [
       "x86_64-linux"
       "x86-linux"
diff --git a/pkgs/by-name/cu/cups-idprt-sp900/package.nix b/pkgs/by-name/cu/cups-idprt-sp900/package.nix
index 34243a325ee7..acb4385c14ae 100644
--- a/pkgs/by-name/cu/cups-idprt-sp900/package.nix
+++ b/pkgs/by-name/cu/cups-idprt-sp900/package.nix
@@ -53,6 +53,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   meta = {
     description = "CUPS driver for the iDPRT SP900";
+    homepage = "https://www.idprt.com/";
     platforms = [
       "x86_64-linux"
       "x86-linux"
diff --git a/pkgs/by-name/cu/cups-idprt-tspl/package.nix b/pkgs/by-name/cu/cups-idprt-tspl/package.nix
index f165015c14f4..aa881bf097fe 100644
--- a/pkgs/by-name/cu/cups-idprt-tspl/package.nix
+++ b/pkgs/by-name/cu/cups-idprt-tspl/package.nix
@@ -53,6 +53,7 @@ stdenvNoCC.mkDerivation {
 
   meta = {
     description = "CUPS drivers for TSPL-based iDPRT thermal label printers (SP210, SP310, SP320, SP320E, SP410, SP410BT, SP420, SP450, SP460BT)";
+    homepage = "https://www.idprt.com/";
     platforms = [
       "x86_64-linux"
       "x86-linux"
