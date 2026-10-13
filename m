From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-workflows: 2.25.0 -> 2.26.0
Date: Tue, 13 Oct 2026 04:23:17 +0000
Message-ID: <573484.patch.63f13782d1c8@nixpkgs.nixlore.dev>
In-Reply-To: <573484@nixpkgs.nixlore.dev>
References: <573484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573484/commits/63f13782d1c85dfe3fe21e385e5a91da1f91bb6d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-workflows/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-workflows/default.nix b/pkgs/development/python-modules/llama-index-workflows/default.nix
index d461b68b1caa..66155789fb62 100644
--- a/pkgs/development/python-modules/llama-index-workflows/default.nix
+++ b/pkgs/development/python-modules/llama-index-workflows/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-workflows";
-  version = "2.25.0";
+  version = "2.26.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_workflows";
     inherit (finalAttrs) version;
-    hash = "sha256-8aapDMwrgY4/2w+WYN6zQBmww/U1M+nOyzVAiCtSf0k=";
+    hash = "sha256-GqaFtnisu9CgGiLk1zrs03TNEvkjzxLqg8UmT2i6+hY=";
   };
 
   postPatch = ''
