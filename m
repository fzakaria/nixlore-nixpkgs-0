From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.pytest-regressions: 2.8.1 -> 2.8.3
Date: Mon, 29 Sep 2025 19:03:42 +0000
Message-ID: <447269.patch.9e96a798cd51@nixpkgs.nixlore.dev>
In-Reply-To: <447269@nixpkgs.nixlore.dev>
References: <447269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447269/commits/9e96a798cd515bfd7bd9f236d0b99d87e677936f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ESSS/pytest-regressions/compare/v2.8.1...v2.8.3

Changelog: https://github.com/ESSS/pytest-regressions/blob/v2.8.3/CHANGELOG.rst
---
 .../development/python-modules/pytest-regressions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-regressions/default.nix b/pkgs/development/python-modules/pytest-regressions/default.nix
index 18286d14fcd9..c6e7cf635d35 100644
--- a/pkgs/development/python-modules/pytest-regressions/default.nix
+++ b/pkgs/development/python-modules/pytest-regressions/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "pytest-regressions";
-  version = "2.8.1";
+  version = "2.8.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "ESSS";
     repo = "pytest-regressions";
     tag = "v${version}";
-    hash = "sha256-8FbPWKYHy/0ITrCx9044iYOR7B9g8tgEdV+QfUg4esk=";
+    hash = "sha256-YAnDRPfwR4tCGppzLt6QrJ1lQyO7JUOImn7YoJH2ir8=";
   };
 
   build-system = [ setuptools-scm ];
