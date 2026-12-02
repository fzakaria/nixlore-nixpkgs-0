From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pikepdf: 10.18.2 -> 10.18.3
Date: Wed, 02 Dec 2026 17:30:05 +0000
Message-ID: <596719.patch.31b315dfef9f@nixpkgs.nixlore.dev>
In-Reply-To: <596719@nixpkgs.nixlore.dev>
References: <596719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596719/commits/31b315dfef9f5a6de106af461f5b73bf54ce296e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pikepdf/pikepdf/compare/v10.18.2...v10.18.3

Changelog: https://github.com/pikepdf/pikepdf/blob/v10.18.3/docs/releasenotes/version10.md
---
 pkgs/development/python-modules/pikepdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pikepdf/default.nix b/pkgs/development/python-modules/pikepdf/default.nix
index 91fd0fda1fb5..437f3723ce1b 100644
--- a/pkgs/development/python-modules/pikepdf/default.nix
+++ b/pkgs/development/python-modules/pikepdf/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pikepdf";
-  version = "10.18.2";
+  version = "10.18.3";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -39,7 +39,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       rm "$out/.git_archival.txt"
     '';
-    hash = "sha256-KtBW0UlypZh3XLML285HlAZbelYcXh5AWeQzOoa1+9s=";
+    hash = "sha256-2JssGs0Q65rYmFhE46BHPmyrnvGFQF+fJEc6fbbKmxc=";
   };
 
   patches = [
