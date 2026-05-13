From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.torch: remove unused astunparse dependency
Date: Wed, 13 May 2026 18:26:51 +0000
Message-ID: <519874.patch.10ef71939894@nixpkgs.nixlore.dev>
In-Reply-To: <519874@nixpkgs.nixlore.dev>
References: <519874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519874/commits/10ef71939894ab0510a56bee5d60288ff0bde950
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It was removed in https://github.com/pytorch/pytorch/commit/af3d06909400413801b726a96f3ff52b5ee9ebb5
---
 pkgs/development/python-modules/torch/source/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/torch/source/default.nix b/pkgs/development/python-modules/torch/source/default.nix
index d9a475d7512e..c9246b236e2a 100644
--- a/pkgs/development/python-modules/torch/source/default.nix
+++ b/pkgs/development/python-modules/torch/source/default.nix
@@ -48,7 +48,6 @@
   llvmPackages,
 
   # dependencies
-  astunparse,
   binutils,
   expecttest,
   filelock,
@@ -620,7 +619,6 @@ buildPythonPackage.override { inherit stdenv; } (finalAttrs: {
     "sympy"
   ];
   dependencies = [
-    astunparse
     expecttest
     filelock
     fsspec
