From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.poetry-core: 2.1.3 -> 2.2.0
Date: Sun, 14 Sep 2025 16:06:03 +0000
Message-ID: <442936.patch.fbcc6326a7db@nixpkgs.nixlore.dev>
In-Reply-To: <442936@nixpkgs.nixlore.dev>
References: <442936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442936/commits/fbcc6326a7db1f7acfcf4c8f3bba997fdd33c74d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/python-poetry/poetry-core/compare/2.1.3...2.2.0

Changelog: https://github.com/python-poetry/poetry-core/blob/2.2.0/CHANGELOG.md
---
 pkgs/development/python-modules/poetry-core/default.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/poetry-core/default.nix b/pkgs/development/python-modules/poetry-core/default.nix
index 0d9a5c4ecdee..c26bd164c72c 100644
--- a/pkgs/development/python-modules/poetry-core/default.nix
+++ b/pkgs/development/python-modules/poetry-core/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   build,
   gitMinimal,
   pytest-cov-stub,
@@ -17,16 +16,14 @@
 
 buildPythonPackage rec {
   pname = "poetry-core";
-  version = "2.1.3";
+  version = "2.2.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "python-poetry";
     repo = "poetry-core";
     tag = version;
-    hash = "sha256-CgaWlqjvBTN7GuerzmO5IiEdXxYH6pmTDj9IsNJlCBE=";
+    hash = "sha256-WLPG8BiM+927qSC+ly5H2IAE2Htm8+wLEjK2AFnMJ58=";
   };
 
   nativeCheckInputs = [
