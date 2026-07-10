From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] rPackages.gert: fix dependencies
Date: Fri, 10 Jul 2026 20:14:22 +0000
Message-ID: <540492.patch.cb594effbce6@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/cb594effbce6235bda86d1d7b172d507a9d6449d
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index e7b88efe74dd..205010be620c 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -633,7 +633,7 @@ let
     gdalcubes = [ pkgs.pkg-config ];
     gdalraster = [ pkgs.pkg-config ];
     gdtools = [ pkgs.pkg-config ];
-    gert = [ pkgs.libgit2 ];
+    gert = [ pkgs.pkg-config ];
     ggiraph = [ pkgs.libpng.dev ];
     gglinedensity = [ pkgs.cargo ];
     git2r = with pkgs; [
@@ -1303,6 +1303,7 @@ let
         expat
         libxdmcp
       ];
+    gert = [ pkgs.libgit2 ];
     gfilogisreg = [ pkgs.gmp.dev ];
     gmp = [ pkgs.gmp ];
     gpg = [ pkgs.gpgme ];
