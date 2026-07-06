From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymupdf: 1.27.2.3 -> 1.28.0
Date: Mon, 06 Jul 2026 17:41:59 +0000
Message-ID: <539022.patch.91c698d87586@nixpkgs.nixlore.dev>
In-Reply-To: <539022@nixpkgs.nixlore.dev>
References: <539022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539022/commits/91c698d87586a37c917fee035077c59a93fbe995
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymupdf/PyMuPDF/compare/1.27.2.3...1.28.0

Changelog: https://github.com/pymupdf/PyMuPDF/releases/tag/1.28.0
---
 pkgs/development/python-modules/pymupdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymupdf/default.nix b/pkgs/development/python-modules/pymupdf/default.nix
index a087c6442d91..38802a5ba86f 100644
--- a/pkgs/development/python-modules/pymupdf/default.nix
+++ b/pkgs/development/python-modules/pymupdf/default.nix
@@ -45,14 +45,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "pymupdf";
-  version = "1.27.2.3";
+  version = "1.28.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pymupdf";
     repo = "PyMuPDF";
     tag = finalAttrs.version;
-    hash = "sha256-KeddkzRkJ/tcINftYrx/BY0Z3WUaTU9iBqL5UorvclU=";
+    hash = "sha256-9225yygNkVNzSpucvxG1T6/0Z4lxhyaGpxJcMBZ9mSc=";
   };
 
   patches = [
