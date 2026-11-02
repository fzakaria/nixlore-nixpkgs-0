From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.aiohomematic: 2026.10.5 -> 2026.11.1
Date: Mon, 02 Nov 2026 20:46:36 +0000
Message-ID: <582407.patch.23aa4cdf6267@nixpkgs.nixlore.dev>
In-Reply-To: <582407@nixpkgs.nixlore.dev>
References: <582407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582407/commits/23aa4cdf6267b6482140028b5dd148c05d15622f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SukramJ/aiohomematic/compare/2026.10.5...2026.11.1

Changelog: https://github.com/SukramJ/aiohomematic/blob/2026.11.1/changelog.md
---
 pkgs/development/python-modules/aiohomematic/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/aiohomematic/default.nix b/pkgs/development/python-modules/aiohomematic/default.nix
index 4b342ee50189..bc0ae533f52a 100644
--- a/pkgs/development/python-modules/aiohomematic/default.nix
+++ b/pkgs/development/python-modules/aiohomematic/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aiohomematic";
-  version = "2026.10.5";
+  version = "2026.11.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -29,7 +29,7 @@ buildPythonPackage (finalAttrs: {
     owner = "SukramJ";
     repo = "aiohomematic";
     tag = finalAttrs.version;
-    hash = "sha256-PLEht1xJkhJpGTWViiX9gX4GtGjhzcBYJMZZ7l0CGbY=";
+    hash = "sha256-+u3BDTQ3l/viIo/fnH86PC7J8y4zAwbwKDLQ2Nx7LYs=";
   };
 
   build-system = [ setuptools ];
@@ -55,7 +55,6 @@ buildPythonPackage (finalAttrs: {
 
   disabledTestPaths = [
     "tests/benchmarks"
-    "tests/github_scripts"
   ];
 
   pythonImportsCheck = [ "aiohomematic" ];
