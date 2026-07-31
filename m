From: "Anton Mosich" <anton@mosich.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.signxml: 4.5.1 -> 5.1.0
Date: Fri, 31 Jul 2026 21:48:31 +0000
Message-ID: <547907.patch.3e145147b5ce@nixpkgs.nixlore.dev>
In-Reply-To: <547907@nixpkgs.nixlore.dev>
References: <547907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547907/commits/3e145147b5ce4b644a4f14c2e5485aa84686613c
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Breaks python3Packages.pyhanko, fixed via update in the next commit
---
 pkgs/development/python-modules/signxml/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/signxml/default.nix b/pkgs/development/python-modules/signxml/default.nix
index 85e46512d5b5..5c17ec9f712e 100644
--- a/pkgs/development/python-modules/signxml/default.nix
+++ b/pkgs/development/python-modules/signxml/default.nix
@@ -5,7 +5,6 @@
   cryptography,
   fetchFromGitHub,
   lxml,
-  pyopenssl,
   pytestCheckHook,
   hatchling,
   hatch-vcs,
@@ -13,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "signxml";
-  version = "4.5.1";
+  version = "5.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "XML-Security";
     repo = "signxml";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0DzHw7E2sAJE3O7io++zjsi07FbkBD24EjGDOVo8/9s=";
+    hash = "sha256-SvM+wqlJd2n3gg1ROzWTuUvwSlOrMQIPDO39IyVNrRA=";
   };
 
   build-system = [
@@ -32,7 +31,6 @@ buildPythonPackage (finalAttrs: {
     certifi
     cryptography
     lxml
-    pyopenssl
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
