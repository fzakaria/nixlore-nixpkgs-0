From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langgraph-cli: 0.4.37 -> 0.4.40
Date: Tue, 27 Oct 2026 15:34:38 +0000
Message-ID: <579686.patch.ea17b2f03c1d@nixpkgs.nixlore.dev>
In-Reply-To: <579686@nixpkgs.nixlore.dev>
References: <579686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579686/commits/ea17b2f03c1db47e6a30283a6c42fbfbae5a9b4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langgraph-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-cli/default.nix b/pkgs/development/python-modules/langgraph-cli/default.nix
index 13ae372ab810..2be750337954 100644
--- a/pkgs/development/python-modules/langgraph-cli/default.nix
+++ b/pkgs/development/python-modules/langgraph-cli/default.nix
@@ -27,7 +27,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langgraph-cli";
-  version = "0.4.37";
+  version = "0.4.40";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "cli==${finalAttrs.version}";
-    hash = "sha256-Gmy8a40H6vrJpoo8xw+poff1kcy88PCjxIuh6rfcjfY=";
+    hash = "sha256-dg2arVyfyL19ob/2KF1aroPKeLtmNDgQ7CEI5znq+uw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/cli";
