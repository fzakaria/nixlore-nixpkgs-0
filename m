From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.markdown: 3.10.3 -> 3.11.0
Date: Tue, 13 Oct 2026 16:46:54 +0000
Message-ID: <573658.patch.4613744af464@nixpkgs.nixlore.dev>
In-Reply-To: <573658@nixpkgs.nixlore.dev>
References: <573658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573658/commits/4613744af46442adb4f6a7b39c3458b78c1d849d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Python-Markdown/markdown/compare/3.10.3...3.11.0

Changelog: https://github.com/Python-Markdown/markdown/blob/3.11.0/docs/changelog.md
---
 pkgs/development/python-modules/markdown/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/markdown/default.nix b/pkgs/development/python-modules/markdown/default.nix
index 91024f7208e9..ef9f0a727a9b 100644
--- a/pkgs/development/python-modules/markdown/default.nix
+++ b/pkgs/development/python-modules/markdown/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "markdown";
-  version = "3.10.3";
+  version = "3.11.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Python-Markdown";
     repo = "markdown";
     tag = finalAttrs.version;
-    hash = "sha256-itRigH1234C6hwtGRon4AiDAKafscmhMn22V5J9WtvI=";
+    hash = "sha256-EARGwp33cD7bBSaGv/4LtgdI6GQqR+AFkcT2QFo6hWo=";
   };
 
   build-system = [ setuptools ];
