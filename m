From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gmsh: 4.15.0 -> 4.15.2
Date: Mon, 03 Aug 2026 03:24:54 +0000
Message-ID: <548660.patch.2dc10464345f@nixpkgs.nixlore.dev>
In-Reply-To: <548660@nixpkgs.nixlore.dev>
References: <548660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548660/commits/2dc10464345f0c9274dfdaa96978f8a7897ea1e5
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Releases:
- https://gitlab.onelab.info/gmsh/gmsh/-/releases/gmsh_4_15_1
- https://gitlab.onelab.info/gmsh/gmsh/-/releases/gmsh_4_15_2
---
 pkgs/by-name/gm/gmsh/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gm/gmsh/package.nix b/pkgs/by-name/gm/gmsh/package.nix
index 2f457cb5239d..c475e27eb881 100644
--- a/pkgs/by-name/gm/gmsh/package.nix
+++ b/pkgs/by-name/gm/gmsh/package.nix
@@ -33,11 +33,11 @@ assert (!blas.isILP64) && (!lapack.isILP64);
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gmsh";
-  version = "4.15.0";
+  version = "4.15.2";
 
   src = fetchurl {
     url = "https://gmsh.info/src/gmsh-${finalAttrs.version}-source.tgz";
-    hash = "sha256-q7JjJxW9fQEw3tcUT9YmNjXNfeqIO432G6TaWM5qHf4=";
+    hash = "sha256-vj9m8iXSe6n6AU8H6DFpKF2ooFGw6KtxA9iAZrOb3T4=";
   };
 
   nativeBuildInputs = [
