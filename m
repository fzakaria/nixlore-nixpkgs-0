From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.myst-parser: 5.0.0 -> 5.1.0-unstable-2026-07-12
Date: Mon, 13 Jul 2026 09:37:23 +0000
Message-ID: <541370.patch.d1b1476ff9b8@nixpkgs.nixlore.dev>
In-Reply-To: <541370@nixpkgs.nixlore.dev>
References: <541370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541370/commits/d1b1476ff9b84a79a9b0db096cf4261329e863e1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/executablebooks/MyST-Parser/releases/tag/v5.1.0

Fast-Forward for docutils 0.23 compat
---
 pkgs/development/python-modules/myst-parser/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/myst-parser/default.nix b/pkgs/development/python-modules/myst-parser/default.nix
index bb91e8e228b1..63a2bd08cd43 100644
--- a/pkgs/development/python-modules/myst-parser/default.nix
+++ b/pkgs/development/python-modules/myst-parser/default.nix
@@ -26,7 +26,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "myst-parser";
-  version = "5.0.0";
+  version = "5.1.0-unstable-2026-07-12";
   pyproject = true;
 
   disabled = pythonOlder "3.11";
@@ -34,8 +34,8 @@ buildPythonPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "executablebooks";
     repo = "myst-parser";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-0lGejdGVVvZar3sPBbvThXzJML7PcR5+shyDHTTtVEY=";
+    rev = "e843b5ff61d9834b4864a95bf6a668909c2de3a6";
+    hash = "sha256-lt2AECSVfakN63EcheYSdkHsQGl9pfcLhS9+lkMqQ7w=";
   };
 
   build-system = [ flit-core ];
@@ -73,7 +73,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Sphinx and Docutils extension to parse MyST";
     homepage = "https://myst-parser.readthedocs.io/";
-    changelog = "https://raw.githubusercontent.com/executablebooks/MyST-Parser/${finalAttrs.src.tag}/CHANGELOG.md";
+    # changelog = "https://raw.githubusercontent.com/executablebooks/MyST-Parser/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ loicreynier ];
   };
