From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.llama-index-embeddings-ollama: remove diabled
Date: Mon, 17 Nov 2025 22:01:10 +0000
Message-ID: <462711.patch.2b29c5cab479@nixpkgs.nixlore.dev>
In-Reply-To: <462711@nixpkgs.nixlore.dev>
References: <462711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462711/commits/2b29c5cab47900e7416834747e61fc7445a6d4bd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removed the pythonOlder restriction for version 3.9.
---
 .../python-modules/llama-index-embeddings-ollama/default.nix   | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-embeddings-ollama/default.nix b/pkgs/development/python-modules/llama-index-embeddings-ollama/default.nix
index 01b36ff27912..ef279d274def 100644
--- a/pkgs/development/python-modules/llama-index-embeddings-ollama/default.nix
+++ b/pkgs/development/python-modules/llama-index-embeddings-ollama/default.nix
@@ -6,7 +6,6 @@
   llama-index-core,
   ollama,
   pytest-asyncio,
-  pythonOlder,
 }:
 
 buildPythonPackage rec {
@@ -14,8 +13,6 @@ buildPythonPackage rec {
   version = "0.8.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchPypi {
     pname = "llama_index_embeddings_ollama";
     inherit version;
