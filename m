From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bcrypt: 5.0.0 -> 5.1.0
Date: Wed, 02 Dec 2026 17:16:56 +0000
Message-ID: <596715.patch.359c2759a18d@nixpkgs.nixlore.dev>
In-Reply-To: <596715@nixpkgs.nixlore.dev>
References: <596715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596715/commits/359c2759a18d001c316f965e069d0431f8d23a77
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyca/bcrypt/compare/5.0.0...5.1.0

Changelog: https://github.com/pyca/bcrypt/blob/5.1.0/CHANGELOG.rst
---
 pkgs/development/python-modules/bcrypt/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/bcrypt/default.nix b/pkgs/development/python-modules/bcrypt/default.nix
index 464986863266..38d88245253c 100644
--- a/pkgs/development/python-modules/bcrypt/default.nix
+++ b/pkgs/development/python-modules/bcrypt/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "bcrypt";
-  version = "5.0.0";
+  version = "5.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyca";
     repo = "bcrypt";
     tag = version;
-    hash = "sha256-7Dp07xoq6h+fiP7d7/TRRoYszWsyQF1c4vuFUpZ7u6U=";
+    hash = "sha256-wGZb9lIB7hMHgBrEnMzTo9wjPejLtyVC1a5jfJp7+oE=";
   };
 
   cargoRoot = "src/_bcrypt";
@@ -36,7 +36,7 @@ buildPythonPackage rec {
       src
       cargoRoot
       ;
-    hash = "sha256-hYMJlwxnXA0ZOJiyZ8rDp9govVcc1SGkDfqUVngnUPQ=";
+    hash = "sha256-zrGNp2Eyt1rP0D67omhgN4G59UcTDVxIxUbPsCZWFUE=";
   };
 
   build-system = [
