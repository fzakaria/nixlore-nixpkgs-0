From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/23] python3Packages.langchain-groq: 1.1.2 -> 1.1.3
Date: Sun, 14 Jun 2026 22:27:45 +0000
Message-ID: <531801.patch.dba50faf7a51@nixpkgs.nixlore.dev>
In-Reply-To: <531801@nixpkgs.nixlore.dev>
References: <531801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531801/commits/dba50faf7a519c6c81c04f581ef709fac310c2ca
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-groq/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-groq/default.nix b/pkgs/development/python-modules/langchain-groq/default.nix
index 8bbe83ebfd57..fc37e5488931 100644
--- a/pkgs/development/python-modules/langchain-groq/default.nix
+++ b/pkgs/development/python-modules/langchain-groq/default.nix
@@ -20,7 +20,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-groq";
-  version = "1.1.2";
+  version = "1.1.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -28,7 +28,7 @@ buildPythonPackage (finalAttrs: {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-groq==${finalAttrs.version}";
-    hash = "sha256-OS9i4o8UhEmRFgZEKB5owWx2hJuVBRV5XvQLCQnBi9g=";
+    hash = "sha256-RwwlEL3P/6+Yf1bM5ALGxhUXG0C1XPlf0OQMcft4o4U=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/partners/groq";
