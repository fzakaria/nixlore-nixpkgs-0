From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.hishel: 1.4.0 -> 2.1.0
Date: Tue, 08 Dec 2026 18:30:54 +0000
Message-ID: <599524.patch.9074db467c22@nixpkgs.nixlore.dev>
In-Reply-To: <599524@nixpkgs.nixlore.dev>
References: <599524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599524/commits/9074db467c2292601ca628980230b10b9cbef778
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/karpetrosyan/hishel/compare/1.4.0...2.1.0

Changelog: https://github.com/karpetrosyan/hishel/blob/2.1.0/CHANGELOG.md
---
 pkgs/development/python-modules/hishel/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hishel/default.nix b/pkgs/development/python-modules/hishel/default.nix
index 89c939d964bd..c8d94be0c54a 100644
--- a/pkgs/development/python-modules/hishel/default.nix
+++ b/pkgs/development/python-modules/hishel/default.nix
@@ -23,14 +23,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "hishel";
-  version = "1.4.0";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "karpetrosyan";
     repo = "hishel";
     tag = finalAttrs.version;
-    hash = "sha256-55hoTxa8rQB4ZPQQ7dwTk0t3juUU2QJ0bjieXj9+MM4=";
+    hash = "sha256-H3OO4ekI2eLl8b6Gx7lS5qsxD69nW9t2afAapMjcWz4=";
   };
 
   postPatch = ''
