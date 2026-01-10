From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.langchain-mongodb: 0.9.0 -> 0.10.0
Date: Sat, 10 Jan 2026 21:56:53 +0000
Message-ID: <478833.patch.3d4df2fc15c0@nixpkgs.nixlore.dev>
In-Reply-To: <478833@nixpkgs.nixlore.dev>
References: <478833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478833/commits/3d4df2fc15c06eaeb18dabc28bb342bb7cbc474c
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build issues under Python 3.14

CHANGELOG: https://github.com/langchain-ai/langchain-mongodb/releases/tag/libs%2Flangchain-mongodb%2Fv0.10.0
DIFF: https://github.com/langchain-ai/langchain-mongodb/compare/libs/langchain-mongodb/v0.9.0...libs/langchain-mongodb/v0.10.0
---
 pkgs/development/python-modules/langchain-mongodb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-mongodb/default.nix b/pkgs/development/python-modules/langchain-mongodb/default.nix
index 36b83a96122b..88bf6a9556d5 100644
--- a/pkgs/development/python-modules/langchain-mongodb/default.nix
+++ b/pkgs/development/python-modules/langchain-mongodb/default.nix
@@ -35,14 +35,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-mongodb";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain-mongodb";
     tag = "libs/langchain-mongodb/v${finalAttrs.version}";
-    hash = "sha256-g2FEowzGvP7a/zx/qn8EUxj5s6j/miMlzkRJEE64G0k=";
+    hash = "sha256-MRvj6RJ6N+u1wA+zkyWhe4tnGaC4FduPl+k7AhBIwLI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/langchain-mongodb";
