From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] rPackages.Rsubread: fix dependencies
Date: Fri, 10 Jul 2026 20:13:50 +0000
Message-ID: <540492.patch.aa14df8eb5a8@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/aa14df8eb5a8e89df97a513d44215514cb8f09dc
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 8949d97fe258..e38e53eb8abe 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -481,8 +481,7 @@ let
     Rlibeemd = [ pkgs.gsl ]; # for gsl-config
     Rmpi = [ pkgs.prrte ];
     Rpoppler = [ pkgs.pkg-config ];
-    Rsubbotools = [ pkgs.gsl ];
-    Rsubread = [ pkgs.zlib.dev ];
+    Rsubbotools = [ pkgs.gsl ]; # for gsl-config
     Rsymphony = [ pkgs.pkg-config ];
     SAVE = with pkgs; [
       zlib
@@ -1158,6 +1157,7 @@ let
     ];
     Rserve = [ pkgs.openssl ];
     Rssa = [ pkgs.fftw ];
+    Rsubread = [ pkgs.zlib ];
     Rsymphony = with pkgs; [
       symphony
       doxygen
