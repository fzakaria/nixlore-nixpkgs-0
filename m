From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.regex: 2026.8.12 -> 2026.9.29
Date: Thu, 15 Oct 2026 06:08:48 +0000
Message-ID: <574267.patch.41d2ea0d7b8e@nixpkgs.nixlore.dev>
In-Reply-To: <574267@nixpkgs.nixlore.dev>
References: <574267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574267/commits/41d2ea0d7b8e8b2c6436db991ce3ce8be4e2b261
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/mrabarnett/mrab-regex/compare/2026.8.12...2026.9.29

Changelog: https://github.com/mrabarnett/mrab-regex/blob/2026.9.29/changelog.txt
---
 pkgs/development/python-modules/regex/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
index fb00ca1664ba..3b4e61a480f6 100644
--- a/pkgs/development/python-modules/regex/default.nix
+++ b/pkgs/development/python-modules/regex/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "regex";
-  version = "2026.8.12";
+  version = "2026.9.29";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mrabarnett";
     repo = "mrab-regex";
     tag = finalAttrs.version;
-    hash = "sha256-TOaJBk9W/ZEA+l2i0kzrr6RxlkdFzTIxj+Bu25JBNws=";
+    hash = "sha256-9WiynNc25LhHzooLEU4AubVFc6fXAJnBjqPIvfk/l44=";
   };
 
   build-system = [ setuptools ];
@@ -35,6 +35,7 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "regex" ];
 
   meta = {
+    changelog = "https://github.com/mrabarnett/mrab-regex/blob/${finalAttrs.src.tag}/changelog.txt";
     description = "Alternative regular expression module, to replace re";
     homepage = "https://github.com/mrabarnett/mrab-regex";
     license = [
