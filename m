From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.llama-index-llms-openai: 0.7.10 -> 0.8.2
Date: Thu, 01 Oct 2026 23:06:26 +0000
Message-ID: <569223.patch.232eaaba5be3@nixpkgs.nixlore.dev>
In-Reply-To: <569223@nixpkgs.nixlore.dev>
References: <569223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569223/commits/232eaaba5be3f1fbf0c143114d160bb7aad01ca8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-llms-openai/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-llms-openai/default.nix b/pkgs/development/python-modules/llama-index-llms-openai/default.nix
index c1d6bfd544fe..64fcaf8196d4 100644
--- a/pkgs/development/python-modules/llama-index-llms-openai/default.nix
+++ b/pkgs/development/python-modules/llama-index-llms-openai/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-llms-openai";
-  version = "0.7.10";
+  version = "0.8.2";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_llms_openai";
     inherit (finalAttrs) version;
-    hash = "sha256-qo2r8I6guXQPydrpZ38FBJJUvl6Sl5SohmkuryaXPe8=";
+    hash = "sha256-NmoD4U5yRwfxxynxXqZ3SMFqSrgSo/GEee0oeRjeNMg=";
   };
 
   build-system = [ hatchling ];
