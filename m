From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.llama-index-embeddings-openai: 0.6.0 -> 0.7.0
Date: Thu, 01 Oct 2026 23:06:28 +0000
Message-ID: <569223.patch.f5427b10026d@nixpkgs.nixlore.dev>
In-Reply-To: <569223@nixpkgs.nixlore.dev>
References: <569223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569223/commits/f5427b10026d1b28ce861d5fe2a71d84eb3887ed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-embeddings-openai/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-embeddings-openai/default.nix b/pkgs/development/python-modules/llama-index-embeddings-openai/default.nix
index c46ea3491bca..c125786a6190 100644
--- a/pkgs/development/python-modules/llama-index-embeddings-openai/default.nix
+++ b/pkgs/development/python-modules/llama-index-embeddings-openai/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-embeddings-openai";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_embeddings_openai";
     inherit (finalAttrs) version;
-    hash = "sha256-6z5mBr6By4kSUHPiPJfAphGdq7SCetvRRpfCAprXPyk=";
+    hash = "sha256-WELvlQNQGnEzY+qLKEYvTuT153ilyFI5n3cf9BeQZQc=";
   };
 
   build-system = [ hatchling ];
