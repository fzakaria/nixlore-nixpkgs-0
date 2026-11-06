From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-pathfinder: 1.8.5 -> 1.8.6
Date: Fri, 06 Nov 2026 17:11:35 +0000
Message-ID: <584093.patch.aaba8992543a@nixpkgs.nixlore.dev>
In-Reply-To: <584093@nixpkgs.nixlore.dev>
References: <584093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584093/commits/aaba8992543ad4023e153210cc2df09fe6188511
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cuda-python/compare/cuda-pathfinder-v1.8.5...cuda-pathfinder-v1.8.6

Changelog: https://nvidia.github.io/cuda-python/cuda-pathfinder/1.8.6/release/1.8.6-notes.html
---
 pkgs/development/python-modules/cuda-pathfinder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-pathfinder/default.nix b/pkgs/development/python-modules/cuda-pathfinder/default.nix
index 0d8a909148cd..0dfd7e8ce693 100644
--- a/pkgs/development/python-modules/cuda-pathfinder/default.nix
+++ b/pkgs/development/python-modules/cuda-pathfinder/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cuda-pathfinder";
-  version = "1.8.5";
+  version = "1.8.6";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
       sed -i 's/^ref-names: .*$/ref-names: tag: cuda-pathfinder-v${finalAttrs.version}/' "$out/.git_archival.txt"
       grep -qx 'ref-names: tag: cuda-pathfinder-v${finalAttrs.version}' "$out/.git_archival.txt"
     '';
-    hash = "sha256-WyFS2sxi1xgAU5SeokrPmJtgC1MzCIC4IAwMFOBAT2s=";
+    hash = "sha256-XC5R90aGMP01xip+VBaar3pVYaB27veme5d3SEpHvSM=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cuda_pathfinder";
