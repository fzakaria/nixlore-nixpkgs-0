From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.cuda-pathfinder: 1.8.2 -> 1.8.3
Date: Mon, 12 Oct 2026 06:14:02 +0000
Message-ID: <573076.patch.22b4ea48a62d@nixpkgs.nixlore.dev>
In-Reply-To: <573076@nixpkgs.nixlore.dev>
References: <573076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573076/commits/22b4ea48a62de9fe68e32170946a48180adbbff4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cuda-pathfinder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cuda-pathfinder/default.nix b/pkgs/development/python-modules/cuda-pathfinder/default.nix
index 224181c640ee..92013d7cec3e 100644
--- a/pkgs/development/python-modules/cuda-pathfinder/default.nix
+++ b/pkgs/development/python-modules/cuda-pathfinder/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cuda-pathfinder";
-  version = "1.8.2";
+  version = "1.8.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -22,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "NVIDIA";
     repo = "cuda-python";
     tag = "cuda-pathfinder-v${finalAttrs.version}";
-    hash = "sha256-L+s93pH+tIAReIjRwQEoUHub21/P9WyDKKc6+siVbLs=";
+    hash = "sha256-QpfjtVZpNAa8R5ZyGJO7W0PGorWE/wnpUKCEyBQbYI8=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/cuda_pathfinder";
