From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-cccl: 1.2.0 -> 1.2.1
Date: Tue, 29 Sep 2026 23:04:09 +0000
Message-ID: <568418.patch.dd79ab9bf2f8@nixpkgs.nixlore.dev>
In-Reply-To: <568418@nixpkgs.nixlore.dev>
References: <568418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568418/commits/dd79ab9bf2f8ecc90a973555de1382013ead1064
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cccl/compare/python-1.2.0...python-1.2.1

Changelog: https://github.com/NVIDIA/cccl/releases/tag/python-1.2.1
---
 pkgs/development/python-modules/cuda-cccl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-cccl/default.nix b/pkgs/development/python-modules/cuda-cccl/default.nix
index 92785a0ea478..fc6d067b7a45 100644
--- a/pkgs/development/python-modules/cuda-cccl/default.nix
+++ b/pkgs/development/python-modules/cuda-cccl/default.nix
@@ -30,7 +30,7 @@
 
 buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
   pname = "cuda-cccl";
-  version = "1.2.0";
+  version = "1.2.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -38,7 +38,7 @@ buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs
     owner = "NVIDIA";
     repo = "cccl";
     tag = "python-${finalAttrs.version}";
-    hash = "sha256-0Qsf3l9VvSxYVVWQG0ST7S33s7LdsNyWoV6Q2f0Ru6o=";
+    hash = "sha256-GyZD6YGqZNS3HDuhv0Y286LtisqqxHLr8SlGee5rXlw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/python/cuda_cccl";
