From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-pathfinder: 1.9.0 -> 1.9.1
Date: Sat, 28 Nov 2026 10:33:14 +0000
Message-ID: <594531.patch.a083f8b16605@nixpkgs.nixlore.dev>
In-Reply-To: <594531@nixpkgs.nixlore.dev>
References: <594531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594531/commits/a083f8b166059cad45b59d15ef1fb99acba2f494
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cuda-pathfinder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-pathfinder/default.nix b/pkgs/development/python-modules/cuda-pathfinder/default.nix
index 52de9ebe94bc..ae99423a9856 100644
--- a/pkgs/development/python-modules/cuda-pathfinder/default.nix
+++ b/pkgs/development/python-modules/cuda-pathfinder/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cuda-pathfinder";
-  version = "1.9.0";
+  version = "1.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
       sed -i 's/^ref-names: .*$/ref-names: tag: cuda-pathfinder-v${finalAttrs.version}/' "$out/.git_archival.txt"
       grep -qx 'ref-names: tag: cuda-pathfinder-v${finalAttrs.version}' "$out/.git_archival.txt"
     '';
-    hash = "sha256-u3gS94JIqBEdOd/tx4A2GlGieliC4d6mMnFo4jJVl2U=";
+    hash = "sha256-hZtIoPUp0bCjX+jKO7wmyXwBgHfAmq5wE/aLt+Q8SZQ=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cuda_pathfinder";
