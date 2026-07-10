From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] rPackages.iBMQ: fix dependencies
Date: Fri, 10 Jul 2026 20:14:32 +0000
Message-ID: <540492.patch.821d14a8cb77@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/821d14a8cb77d9b06066c01666acdb33dc6966fc
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index be0ea5e0016f..e88df648140a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -659,7 +659,7 @@ let
       pkgs.cmake
     ];
     hypergeo2 = [ pkgs.pkg-config ];
-    iBMQ = [ pkgs.gsl ];
+    iBMQ = [ pkgs.gsl ]; # for gsl-config
     image_CannyEdges = with pkgs; [
       fftw.dev
       libpng.dev
@@ -1306,6 +1306,7 @@ let
       gmp
       mpfr
     ];
+    iBMQ = [ pkgs.gsl ];
     igraph = with pkgs; [
       gmp
       libxml2.dev
