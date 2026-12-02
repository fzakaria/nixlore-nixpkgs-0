From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.compressed-tensors: now actively maintained by vllm-project
Date: Wed, 02 Dec 2026 22:20:59 +0000
Message-ID: <596833.patch.c1b4fb846c33@nixpkgs.nixlore.dev>
In-Reply-To: <596833@nixpkgs.nixlore.dev>
References: <596833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596833/commits/c1b4fb846c33c10afbce0871a8796bc01371d792
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2f696bf0843390f10cd966efee36fb3102fa6159)
---
 .../python-modules/compressed-tensors/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/compressed-tensors/default.nix b/pkgs/development/python-modules/compressed-tensors/default.nix
index 33b5fea6eb02..b5d58068af42 100644
--- a/pkgs/development/python-modules/compressed-tensors/default.nix
+++ b/pkgs/development/python-modules/compressed-tensors/default.nix
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
 
   # Release on PyPI is missing the `utils` directory, which `setup.py` wants to import
   src = fetchFromGitHub {
-    owner = "neuralmagic";
+    owner = "vllm-project";
     repo = "compressed-tensors";
     tag = finalAttrs.version;
     hash = "sha256-cbHP2YZgG0UY+rrcOKKwtgwga2pEZaEEMoJqq57pFb0=";
@@ -171,8 +171,8 @@ buildPythonPackage (finalAttrs: {
 
   meta = {
     description = "Safetensors extension to efficiently store sparse quantized tensors on disk";
-    homepage = "https://github.com/neuralmagic/compressed-tensors";
-    changelog = "https://github.com/neuralmagic/compressed-tensors/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/vllm-project/compressed-tensors";
+    changelog = "https://github.com/vllm-project/compressed-tensors/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ sarahec ];
   };
