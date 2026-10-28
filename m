From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.markdown: 3.11.0 -> 3.11.2
Date: Wed, 28 Oct 2026 15:32:24 +0000
Message-ID: <580098.patch.aa1e83db000d@nixpkgs.nixlore.dev>
In-Reply-To: <580098@nixpkgs.nixlore.dev>
References: <580098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580098/commits/aa1e83db000db48e983f5a30519a185fcf2c9d3d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Python-Markdown/markdown/compare/3.11.0...3.11.2

Changelog: https://github.com/Python-Markdown/markdown/blob/3.11.2/docs/changelog.md
---
 pkgs/development/python-modules/markdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/markdown/default.nix b/pkgs/development/python-modules/markdown/default.nix
index ef9f0a727a9b..0bcc9e52d6f2 100644
--- a/pkgs/development/python-modules/markdown/default.nix
+++ b/pkgs/development/python-modules/markdown/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "markdown";
-  version = "3.11.0";
+  version = "3.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Python-Markdown";
     repo = "markdown";
     tag = finalAttrs.version;
-    hash = "sha256-EARGwp33cD7bBSaGv/4LtgdI6GQqR+AFkcT2QFo6hWo=";
+    hash = "sha256-3tgkMM0BlfmZWTEK+DoZsAMgjIj2KS/DvbqcOCD4rao=";
   };
 
   build-system = [ setuptools ];
