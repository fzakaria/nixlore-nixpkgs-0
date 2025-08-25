From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] python3Packages.llama-index-embeddings-ollama: fix build by setting hatchling as build-system
Date: Mon, 25 Aug 2025 03:06:35 +0000
Message-ID: <436656.patch.b34b2af049e4@nixpkgs.nixlore.dev>
In-Reply-To: <436656@nixpkgs.nixlore.dev>
References: <436656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436656/commits/b34b2af049e4983b7298102aeccd8a2a66ad6c1c
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-embeddings-ollama/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-embeddings-ollama/default.nix b/pkgs/development/python-modules/llama-index-embeddings-ollama/default.nix
index b6e00c2d616c..e912fba6adca 100644
--- a/pkgs/development/python-modules/llama-index-embeddings-ollama/default.nix
+++ b/pkgs/development/python-modules/llama-index-embeddings-ollama/default.nix
@@ -4,7 +4,7 @@
   fetchPypi,
   llama-index-core,
   ollama,
-  poetry-core,
+  hatchling,
   pythonOlder,
 }:
 
@@ -23,7 +23,7 @@ buildPythonPackage rec {
 
   pythonRelaxDeps = [ "ollama" ];
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     llama-index-core
