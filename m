From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/26] rPackages.{delta_sharing,dwg2geo,foresightr,freestiler,polyglotSQL}: fix build
Date: Tue, 20 Oct 2026 12:02:54 +0000
Message-ID: <576371.patch.659797a5b078@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/659797a5b07829551fc5cf3f8272eca9e4ca0b2c
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 7ea673d76a0c..6faaf3328a4c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -678,9 +678,17 @@ let
       cargo
       rustc
     ];
+    delta_sharing = with pkgs; [
+      cargo
+      rustc
+    ];
     diseq = [ pkgs.gsl ]; # for gsl-config
     diversitree = [ pkgs.gsl ]; # for gsl-config
     drogonR = [ pkgs.pkg-config ];
+    dwg2geo = with pkgs; [
+      cargo
+      rustc
+    ];
     dynr = [ pkgs.gsl ]; # for gsl-config
     eaf = [ pkgs.gsl ]; # for gsl-config
     econetwork = [ pkgs.gsl ]; # for gsl-config via RcppGSL
@@ -717,12 +725,20 @@ let
     flan = [ pkgs.gsl ]; # for gsl-config
     flint = [ pkgs.pkg-config ];
     flowPeaks = [ pkgs.gsl ]; # for gsl-config
+    foresightr = with pkgs; [
+      cargo
+      rustc
+    ];
     fozziejoin = with pkgs; [
       cargo
       rustc
     ];
     frailtyMMpen = [ pkgs.gsl ]; # for gsl-config
     fraq = [ pkgs.pkg-config ];
+    freestiler = with pkgs; [
+      cargo
+      rustc
+    ];
     fru = with pkgs; [
       cargo
       rustc
@@ -897,6 +913,10 @@ let
     pexm = [ pkgs.jags ];
     phytools = [ pkgs.which ];
     png = [ pkgs.libpng ]; # for libpng-config
+    polyglotSQL = with pkgs; [
+      cargo
+      rustc
+    ];
     protolite = [ pkgs.protobuf ];
     prqlr = with pkgs; [
       cargo
