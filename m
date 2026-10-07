From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.prance: 25.04.08.0 -> 26.07.19.0
Date: Wed, 07 Oct 2026 18:12:20 +0000
Message-ID: <571450.patch.0690c95292ce@nixpkgs.nixlore.dev>
In-Reply-To: <571450@nixpkgs.nixlore.dev>
References: <571450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571450/commits/0690c95292cefca3bd746815571c3e617e638ac2
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/RonnyPfannschmidt/prance/compare/v25.04.08.0...v26.07.19.0

Changelog: https://github.com/RonnyPfannschmidt/prance/blob/refs/tags/v26.07.19.0/CHANGES.rst
---
 pkgs/development/python-modules/prance/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prance/default.nix b/pkgs/development/python-modules/prance/default.nix
index 3f756bd3cf55..c64b9c07c61c 100644
--- a/pkgs/development/python-modules/prance/default.nix
+++ b/pkgs/development/python-modules/prance/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "prance";
-  version = "25.04.08.0";
+  version = "26.07.19.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -27,7 +27,7 @@ buildPythonPackage rec {
     repo = "prance";
     tag = "v${version}";
     fetchSubmodules = true;
-    hash = "sha256-71M9ufxb0aaSgokThlsTS4ElOJLZntF2TYIErPccQbU=";
+    hash = "sha256-kUPGSG8ZLJlke0X/Vj3s6USNGIW3xtF8/N2ZUZ7KKoI=";
   };
 
   build-system = [ setuptools-scm ];
