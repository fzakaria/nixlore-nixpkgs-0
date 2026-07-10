From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] rPackages.ggiraph: fix dependencies
Date: Fri, 10 Jul 2026 20:14:23 +0000
Message-ID: <540492.patch.9e1e37c093a8@nixpkgs.nixlore.dev>
In-Reply-To: <540492@nixpkgs.nixlore.dev>
References: <540492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540492/commits/9e1e37c093a849ff83e3df0fd1e6f539c81e6d8a
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 205010be620c..f6934a7fed7a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -634,7 +634,6 @@ let
     gdalraster = [ pkgs.pkg-config ];
     gdtools = [ pkgs.pkg-config ];
     gert = [ pkgs.pkg-config ];
-    ggiraph = [ pkgs.libpng.dev ];
     gglinedensity = [ pkgs.cargo ];
     git2r = with pkgs; [
       zlib.dev
@@ -1305,6 +1304,7 @@ let
       ];
     gert = [ pkgs.libgit2 ];
     gfilogisreg = [ pkgs.gmp.dev ];
+    ggiraph = [ pkgs.libpng ];
     gmp = [ pkgs.gmp ];
     gpg = [ pkgs.gpgme ];
     gpuMagic = [ pkgs.ocl-icd ];
