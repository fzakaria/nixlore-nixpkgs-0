From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ucx: 1.22.0 -> 1.23.2
Date: Mon, 16 Nov 2026 00:03:41 +0000
Message-ID: <588811.patch.c424ced79de0@nixpkgs.nixlore.dev>
In-Reply-To: <588811@nixpkgs.nixlore.dev>
References: <588811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588811/commits/c424ced79de0e42bb6d441a4f342a5ba21165967
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openucx/ucx/compare/v1.22.0...v1.23.2

Changelog: https://github.com/openucx/ucx/releases/tag/v1.23.2
---
 pkgs/by-name/uc/ucx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uc/ucx/package.nix b/pkgs/by-name/uc/ucx/package.nix
index 14f7f50babb8..5d3826f5189a 100644
--- a/pkgs/by-name/uc/ucx/package.nix
+++ b/pkgs/by-name/uc/ucx/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   strictDeps = true;
 
   pname = "ucx";
-  version = "1.22.0";
+  version = "1.23.2";
 
   src = fetchFromGitHub {
     owner = "openucx";
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     # Otherwise compilation fails with:
     #   fatal error: gpunetio/common/doca_gpunetio_verbs_def.h: No such file or directory
     fetchSubmodules = true;
-    hash = "sha256-R/uUjkYLPtY9c3vZWrkzKaSgK9Z/cppJCwQ1V1cuwPc=";
+    hash = "sha256-eQFUoVtcLRRnNn5Zyp0FcLTWOLWx5m+fU93YxURg+b0=";
   };
 
   # UCX uses the `#pragma omp master` declaration which is deprecated since
