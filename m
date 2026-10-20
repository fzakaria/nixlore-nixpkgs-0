From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/26] rPackages.{hobbs,icebergr,ipf,isodistrreg}: fix build
Date: Tue, 20 Oct 2026 12:02:52 +0000
Message-ID: <576371.patch.23c2274f44d1@nixpkgs.nixlore.dev>
In-Reply-To: <576371@nixpkgs.nixlore.dev>
References: <576371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576371/commits/23c2274f44d1464173da5a8c989af372e804abb0
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5bf5a94311d4..6f3be9cbd61d 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -772,18 +772,34 @@ let
       pkgs.which
       pkgs.cmake
     ];
+    hobbs = with pkgs; [
+      cargo
+      rustc
+    ];
     httpuv = [ pkgs.pkg-config ];
     hypergeo2 = [ pkgs.pkg-config ];
     iBMQ = [ pkgs.gsl ]; # for gsl-config
+    icebergr = with pkgs; [
+      cargo
+      rustc
+    ];
     image_textlinedetector = [ pkgs.pkg-config ];
     imager = [ pkgs.pkg-config ];
     immunoClust = [ pkgs.gsl ]; # for gsl-config
     interpolation = [ pkgs.pkg-config ];
+    ipf = with pkgs; [
+      cargo
+      rustc
+    ];
     iscream = with pkgs; [
       pkg-config
       which
     ];
     island = [ pkgs.gsl ]; # for gsl-config
+    isodistrreg = with pkgs; [
+      cargo
+      rustc
+    ];
     jSDM = [ pkgs.gsl ]; # for gsl-config
     jack = [ pkgs.pkg-config ];
     kza = [ pkgs.pkg-config ];
