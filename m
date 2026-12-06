From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.langgraph-cli: 0.4.44 -> 0.4.45
Date: Sun, 06 Dec 2026 02:04:18 +0000
Message-ID: <598171.patch.b38e2a5027e5@nixpkgs.nixlore.dev>
In-Reply-To: <598171@nixpkgs.nixlore.dev>
References: <598171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598171/commits/b38e2a5027e5076ae2742fcf685b12607a0999c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langgraph-cli/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/langgraph-cli/default.nix b/pkgs/development/python-modules/langgraph-cli/default.nix
index bb0f72e2deca..9d75b76d0d06 100644
--- a/pkgs/development/python-modules/langgraph-cli/default.nix
+++ b/pkgs/development/python-modules/langgraph-cli/default.nix
@@ -27,14 +27,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "langgraph-cli";
-  version = "0.4.44";
+  version = "0.4.45";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "langchain-ai";
     repo = "langgraph";
     tag = "cli==${finalAttrs.version}";
-    hash = "sha256-B0/JrG0U00+9eku3lML2HciejBnVtXF460WDCykNJpU=";
+    hash = "sha256-VYX7IyBWXSxvbrydrq3vs4I+X7z3raAOm/uqyzo204Q=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/libs/cli";
