From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/42] rPackages.magick: fix dependencies
Date: Thu, 09 Jul 2026 14:50:01 +0000
Message-ID: <540016.patch.f9cd3fa282c6@nixpkgs.nixlore.dev>
In-Reply-To: <540016@nixpkgs.nixlore.dev>
References: <540016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540016/commits/f9cd3fa282c6d76532cd51c5d52956ba52253799
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index ade82f8e634b..dda7b14d64df 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -663,7 +663,7 @@ let
       pkgs.zlib.dev
       pkgs.bzip2.dev
     ];
-    magick = [ pkgs.imagemagick.dev ];
+    magick = [ pkgs.pkg-config ];
     ModelMetrics = lib.optional stdenv.hostPlatform.isDarwin pkgs.llvmPackages.openmp;
     mvabund = [ pkgs.gsl ];
     mcrPioda = [ pkgs.gsl ];
@@ -1258,7 +1258,7 @@ let
       opencv
     ];
     lwgeom = [ pkgs.proj ];
-    magick = [ pkgs.pkg-config ];
+    magick = [ pkgs.imagemagick ];
     mwaved = [ pkgs.pkg-config ];
     nloptr = [ pkgs.nlopt ];
     odbc = [ pkgs.pkg-config ];
