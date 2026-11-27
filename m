From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/11] python3Packages.llama-index-llms-openai: 0.7.10 -> 0.9.0
Date: Fri, 27 Nov 2026 00:39:16 +0000
Message-ID: <593924.patch.6074dd1c8310@nixpkgs.nixlore.dev>
In-Reply-To: <593924@nixpkgs.nixlore.dev>
References: <593924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593924/commits/6074dd1c8310ba3fa5587b5101df17206a78345e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-llms-openai/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-llms-openai/default.nix b/pkgs/development/python-modules/llama-index-llms-openai/default.nix
index ecbadc7dc7ce..209baf9c6a8c 100644
--- a/pkgs/development/python-modules/llama-index-llms-openai/default.nix
+++ b/pkgs/development/python-modules/llama-index-llms-openai/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-llms-openai";
-  version = "0.7.10";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_llms_openai";
     inherit (finalAttrs) version;
-    hash = "sha256-qo2r8I6guXQPydrpZ38FBJJUvl6Sl5SohmkuryaXPe8=";
+    hash = "sha256-aBneofpJtqo07kSbENaQIlqFV+ujbM+9ebtFs/lgnio=";
   };
 
   build-system = [ hatchling ];
