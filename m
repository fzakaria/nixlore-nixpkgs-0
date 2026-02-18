From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lm-eval: 0.4.10 -> 0.4.11
Date: Wed, 18 Feb 2026 01:51:34 +0000
Message-ID: <491573.patch.4c7a8b6fdff5@nixpkgs.nixlore.dev>
In-Reply-To: <491573@nixpkgs.nixlore.dev>
References: <491573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491573/commits/4c7a8b6fdff545eedb10f60a906f74c5fc6ab1e2
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lm-eval/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/lm-eval/default.nix b/pkgs/development/python-modules/lm-eval/default.nix
index c1befc184c8d..fb863b2add6f 100644
--- a/pkgs/development/python-modules/lm-eval/default.nix
+++ b/pkgs/development/python-modules/lm-eval/default.nix
@@ -28,7 +28,6 @@
 
   # optional-dependencies
   aiohttp,
-  hf-transfer,
   immutabledict,
   langdetect,
   librosa,
@@ -54,14 +53,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lm-eval";
-  version = "0.4.10";
+  version = "0.4.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "EleutherAI";
     repo = "lm-evaluation-harness";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+fVLpJ/wzFyQJkdlHTirTNrtWg7Vn26kU0OV4+oDJXA=";
+    hash = "sha256-+zhZ+I+gzoF7g0xYvlPbZFcFy2PuFOgNTFLvbmdE1R0=";
   };
 
   build-system = [
@@ -104,7 +103,6 @@ buildPythonPackage (finalAttrs: {
       torch
       transformers
     ];
-    hf_transfer = [ hf-transfer ];
     ifeval = [
       immutabledict
       langdetect
@@ -133,7 +131,6 @@ buildPythonPackage (finalAttrs: {
     # - math
     # - multilingual
     # - ruler
-    # - sae_lens
     # - sparsify
     # - tasks
     # - unitxt
