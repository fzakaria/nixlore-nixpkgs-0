From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-embeddings-openai-like: 0.4.0 -> 0.5.0
Date: Wed, 18 Nov 2026 22:58:05 +0000
Message-ID: <590140.patch.25de9b17a9cd@nixpkgs.nixlore.dev>
In-Reply-To: <590140@nixpkgs.nixlore.dev>
References: <590140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590140/commits/25de9b17a9cdda7c87ac569b32ad2aae0560a71f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-embeddings-openai-like/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-embeddings-openai-like/default.nix b/pkgs/development/python-modules/llama-index-embeddings-openai-like/default.nix
index f0b662f88bf6..f01151aaa281 100644
--- a/pkgs/development/python-modules/llama-index-embeddings-openai-like/default.nix
+++ b/pkgs/development/python-modules/llama-index-embeddings-openai-like/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-embeddings-openai-like";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_embeddings_openai_like";
     inherit (finalAttrs) version;
-    hash = "sha256-7BUfc+rPF0du2pZIHrlYFd4Ox8VZ63/nRdNYnPo4RvI=";
+    hash = "sha256-wyire4PPLZDMV5F2LN39fn8siY0aI8+8Z99HHXwHGV4=";
   };
 
   build-system = [ hatchling ];
