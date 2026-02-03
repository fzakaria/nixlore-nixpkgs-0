From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pymeteoclimatic: 0.1.0 -> 0.1.1
Date: Tue, 03 Feb 2026 00:49:43 +0000
Message-ID: <486440.patch.1ec967bb0366@nixpkgs.nixlore.dev>
In-Reply-To: <486440@nixpkgs.nixlore.dev>
References: <486440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486440/commits/1ec967bb0366454e55ba95c078e451694c9613ff
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/adrianmo/pymeteoclimatic/compare/0.1.0...0.1.1

Changelog: https://github.com/adrianmo/pymeteoclimatic/releases/tag/0.1.1
---
 pkgs/development/python-modules/pymeteoclimatic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymeteoclimatic/default.nix b/pkgs/development/python-modules/pymeteoclimatic/default.nix
index 9df87231b932..912e8fe74cd5 100644
--- a/pkgs/development/python-modules/pymeteoclimatic/default.nix
+++ b/pkgs/development/python-modules/pymeteoclimatic/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "pymeteoclimatic";
-  version = "0.1.0";
+  version = "0.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adrianmo";
     repo = "pymeteoclimatic";
     tag = version;
-    hash = "sha256-rP0+OYDnQ4GuoV7DzR6jtgH6ilTMLjdaEFJcz3L0GYQ=";
+    hash = "sha256-Yln+uUwnb5mlPS3uRRzpAH6kSc9hU2jEnhk/3ifiwWI=";
   };
 
   nativeBuildInputs = [ setuptools ];
