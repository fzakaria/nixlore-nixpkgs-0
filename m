From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-pathfinder: 1.8.6 -> 1.9.0
Date: Sat, 14 Nov 2026 10:37:55 +0000
Message-ID: <588061.patch.92dd8f8e45aa@nixpkgs.nixlore.dev>
In-Reply-To: <588061@nixpkgs.nixlore.dev>
References: <588061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588061/commits/92dd8f8e45aa54e0c65e4ee43067c041d48bb7aa
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/NVIDIA/cuda-python/compare/cuda-pathfinder-v1.8.6...cuda-pathfinder-v1.9.0

Changelog: https://nvidia.github.io/cuda-python/cuda-pathfinder/1.9.0/release/1.9.0-notes.html
---
 pkgs/development/python-modules/cuda-pathfinder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-pathfinder/default.nix b/pkgs/development/python-modules/cuda-pathfinder/default.nix
index aaf533a1ac14..52de9ebe94bc 100644
--- a/pkgs/development/python-modules/cuda-pathfinder/default.nix
+++ b/pkgs/development/python-modules/cuda-pathfinder/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cuda-pathfinder";
-  version = "1.8.6";
+  version = "1.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
       sed -i 's/^ref-names: .*$/ref-names: tag: cuda-pathfinder-v${finalAttrs.version}/' "$out/.git_archival.txt"
       grep -qx 'ref-names: tag: cuda-pathfinder-v${finalAttrs.version}' "$out/.git_archival.txt"
     '';
-    hash = "sha256-XC5R90aGMP01xip+VBaar3pVYaB27veme5d3SEpHvSM=";
+    hash = "sha256-u3gS94JIqBEdOd/tx4A2GlGieliC4d6mMnFo4jJVl2U=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cuda_pathfinder";
