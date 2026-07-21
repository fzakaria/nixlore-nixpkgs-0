From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages.{minimaxALT,netboost,impARI,telegramR}: fix build
Date: Tue, 21 Jul 2026 15:38:15 +0000
Message-ID: <544255.patch.c093bf563a39@nixpkgs.nixlore.dev>
In-Reply-To: <544255@nixpkgs.nixlore.dev>
References: <544255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544255/commits/c093bf563a3921878da21a50b3593cb948d1300d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index a7c093f2200c..205ba569066f 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -736,6 +736,7 @@ let
     markets = [ pkgs.gsl ]; # for gsl-config
     mashr = [ pkgs.gsl ]; # for gsl-config via RcppGSL
     mcrPioda = [ pkgs.gsl ]; # for gsl-config
+    minimaxALT = [ pkgs.gsl ]; # for gsl-config via RcppGSL
     mixlink = [ pkgs.gsl ]; # for gsl-config
     mixture = [ pkgs.gsl ]; # for gsl-config
     mmpca = [ pkgs.gsl ]; # for gsl-config via RcppGSL
@@ -751,6 +752,7 @@ let
     n1qn1 = [ pkgs.gfortran ];
     ncdf4 = [ pkgs.netcdf ]; # for nc-config
     neojags = [ pkgs.pkg-config ];
+    netboost = [ pkgs.perl ];
     nloptr = [ pkgs.pkg-config ];
     odbc = [ pkgs.pkg-config ];
     opencv = [ pkgs.pkg-config ];
@@ -1347,6 +1349,7 @@ let
     ];
     imbibe = [ pkgs.zlib ];
     immunoClust = [ pkgs.gsl ];
+    impARI = [ pkgs.boost ];
     interpolation = with pkgs; [
       gmp
       mpfr
@@ -1410,6 +1413,7 @@ let
       xz
     ];
     milorGWAS = [ pkgs.zlib ];
+    minimaxALT = [ pkgs.gsl ];
     mitoClone2 = with pkgs; [
       xz
       bzip2
@@ -1640,6 +1644,7 @@ let
       tcl
       tk
     ];
+    telegramR = [ pkgs.openssl ];
     terra = with pkgs; [
       proj
       sqlite
