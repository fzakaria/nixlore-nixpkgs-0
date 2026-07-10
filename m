From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] rPackages.TDA: fix dependencies
Date: Fri, 10 Jul 2026 20:13:54 +0000
Message-ID: <540492.patch.902a40cd5e6b@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/902a40cd5e6bb7b9de10368ac73b0fe490f7fdea
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 5a513dfbeee9..6f2d69416855 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -497,7 +497,6 @@ let
     SimInf = [ pkgs.gsl ]; # for gsl-config
     SuperGauss = [ pkgs.pkg-config ];
     SymTS = [ pkgs.gsl ]; # for gsl-config
-    TDA = [ pkgs.gmp ];
     V8 = [ pkgs.pkg-config ];
     VBLPCM = [ pkgs.gsl ];
     XBRL = with pkgs; [
@@ -1177,6 +1176,7 @@ let
     SuperGauss = [ pkgs.fftw ];
     SynExtend = [ pkgs.zlib.dev ];
     TAQMNGR = [ pkgs.zlib ];
+    TDA = [ pkgs.gmp ];
     TransView = with pkgs; [
       xz.dev
       bzip2.dev
