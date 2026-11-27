From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] python3Packages.llama-index-embeddings-openai-like: relax llama-index-embeddings-openai
Date: Fri, 27 Nov 2026 00:39:24 +0000
Message-ID: <593924.patch.943f35070089@nixpkgs.nixlore.dev>
In-Reply-To: <593924@nixpkgs.nixlore.dev>
References: <593924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593924/commits/943f35070089c840fb782044c7f98930ec62d9d5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-embeddings-openai-like/default.nix              | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/llama-index-embeddings-openai-like/default.nix b/pkgs/development/python-modules/llama-index-embeddings-openai-like/default.nix
index f01151aaa281..061e2452d2bb 100644
--- a/pkgs/development/python-modules/llama-index-embeddings-openai-like/default.nix
+++ b/pkgs/development/python-modules/llama-index-embeddings-openai-like/default.nix
@@ -17,6 +17,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-wyire4PPLZDMV5F2LN39fn8siY0aI8+8Z99HHXwHGV4=";
   };
 
+  pythonRelaxDeps = [ "llama-index-embeddings-openai" ];
+
   build-system = [ hatchling ];
 
   dependencies = [ llama-index-embeddings-openai ];
