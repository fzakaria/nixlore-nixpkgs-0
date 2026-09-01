From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-embeddings-openai-like: 0.3.1 -> 0.4.0
Date: Tue, 01 Sep 2026 12:45:30 +0000
Message-ID: <558783.patch.2e29dde4401d@nixpkgs.nixlore.dev>
In-Reply-To: <558783@nixpkgs.nixlore.dev>
References: <558783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558783/commits/2e29dde4401d868917681a2737dbd2038adc25ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-embeddings-openai-like/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-embeddings-openai-like/default.nix b/pkgs/development/python-modules/llama-index-embeddings-openai-like/default.nix
index e6198daeeeae..f0b662f88bf6 100644
--- a/pkgs/development/python-modules/llama-index-embeddings-openai-like/default.nix
+++ b/pkgs/development/python-modules/llama-index-embeddings-openai-like/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-embeddings-openai-like";
-  version = "0.3.1";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_embeddings_openai_like";
     inherit (finalAttrs) version;
-    hash = "sha256-zvevS84oTo5nMFMtvQqjJedzmKXVUk7bLS46yxIvtbY=";
+    hash = "sha256-7BUfc+rPF0du2pZIHrlYFd4Ox8VZ63/nRdNYnPo4RvI=";
   };
 
   build-system = [ hatchling ];
