From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/41] python3Packages.langchain-mistralai: relax pin on langchain-core
Date: Wed, 18 Nov 2026 23:30:21 +0000
Message-ID: <590152.patch.a37409c1f441@nixpkgs.nixlore.dev>
In-Reply-To: <590152@nixpkgs.nixlore.dev>
References: <590152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590152/commits/a37409c1f441d55e13c2933097ad09f7b71c35bb
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/langchain-mistralai/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/langchain-mistralai/default.nix b/pkgs/development/python-modules/langchain-mistralai/default.nix
index ea50b8b2593c..f89935c43f16 100644
--- a/pkgs/development/python-modules/langchain-mistralai/default.nix
+++ b/pkgs/development/python-modules/langchain-mistralai/default.nix
@@ -38,6 +38,8 @@ buildPythonPackage (finalAttrs: {
 
   build-system = [ hatchling ];
 
+  pythonRelaxDeps = [ "langchain-core" ];
+
   dependencies = [
     langchain-core
     tokenizers
