From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langchain-perplexity: 1.4.1 -> 1.4.2
Date: Sun, 01 Nov 2026 03:45:14 +0000
Message-ID: <581640.patch.01e4e1b7e3a6@nixpkgs.nixlore.dev>
In-Reply-To: <581640@nixpkgs.nixlore.dev>
References: <581640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581640/commits/01e4e1b7e3a65f32ae48c51f246700b2d89ee2ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/langchain-perplexity/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-perplexity/default.nix b/pkgs/development/python-modules/langchain-perplexity/default.nix
index 05ad7f49c64e..38c5a3dd080c 100644
--- a/pkgs/development/python-modules/langchain-perplexity/default.nix
+++ b/pkgs/development/python-modules/langchain-perplexity/default.nix
@@ -24,7 +24,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-perplexity";
-  version = "1.4.1";
+  version = "1.4.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -32,7 +32,7 @@ buildPythonPackage (finalAttrs: {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-perplexity==${finalAttrs.version}";
-    hash = "sha256-DyT+pXk33GKfTAfHdjV1P/N+9JeR3R7ibMA3n92tXiQ=";
+    hash = "sha256-rlHBCHiVHqnoMq+oCqsVMZTZ9cP94C62ZV2/335cJXI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/partners/perplexity";
