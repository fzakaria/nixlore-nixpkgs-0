From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/12] python3Packages.pypdf: 6.21.3 -> 6.21.4
Date: Mon, 02 Nov 2026 23:53:30 +0000
Message-ID: <582473.patch.d6f28f725359@nixpkgs.nixlore.dev>
In-Reply-To: <582473@nixpkgs.nixlore.dev>
References: <582473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582473/commits/d6f28f7253592f8eec7fcee34b6e6dd11d787a3a
X-GitHub-Login: mirdukkkkk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-pdf/pypdf/compare/6.21.3...6.21.4

Changelog: https://github.com/py-pdf/pypdf/blob/6.21.4/CHANGELOG.md
(cherry picked from commit 04f047f000271ef80fe69c260a27d2df254d0acd)
---
 pkgs/development/python-modules/pypdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index 1bc34f5d1b4c..59126744a426 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pypdf";
-  version = "6.21.3";
+  version = "6.21.4";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     tag = finalAttrs.version;
     # fetch sample files used in tests
     fetchSubmodules = true;
-    hash = "sha256-2wODdwGWT8i1wFWsrtnQP9EHQcN6Y0K6oenzC/xa6ac=";
+    hash = "sha256-q1dM5InR7yuv3DdnemT3i32jZBUlCQhpY/XJuXUZgew=";
   };
 
   outputs = [
