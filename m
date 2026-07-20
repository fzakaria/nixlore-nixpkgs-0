From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.{BinaryDosage,cmtkr,drogonR,lstar}: fix build
Date: Mon, 20 Jul 2026 21:12:16 +0000
Message-ID: <543977.patch.99afaf5b879f@nixpkgs.nixlore.dev>
In-Reply-To: <543977@nixpkgs.nixlore.dev>
References: <543977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543977/commits/99afaf5b879f6ea8d39be5ceef16c7c3e48e97b8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 91c6ece57b21..2661dee4c9ba 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -610,6 +610,7 @@ let
     ];
     diseq = [ pkgs.gsl ]; # for gsl-config
     diversitree = [ pkgs.gsl ]; # for gsl-config
+    drogonR = [ pkgs.pkg-config ];
     dynr = [ pkgs.gsl ]; # for gsl-config
     eaf = [ pkgs.gsl ]; # for gsl-config
     econetwork = [ pkgs.gsl ]; # for gsl-config via RcppGSL
@@ -939,6 +940,7 @@ let
     BayesSAE = [ pkgs.gsl ];
     BayesVarSel = [ pkgs.gsl ];
     BigDataStatMeth = [ pkgs.zlib ];
+    BinaryDosage = [ pkgs.zlib ];
     BitSeq = [ pkgs.zlib ];
     CNEr = with pkgs; [ zlib ];
     Cairo = [ pkgs.cairo ];
@@ -1200,6 +1202,7 @@ let
     cit = [ pkgs.gsl ];
     cld3 = [ pkgs.protobuf ];
     clustermq = [ pkgs.zeromq ];
+    cmtkr = [ pkgs.zlib ];
     cpp11bigwig = [ pkgs.zlib ];
     cpp11qpdf = with pkgs; [
       libjpeg
@@ -1226,6 +1229,10 @@ let
     ];
     diversitree = [ pkgs.fftw ];
     divest = [ pkgs.zlib ];
+    drogonR = with pkgs; [
+      openssl
+      zlib
+    ];
     econetwork = [ pkgs.gsl ];
     eds = [ pkgs.zlib ];
     epialleleR = with pkgs; [
@@ -1359,6 +1366,7 @@ let
       cgl
       clp
     ];
+    lstar = [ pkgs.zlib ];
     lwgeom = [ pkgs.proj ];
     mBvs = [ pkgs.gsl ];
     maftools = with pkgs; [
