From: "Sean Gilligan" <sean@msgilligan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] igraph: remove unused fop dependency
Date: Thu, 21 May 2026 19:12:17 +0000
Message-ID: <522762.patch.0a4c158427a9@nixpkgs.nixlore.dev>
In-Reply-To: <522762@nixpkgs.nixlore.dev>
References: <522762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522762/commits/0a4c158427a9f0ff08d6bb46d9d133be1093ae84
X-GitHub-Login: msgilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FOP is only used if the "pdf" CMake target is invoked, so
we can remove the fop input with no effect.
---
 pkgs/by-name/ig/igraph/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ig/igraph/package.nix b/pkgs/by-name/ig/igraph/package.nix
index 046952aee7c0..fc9e84a52608 100644
--- a/pkgs/by-name/ig/igraph/package.nix
+++ b/pkgs/by-name/ig/igraph/package.nix
@@ -7,7 +7,6 @@
   blas,
   cmake,
   flex,
-  fop,
   glpk,
   gmp,
   lapack,
@@ -48,7 +47,6 @@ stdenv.mkDerivation (finalAttrs: {
     bison
     cmake
     flex
-    fop
     libxml2
     libxslt
     pkg-config
