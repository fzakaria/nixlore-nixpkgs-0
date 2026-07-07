From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/47] rPackages.{minimaxALT,netboost,impARI,telegramR}: fix build
Date: Tue, 07 Jul 2026 15:56:48 +0000
Message-ID: <539315.patch.4959772f70e6@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/4959772f70e61063d42c70c4cf5616e9f910f3af
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2798a8eac38d..7437b3a41353 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -761,6 +761,7 @@ let
     markets = [ pkgs.gsl ]; # for gsl-config
     mashr = [ pkgs.gsl ]; # for gsl-config via RcppGSL
     mcrPioda = [ pkgs.gsl ]; # for gsl-config
+    minimaxALT = [ pkgs.gsl ]; # for gsl-config via RcppGSL
     mixlink = [ pkgs.gsl ]; # for gsl-config
     mixture = [ pkgs.gsl ]; # for gsl-config
     mmpca = [ pkgs.gsl ]; # for gsl-config via RcppGSL
@@ -776,6 +777,7 @@ let
     n1qn1 = [ pkgs.gfortran ];
     ncdf4 = [ pkgs.netcdf ]; # for nc-config
     neojags = [ pkgs.pkg-config ];
+    netboost = [ pkgs.perl ];
     nloptr = [ pkgs.pkg-config ];
     npRmpi = with pkgs; [
       pkg-config
@@ -1402,6 +1404,7 @@ let
     ];
     imbibe = [ pkgs.zlib ];
     immunoClust = [ pkgs.gsl ];
+    impARI = [ pkgs.boost ];
     interpolation = with pkgs; [
       gmp
       mpfr
@@ -1465,6 +1468,7 @@ let
       xz
     ];
     milorGWAS = [ pkgs.zlib ];
+    minimaxALT = [ pkgs.gsl ];
     mitoClone2 = with pkgs; [
       xz
       bzip2
@@ -1697,6 +1701,7 @@ let
       tcl
       tk
     ];
+    telegramR = [ pkgs.openssl ];
     terra = with pkgs; [
       proj
       sqlite
