From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.aioecowitt: 2025.9.0 -> 2025.9.1
Date: Thu, 11 Sep 2025 16:55:25 +0000
Message-ID: <442094.patch.fa19c9a8c216@nixpkgs.nixlore.dev>
In-Reply-To: <442094@nixpkgs.nixlore.dev>
References: <442094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442094/commits/fa19c9a8c2168635d25b32162e7406819e9c6d24
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant-libs/aioecowitt/compare/2025.9.0...2025.9.1

Changelog: https://github.com/home-assistant-libs/aioecowitt/releases/tag/2025.9.1
---
 pkgs/development/python-modules/aioecowitt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioecowitt/default.nix b/pkgs/development/python-modules/aioecowitt/default.nix
index 54b86e5fb2d7..91b27e1e55e7 100644
--- a/pkgs/development/python-modules/aioecowitt/default.nix
+++ b/pkgs/development/python-modules/aioecowitt/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "aioecowitt";
-  version = "2025.9.0";
+  version = "2025.9.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "home-assistant-libs";
     repo = "aioecowitt";
     tag = version;
-    hash = "sha256-i8F7vEtuorBHY7/bm+RqnUmb9CR4iopjlyPJPQ5GoMg=";
+    hash = "sha256-NLVxQ7xQJiI0G9MXuVK+dWSYbA9AS7NAEEOBSCCQI88=";
   };
 
   build-system = [ setuptools ];
