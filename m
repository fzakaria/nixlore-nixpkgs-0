From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.apiflask: 3.1.0 -> 3.1.1
Date: Thu, 25 Jun 2026 10:39:25 +0000
Message-ID: <535233.patch.96636e9a76f0@nixpkgs.nixlore.dev>
In-Reply-To: <535233@nixpkgs.nixlore.dev>
References: <535233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535233/commits/96636e9a76f0a7d0185ba03368d2e147d3d1af6b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apiflask/apiflask/compare/3.1.0...3.1.1

Changelog: https://github.com/apiflask/apiflask/blob/3.1.1/CHANGES.md
---
 pkgs/development/python-modules/apiflask/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/apiflask/default.nix b/pkgs/development/python-modules/apiflask/default.nix
index ff9d06f2fdbc..d7267c718f00 100644
--- a/pkgs/development/python-modules/apiflask/default.nix
+++ b/pkgs/development/python-modules/apiflask/default.nix
@@ -22,14 +22,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "apiflask";
-  version = "3.1.0";
+  version = "3.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "apiflask";
     repo = "apiflask";
     tag = finalAttrs.version;
-    hash = "sha256-T1U+RI49GExjCSdKANsJWV1GSv8yjq1avK+fvskSeLk=";
+    hash = "sha256-iW7OCWJlJXg9zVslYgdk13LyLHl2nLJkNZViHrJ9bOE=";
   };
 
   build-system = [ setuptools ];
