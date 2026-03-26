From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.llama-index: update dependencies
Date: Thu, 26 Mar 2026 20:55:45 +0000
Message-ID: <503851.patch.ae4e95134f6f@nixpkgs.nixlore.dev>
In-Reply-To: <503851@nixpkgs.nixlore.dev>
References: <503851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503851/commits/ae4e95134f6f9da06b14b24f27a12f3206b49659
X-GitHub-Login: artur-sannikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index/default.nix      | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index/default.nix b/pkgs/development/python-modules/llama-index/default.nix
index c0c36f235dd0..89dc79fcbc18 100644
--- a/pkgs/development/python-modules/llama-index/default.nix
+++ b/pkgs/development/python-modules/llama-index/default.nix
@@ -4,12 +4,8 @@
   llama-index-cli,
   llama-index-core,
   llama-index-embeddings-openai,
-  llama-index-indices-managed-llama-cloud,
-  llama-index-legacy,
   llama-index-llms-openai,
-  llama-index-multi-modal-llms-openai,
-  llama-index-readers-file,
-  llama-index-readers-llama-parse,
+  nltk,
 }:
 
 buildPythonPackage {
@@ -21,21 +17,14 @@ buildPythonPackage {
 
   build-system = [ hatchling ];
 
-  pythonRelaxDeps = [
-    "llama-index-core"
-    "llama-index-multi-modal-llms-openai"
-  ];
+  pythonRelaxDeps = [ "llama-index-core" ];
 
   dependencies = [
     llama-index-cli
     llama-index-core
     llama-index-embeddings-openai
-    llama-index-indices-managed-llama-cloud
-    llama-index-legacy
     llama-index-llms-openai
-    llama-index-multi-modal-llms-openai
-    llama-index-readers-file
-    llama-index-readers-llama-parse
+    nltk
   ];
 
   pythonImportsCheck = [ "llama_index" ];
