From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 057/100] rPackages.Rssa: fix dependencies
Date: Fri, 10 Jul 2026 20:13:49 +0000
Message-ID: <540492.patch.d90bd9edca1c@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/d90bd9edca1c4d8d742a9e7d35879dba7a4f1f04
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index db945705e467..8949d97fe258 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -481,7 +481,6 @@ let
     Rlibeemd = [ pkgs.gsl ]; # for gsl-config
     Rmpi = [ pkgs.prrte ];
     Rpoppler = [ pkgs.pkg-config ];
-    Rssa = [ pkgs.fftw.dev ];
     Rsubbotools = [ pkgs.gsl ];
     Rsubread = [ pkgs.zlib.dev ];
     Rsymphony = [ pkgs.pkg-config ];
@@ -1158,6 +1157,7 @@ let
       zlib
     ];
     Rserve = [ pkgs.openssl ];
+    Rssa = [ pkgs.fftw ];
     Rsymphony = with pkgs; [
       symphony
       doxygen
