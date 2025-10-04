From: "qbisi" <qbisicwate@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] superlu: remove unused lapack
Date: Sat, 04 Oct 2025 01:26:58 +0000
Message-ID: <448396.patch.f2e23a1ac9ba@nixpkgs.nixlore.dev>
In-Reply-To: <448396@nixpkgs.nixlore.dev>
References: <448396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/448396/commits/f2e23a1ac9baec4485779df7bfde4acfa56eb5db
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/su/superlu/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/su/superlu/package.nix b/pkgs/by-name/su/superlu/package.nix
index 6288232a8cd4..a1ea62050191 100644
--- a/pkgs/by-name/su/superlu/package.nix
+++ b/pkgs/by-name/su/superlu/package.nix
@@ -7,11 +7,8 @@
   ninja,
   gfortran,
   blas,
-  lapack,
 }:
 
-assert (!blas.isILP64) && (!lapack.isILP64);
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "superlu";
   version = "7.0.0";
