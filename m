From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.cuda-pathfinder: 1.8.4 -> 1.8.5
Date: Sun, 01 Nov 2026 16:06:46 +0000
Message-ID: <581817.patch.3a21c169849d@nixpkgs.nixlore.dev>
In-Reply-To: <581817@nixpkgs.nixlore.dev>
References: <581817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581817/commits/3a21c169849dfe64f2b8ed86e6580c3b22d42559
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cuda-python/compare/cuda-pathfinder-v1.8.4...cuda-pathfinder-v1.8.5

Changelog: https://nvidia.github.io/cuda-python/cuda-pathfinder/1.8.5/release/1.8.5-notes.html
---
 pkgs/development/python-modules/cuda-pathfinder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-pathfinder/default.nix b/pkgs/development/python-modules/cuda-pathfinder/default.nix
index 7980f2909b20..83dd01980ac8 100644
--- a/pkgs/development/python-modules/cuda-pathfinder/default.nix
+++ b/pkgs/development/python-modules/cuda-pathfinder/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cuda-pathfinder";
-  version = "1.8.4";
+  version = "1.8.5";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
       sed -i 's/^ref-names: .*$/ref-names: tag: cuda-pathfinder-v${finalAttrs.version}/' "$out/.git_archival.txt"
       grep -qx 'ref-names: tag: cuda-pathfinder-v${finalAttrs.version}' "$out/.git_archival.txt"
     '';
-    hash = "sha256-gfnensDuY7PnwGlzKx6wiCW1Pe0UZVMM40XmooQfa2o=";
+    hash = "sha256-WyFS2sxi1xgAU5SeokrPmJtgC1MzCIC4IAwMFOBAT2s=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cuda_pathfinder";
