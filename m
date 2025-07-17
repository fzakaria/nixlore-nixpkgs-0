From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] gmsh: remove redundant enableParalleBuilding
Date: Thu, 17 Jul 2025 09:22:36 +0000
Message-ID: <426043.patch.f02df8c21f6d@nixpkgs.nixlore.dev>
In-Reply-To: <426043@nixpkgs.nixlore.dev>
References: <426043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426043/commits/f02df8c21f6d9f4bf53a74842f1f3b4b75ea2fa6
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gm/gmsh/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
index d0be8fc8fc50..271950d1a087 100644
--- a/pkgs/by-name/gm/gmsh/package.nix
+++ b/pkgs/by-name/gm/gmsh/package.nix
@@ -57,8 +57,6 @@ stdenv.mkDerivation rec {
   ++ lib.optional stdenv.cc.isClang llvmPackages.openmp
   ++ lib.optional enablePython python;
 
-  enableParallelBuilding = true;
-
   patches = [
     (fetchpatch {
       url = "https://gitlab.onelab.info/gmsh/gmsh/-/commit/7d5094fb0a5245cb435afd3f3e8c35e2ecfe70fd.patch";
