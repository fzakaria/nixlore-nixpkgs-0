From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/47] rPackages.{BinaryDosage,cmtkr,drogonR,lstar}: fix build
Date: Tue, 07 Jul 2026 15:56:43 +0000
Message-ID: <539315.patch.a6f3f5e1a141@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/a6f3f5e1a141203ce921dd739ba89543d13b64f6
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index c58629fba1f6..925ab5733301 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -619,6 +619,7 @@ let
     ];
     diseq = [ pkgs.gsl ]; # for gsl-config
     diversitree = [ pkgs.gsl ]; # for gsl-config
+    drogonR = [ pkgs.pkg-config ];
     dynr = [ pkgs.gsl ]; # for gsl-config
     eaf = [ pkgs.gsl ]; # for gsl-config
     econetwork = [ pkgs.gsl ]; # for gsl-config via RcppGSL
@@ -961,6 +962,7 @@ let
     BayesSAE = [ pkgs.gsl ];
     BayesVarSel = [ pkgs.gsl ];
     BigDataStatMeth = [ pkgs.zlib ];
+    BinaryDosage = [ pkgs.zlib ];
     BitSeq = [ pkgs.zlib ];
     CNEr = with pkgs; [ zlib ];
     Cairo = [ pkgs.cairo ];
@@ -1222,6 +1224,7 @@ let
     cit = [ pkgs.gsl ];
     cld3 = [ pkgs.protobuf ];
     clustermq = [ pkgs.zeromq ];
+    cmtkr = [ pkgs.zlib ];
     cpp11bigwig = [ pkgs.zlib ];
     cpp11qpdf = with pkgs; [
       libjpeg
@@ -1248,6 +1251,10 @@ let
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
@@ -1381,6 +1388,7 @@ let
       cgl
       clp
     ];
+    lstar = [ pkgs.zlib ];
     lwgeom = [ pkgs.proj ];
     mBvs = [ pkgs.gsl ];
     maftools = with pkgs; [
