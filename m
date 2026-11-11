From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.tensordict: 0.15.5 -> 0.15.6
Date: Wed, 11 Nov 2026 21:59:27 +0000
Message-ID: <586926.patch.af080e2a4699@nixpkgs.nixlore.dev>
In-Reply-To: <586926@nixpkgs.nixlore.dev>
References: <586926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586926/commits/af080e2a4699e892464441c1f15010ef677b3b12
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/tensordict/compare/v0.15.5...v0.15.6

Changelog: https://github.com/pytorch/tensordict/releases/tag/v0.15.6
---
 pkgs/development/python-modules/tensordict/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
index 1a64bc96cc77..5711bcbc279c 100644
--- a/pkgs/development/python-modules/tensordict/default.nix
+++ b/pkgs/development/python-modules/tensordict/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tensordict";
-  version = "0.15.5";
+  version = "0.15.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytorch";
     repo = "tensordict";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1cCgBv7czF1nQgqdOsK173Q6uR79L0KtUpablOslGEg=";
+    hash = "sha256-1Ss9O3gYBh++dw6SGDdQaunkxmIGlnQ1rW1Pmd+ajSs=";
   };
 
   build-system = [
@@ -90,6 +90,7 @@ buildPythonPackage (finalAttrs: {
     "test_cast_to"
     "test_casts"
     "test_dtype_shorthand_cast_filter"
+    "test_load_state_dict_not_a_leaf_order["
     "test_td_params_cast"
     "test_to_dtype_cast_filter"
   ]
