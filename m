From: "codgician" <15964984+codgician@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-webui: 0.6.36 -> 0.6.37
Date: Mon, 24 Nov 2025 06:47:34 +0000
Message-ID: <464484.patch.3b597bfb043b@nixpkgs.nixlore.dev>
In-Reply-To: <464484@nixpkgs.nixlore.dev>
References: <464484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464484/commits/3b597bfb043b6437e5fe87ca0a81d171efb0c966
X-GitHub-Login: codgician
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/open-webui/open-webui/compare/v0.6.36...v0.6.37

Changelog: https://github.com/open-webui/open-webui/blob/v0.6.37/CHANGELOG.md
---
 pkgs/by-name/op/open-webui/package.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/open-webui/package.nix b/pkgs/by-name/op/open-webui/package.nix
index 8b992a7f60a2..6aa2549420a0 100644
--- a/pkgs/by-name/op/open-webui/package.nix
+++ b/pkgs/by-name/op/open-webui/package.nix
@@ -9,13 +9,13 @@
 }:
 let
   pname = "open-webui";
-  version = "0.6.36";
+  version = "0.6.37";
 
   src = fetchFromGitHub {
     owner = "open-webui";
     repo = "open-webui";
     tag = "v${version}";
-    hash = "sha256-7+KFMmiJZB14kUtkKxTLZrZ2bA2MR1qA/cx7GX+FnUw=";
+    hash = "sha256-NiQq+ACLKkf+l6v6YWOHnbblLYAdfXPtG7y/qnHMEUU=";
   };
 
   frontend = buildNpmPackage rec {
@@ -32,7 +32,7 @@ let
       url = "https://github.com/pyodide/pyodide/releases/download/${pyodideVersion}/pyodide-${pyodideVersion}.tar.bz2";
     };
 
-    npmDepsHash = "sha256-CEjWmDcHHr0PeltETi5uIdoQ2C2Twmg+gDBZT5myo/E=";
+    npmDepsHash = "sha256-KtrHSKVVFt4wxp/JQGU35Mpga4eJHKYoNtrpxc04lug=";
 
     # See https://github.com/open-webui/open-webui/issues/15880
     npmFlags = [
@@ -136,6 +136,7 @@ python3Packages.buildPythonApplication rec {
       ldap3
       loguru
       markdown
+      msoffcrypto-tool
       mcp
       nltk
       onnxruntime
@@ -204,6 +205,7 @@ python3Packages.buildPythonApplication rec {
     ];
 
     all = [
+      azure-search-documents
       colbert-ai
       elasticsearch
       firecrawl-py
@@ -215,6 +217,7 @@ python3Packages.buildPythonApplication rec {
       pymilvus
       pymongo
       qdrant-client
+      weaviate-client
     ]
     ++ moto.optional-dependencies.s3
     ++ postgres;
