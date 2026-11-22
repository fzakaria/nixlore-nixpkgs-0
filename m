From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-vector-stores-qdrant: 0.10.4 -> 0.11.0
Date: Sun, 22 Nov 2026 09:26:56 +0000
Message-ID: <591662.patch.eff1fb120ab0@nixpkgs.nixlore.dev>
In-Reply-To: <591662@nixpkgs.nixlore.dev>
References: <591662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591662/commits/eff1fb120ab025ef81d5970d690c3063e0b95eb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../llama-index-vector-stores-qdrant/default.nix              | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-vector-stores-qdrant/default.nix b/pkgs/development/python-modules/llama-index-vector-stores-qdrant/default.nix
index f7c74ca13537..898a0024f750 100644
--- a/pkgs/development/python-modules/llama-index-vector-stores-qdrant/default.nix
+++ b/pkgs/development/python-modules/llama-index-vector-stores-qdrant/default.nix
@@ -10,13 +10,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-vector-stores-qdrant";
-  version = "0.10.4";
+  version = "0.11.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_vector_stores_qdrant";
     inherit (finalAttrs) version;
-    hash = "sha256-4A+JxWeAide5+OOGEIoq5gfMQlTpkbnPr4cdu+/oGec=";
+    hash = "sha256-Coq64BkB+49Cv+LMLtqpnOqDTAWyqUOxwlXo6dYgwbQ=";
   };
 
   build-system = [ hatchling ];
