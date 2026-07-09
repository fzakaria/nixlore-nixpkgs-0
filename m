From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/42] rPackages.bioacoustics: fix dependencies
Date: Thu, 09 Jul 2026 14:50:07 +0000
Message-ID: <540016.patch.5eb0db140c3a@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/5eb0db140c3a5c5283b75755a0a41ef277e07463
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 28d5d5aa889d..226a6ccc6e18 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -457,10 +457,7 @@ let
       ncurses
       gsl
     ];
-    bioacoustics = [
-      pkgs.fftw.dev
-      pkgs.cmake
-    ];
+    bioacoustics = [ pkgs.cmake ];
     bigGP = [ pkgs.mpi ];
     bigrquerystorage = with pkgs; [
       grpc
@@ -1095,6 +1092,7 @@ let
       zlib.dev
       zstd.dev
     ];
+    bioacoustics = [ pkgs.fftw ];
     blosc = [ pkgs.c-blosc ];
     curl = [ pkgs.curl ];
     EHRmuse = [ pkgs.gsl.dev ];
