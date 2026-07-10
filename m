From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] rPackages.GeneralizedWendland: fix dependencies
Date: Fri, 10 Jul 2026 20:13:14 +0000
Message-ID: <540492.patch.fe69ca383b49@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/fe69ca383b49fe82f808b9bb7084900cd91103c3
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 2248fb95c4b7..0d78e113c3c4 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -425,7 +425,6 @@ let
     CytoML = [ pkgs.libxml2 ]; # for xml2-config
     GLAD = [ pkgs.gsl ]; # for gsl-config
     GPBayes = [ pkgs.gsl ]; # for gsl-config
-    GeneralizedWendland = [ pkgs.gsl ];
     HiCParser = [ pkgs.zlib ];
     HiCseg = [ pkgs.gsl ];
     HilbertVisGUI = with pkgs; [
@@ -1087,6 +1086,7 @@ let
       bzip2.dev
     ];
     GRAB = [ pkgs.zlib.dev ];
+    GeneralizedWendland = [ pkgs.gsl ];
     GeoFIS = with pkgs; [
       mpfr.dev
       gmp.dev
