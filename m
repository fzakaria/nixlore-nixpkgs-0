From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/26] rPackages.{rpic,scanr,sezgi}: fix build
Date: Tue, 20 Oct 2026 12:02:49 +0000
Message-ID: <576371.patch.f0e73e45cd14@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/f0e73e45cd1496959c0b1ea8c1fa80109cb85945
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2fe695f62caa..d0d0a2604acb 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -911,6 +911,10 @@ let
       cargo
       rustc
     ];
+    rpic = with pkgs; [
+      cargo
+      rustc
+    ];
     rrd = [ pkgs.pkg-config ];
     rsamplr = with pkgs; [
       cargo
@@ -943,6 +947,10 @@ let
       rustc
     ];
     sbrl = [ pkgs.gsl ]; # for gsl-config
+    scanr = with pkgs; [
+      cargo
+      rustc
+    ];
     sceua = with pkgs; [
       cargo
       rustc
@@ -952,6 +960,7 @@ let
       which
     ];
     scorematchingad = [ pkgs.cmake ];
+    sezgi = [ pkgs.cargo ];
     sf = with pkgs; [
       pkg-config
       gdal # for gdal-config
