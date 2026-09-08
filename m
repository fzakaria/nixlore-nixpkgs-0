From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llama-index-llms-openai: 0.9.0 -> 0.9.1
Date: Tue, 08 Sep 2026 04:33:29 +0000
Message-ID: <561141.patch.8a3ca1c355be@nixpkgs.nixlore.dev>
In-Reply-To: <561141@nixpkgs.nixlore.dev>
References: <561141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561141/commits/8a3ca1c355be698af1535370690084c64ad38f85
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/llama-index-llms-openai/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llama-index-llms-openai/default.nix b/pkgs/development/python-modules/llama-index-llms-openai/default.nix
index 209baf9c6a8c..57dade03ef33 100644
--- a/pkgs/development/python-modules/llama-index-llms-openai/default.nix
+++ b/pkgs/development/python-modules/llama-index-llms-openai/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "llama-index-llms-openai";
-  version = "0.9.0";
+  version = "0.9.1";
   pyproject = true;
 
   src = fetchPypi {
     pname = "llama_index_llms_openai";
     inherit (finalAttrs) version;
-    hash = "sha256-aBneofpJtqo07kSbENaQIlqFV+ujbM+9ebtFs/lgnio=";
+    hash = "sha256-tk3AaA0n3ZkyLDvYG2cMoGOshmVPq7zeOBFSqI5bLlw=";
   };
 
   build-system = [ hatchling ];
