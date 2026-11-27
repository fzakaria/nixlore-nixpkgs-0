From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] python3Packages.llama-index-embeddings-openai: 0.6.0 -> 0.8.0
Date: Fri, 27 Nov 2026 00:39:19 +0000
Message-ID: <593924.patch.565ed4f2b3b5@nixpkgs.nixlore.dev>
In-Reply-To: <593924@nixpkgs.nixlore.dev>
References: <593924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593924/commits/565ed4f2b3b5608d98abc64a4225cb83408498ae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-embeddings-openai/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-embeddings-openai/default.nix b/pkgs/development/python-modules/llama-index-embeddings-openai/default.nix
index c46ea3491bca..e179d04fae88 100644
--- a/pkgs/development/python-modules/llama-index-embeddings-openai/default.nix
+++ b/pkgs/development/python-modules/llama-index-embeddings-openai/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-embeddings-openai";
-  version = "0.6.0";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_embeddings_openai";
     inherit (finalAttrs) version;
-    hash = "sha256-6z5mBr6By4kSUHPiPJfAphGdq7SCetvRRpfCAprXPyk=";
+    hash = "sha256-dSFUhBUFy+Nfq/yQ6uJwP1QbtnKk4U4oK5LA1YZz0q0=";
   };
 
   build-system = [ hatchling ];
