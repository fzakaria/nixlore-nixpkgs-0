From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.llama-index-cli: 0.5.5 -> 0.5.6
Date: Thu, 26 Mar 2026 20:55:39 +0000
Message-ID: <503851.patch.90e977ecc330@nixpkgs.nixlore.dev>
In-Reply-To: <503851@nixpkgs.nixlore.dev>
References: <503851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503851/commits/90e977ecc330663f675faf50132e5d7c4bf8f4df
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llama-index-cli/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-cli/default.nix b/pkgs/development/python-modules/llama-index-cli/default.nix
index 527883d53771..c0f0ad00bfcb 100644
--- a/pkgs/development/python-modules/llama-index-cli/default.nix
+++ b/pkgs/development/python-modules/llama-index-cli/default.nix
@@ -6,18 +6,17 @@
   llama-index-core,
   llama-index-embeddings-openai,
   llama-index-llms-openai,
-  llama-index-vector-stores-chroma,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-cli";
-  version = "0.5.5";
+  version = "0.5.6";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_cli";
     inherit (finalAttrs) version;
-    hash = "sha256-ot5aIvZ19gkIyM0f2HPxMs8r/fNGL6ee9fvmuVcnows=";
+    hash = "sha256-ThTQcv6/Ym0F+CHQSoWN6N2cx8mDdmWKCrmEifWmvPc=";
   };
 
   build-system = [ hatchling ];
@@ -26,7 +25,6 @@ buildPythonPackage (finalAttrs: {
     llama-index-core
     llama-index-embeddings-openai
     llama-index-llms-openai
-    llama-index-vector-stores-chroma
   ];
 
   # Tests are only available in the mono repo
