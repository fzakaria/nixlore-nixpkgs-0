From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-cpp-python: 0.3.23 -> 0.3.36
Date: Thu, 08 Oct 2026 23:19:32 +0000
Message-ID: <571917.patch.5dad566c693e@nixpkgs.nixlore.dev>
In-Reply-To: <571917@nixpkgs.nixlore.dev>
References: <571917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571917/commits/5dad566c693eafe5045c4b846093314c3d8bbeae
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/abetlen/llama-cpp-python/compare/v0.3.23...v0.3.36
---
 .../python-modules/llama-cpp-python/default.nix        | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-cpp-python/default.nix b/pkgs/development/python-modules/llama-cpp-python/default.nix
index e653fe0c5e36..397186d8024a 100644
--- a/pkgs/development/python-modules/llama-cpp-python/default.nix
+++ b/pkgs/development/python-modules/llama-cpp-python/default.nix
@@ -36,7 +36,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "llama-cpp-python";
-  version = "0.3.23";
+  version = "0.3.36";
   __structuredAttrs = true;
   pyproject = true;
 
@@ -44,7 +44,7 @@ buildPythonPackage (finalAttrs: {
     owner = "abetlen";
     repo = "llama-cpp-python";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-LqSgohfTv02RNZGMjKG0Pq2vHuIX+446uI2Q3KRmnzI=";
+    hash = "sha256-OYmCvd3hvdc7JjmfD5Nxp8l1xFk0vNI7HZsYUBfsnzI=";
     fetchSubmodules = true;
   };
 
@@ -108,6 +108,12 @@ buildPythonPackage (finalAttrs: {
     # tries to download model from huggingface-hub
     "test_real_model"
     "test_real_llama"
+    "test_recurrent_model_prompt_cache_reset"
+    "test_hybrid_model_prompt_cache_reset"
+    "test_exact_cached_prompt_reuse_matches_fresh"
+    "test_loaded_exact_cached_prompt_reuse_matches_fresh"
+    "test_ram_cache_exact_prompt_hit_matches_fresh"
+    "test_shorter_prompt_prefix_reuse_matches_fresh"
   ];
 
   pythonImportsCheck = lib.optionals (!cudaSupport) [
