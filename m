From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/26] rPackages.{mRpostman,marcxmlr,misha}: fix build
Date: Tue, 20 Oct 2026 12:02:51 +0000
Message-ID: <576371.patch.958ade548cb4@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/958ade548cb4a7f6433f3a0bc4f0e14ba6fcb6be
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index bd4ff06a2fef..5bf5a94311d4 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -811,6 +811,7 @@ let
       geos # for geos-config
     ];
     magick = [ pkgs.pkg-config ];
+    marcxmlr = [ pkgs.pkg-config ];
     markets = [ pkgs.gsl ]; # for gsl-config
     mashr = [ pkgs.gsl ]; # for gsl-config via RcppGSL
     mcrPioda = [ pkgs.gsl ]; # for gsl-config
@@ -1540,6 +1541,7 @@ let
     lstar = [ pkgs.zlib ];
     lwgeom = [ pkgs.proj ];
     mBvs = [ pkgs.gsl ];
+    mRpostman = [ pkgs.curl ];
     maftools = with pkgs; [
       zlib
       bzip2
@@ -1547,6 +1549,7 @@ let
     ];
     magick = [ pkgs.imagemagick ];
     mappoly = [ pkgs.zlib ];
+    marcxmlr = [ pkgs.libxml2 ];
     markets = [ pkgs.gsl ];
     matchingMarkets = [ pkgs.zlib ];
     methylKit = with pkgs; [
@@ -1556,6 +1559,7 @@ let
     ];
     milorGWAS = [ pkgs.zlib ];
     minimaxALT = [ pkgs.gsl ];
+    misha = [ pkgs.zlib ];
     mitoClone2 = with pkgs; [
       xz
       bzip2
