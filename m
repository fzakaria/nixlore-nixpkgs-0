From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-core: 0.14.25 -> 0.14.26
Date: Sat, 14 Nov 2026 04:47:12 +0000
Message-ID: <587966.patch.cac73382bb32@nixpkgs.nixlore.dev>
In-Reply-To: <587966@nixpkgs.nixlore.dev>
References: <587966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587966/commits/cac73382bb32d48173875f0a8ce2b75ca7ef3bf4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-index-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-core/default.nix b/pkgs/development/python-modules/llama-index-core/default.nix
index cc0a0de38ada..04475081f57c 100644
--- a/pkgs/development/python-modules/llama-index-core/default.nix
+++ b/pkgs/development/python-modules/llama-index-core/default.nix
@@ -41,14 +41,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-core";
-  version = "0.14.25";
+  version = "0.14.26";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "run-llama";
     repo = "llama_index";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JHrDxjXfQmrdNL9PmQvUzupg7su4ShwtVaCHsJjKIgo=";
+    hash = "sha256-lQULiGURuEhY740313+CWtvv9xxEJ8puRy8hcFRi0gI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/${finalAttrs.pname}";
