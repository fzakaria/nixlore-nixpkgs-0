From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] rPackages.TAQMNGR: fix dependencies
Date: Fri, 10 Jul 2026 20:13:53 +0000
Message-ID: <540492.patch.eb068bb55d68@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/eb068bb55d685bdf092542f5d8028f78a7c6f46b
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 18fe4efc15a5..5a513dfbeee9 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -497,7 +497,6 @@ let
     SimInf = [ pkgs.gsl ]; # for gsl-config
     SuperGauss = [ pkgs.pkg-config ];
     SymTS = [ pkgs.gsl ]; # for gsl-config
-    TAQMNGR = [ pkgs.zlib.dev ];
     TDA = [ pkgs.gmp ];
     V8 = [ pkgs.pkg-config ];
     VBLPCM = [ pkgs.gsl ];
@@ -1177,6 +1176,7 @@ let
     Signac = [ pkgs.zlib.dev ];
     SuperGauss = [ pkgs.fftw ];
     SynExtend = [ pkgs.zlib.dev ];
+    TAQMNGR = [ pkgs.zlib ];
     TransView = with pkgs; [
       xz.dev
       bzip2.dev
