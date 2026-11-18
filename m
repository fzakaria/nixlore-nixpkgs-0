From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/41] python3Packages.langchain-anthropic: 1.7.2 -> 1.7.10
Date: Wed, 18 Nov 2026 23:30:00 +0000
Message-ID: <590152.patch.aa853673d56e@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/aa853673d56e2bddce2b7917f66804739506c069
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-anthropic/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-anthropic/default.nix b/pkgs/development/python-modules/langchain-anthropic/default.nix
index 1efb86ca0330..d5bd2d7e4792 100644
--- a/pkgs/development/python-modules/langchain-anthropic/default.nix
+++ b/pkgs/development/python-modules/langchain-anthropic/default.nix
@@ -24,14 +24,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-anthropic";
-  version = "1.7.2";
+  version = "1.7.10";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-anthropic==${finalAttrs.version}";
-    hash = "sha256-2hswfwhRt+P+kF5n80zLLbjbC7wadgfgOCy+v0nLnLs=";
+    hash = "sha256-T8dcBgOE8QuXV0dDxrxg9e1/uwQHnFuaPpavkvSYNHw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/partners/anthropic";
