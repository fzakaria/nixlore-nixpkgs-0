From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] python312Packages.langchain-ollama: 0.3.4 -> 0.3.6
Date: Mon, 21 Jul 2025 17:49:24 +0000
Message-ID: <427212.patch.b9ab00eae19a@nixpkgs.nixlore.dev>
In-Reply-To: <427212@nixpkgs.nixlore.dev>
References: <427212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427212/commits/b9ab00eae19a6ea2244e3d880889071a6f64f755
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/langchain-ai/langchain/releases/tag/langchain-ollama%3D%3D0.3.6
diff: https://github.com/langchain-ai/langchain/compare/langchain-ollama%3D%3D0.3.4...langchain-ollama%3D%3D0.3.6
---
 pkgs/development/python-modules/langchain-ollama/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-ollama/default.nix b/pkgs/development/python-modules/langchain-ollama/default.nix
index 89feb35abbd3..75a6c8f8e55d 100644
--- a/pkgs/development/python-modules/langchain-ollama/default.nix
+++ b/pkgs/development/python-modules/langchain-ollama/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage rec {
   pname = "langchain-ollama";
-  version = "0.3.5";
+  version = "0.3.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-ollama==${version}";
-    hash = "sha256-UmfbCctAb0D8mETICl5OJ58vghwhQKWkM1drkPt1aAg=";
+    hash = "sha256-GQkyJaYvwRbjDR0Rfen7/X5hFhY2+WU74B6/9Ufhpo4=";
   };
 
   sourceRoot = "${src.name}/libs/partners/ollama";
