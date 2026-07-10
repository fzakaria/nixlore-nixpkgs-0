From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] rPackages.Rserve: fix dependencies
Date: Fri, 10 Jul 2026 20:13:48 +0000
Message-ID: <540492.patch.be6b7cce0aeb@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/be6b7cce0aebe71dd49b21e2a095f9e611f6f335
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3b3272f927bd..db945705e467 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -481,7 +481,6 @@ let
     Rlibeemd = [ pkgs.gsl ]; # for gsl-config
     Rmpi = [ pkgs.prrte ];
     Rpoppler = [ pkgs.pkg-config ];
-    Rserve = [ pkgs.openssl ];
     Rssa = [ pkgs.fftw.dev ];
     Rsubbotools = [ pkgs.gsl ];
     Rsubread = [ pkgs.zlib.dev ];
@@ -1158,6 +1157,7 @@ let
       xz
       zlib
     ];
+    Rserve = [ pkgs.openssl ];
     Rsymphony = with pkgs; [
       symphony
       doxygen
