From: "sarahec" <sarahec@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] python3Packages.langchain-core: 1.3.2 -> 1.4.8
Date: Sun, 14 Jun 2026 22:27:34 +0000
Message-ID: <531801.patch.99d5e8c87294@nixpkgs.nixlore.dev>
In-Reply-To: <531801@nixpkgs.nixlore.dev>
References: <531801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531801/commits/99d5e8c87294f4e8cbbe6e2d7b9a469d0c69493a
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-core/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langchain-core/default.nix b/pkgs/development/python-modules/langchain-core/default.nix
index 440a2d193162..1189a2063143 100644
--- a/pkgs/development/python-modules/langchain-core/default.nix
+++ b/pkgs/development/python-modules/langchain-core/default.nix
@@ -37,14 +37,15 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langchain-core";
-  version = "1.3.2";
+  version = "1.4.8";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langchain";
     tag = "langchain-core==${finalAttrs.version}";
-    hash = "sha256-7ugQnVnq/yW/7NVtqkAB1C3+XjLN3m+GQFKtv5uXw9E=";
+    hash = "sha256-fJKr1NlpCujGoVxxqjaEXGOVZO5NH9+71dWHyMuQ2jw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/core";
