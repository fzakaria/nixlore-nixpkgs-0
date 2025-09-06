From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-mock: 3.14.1 -> 3.15.0
Date: Sat, 06 Sep 2025 02:26:52 +0000
Message-ID: <440569.patch.e85d0f0f8cdd@nixpkgs.nixlore.dev>
In-Reply-To: <440569@nixpkgs.nixlore.dev>
References: <440569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440569/commits/e85d0f0f8cdd8663b6533bb67e111e6af8d4a8be
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytest-dev/pytest-mock/compare/v3.14.1...v3.15.0

Changelog: https://github.com/pytest-dev/pytest-mock/blob/v3.15.0/CHANGELOG.rst
---
 pkgs/development/python-modules/pytest-mock/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-mock/default.nix b/pkgs/development/python-modules/pytest-mock/default.nix
index 0f2b0dd6012c..1dc9f25ea63f 100644
--- a/pkgs/development/python-modules/pytest-mock/default.nix
+++ b/pkgs/development/python-modules/pytest-mock/default.nix
@@ -11,17 +11,17 @@
 
 buildPythonPackage rec {
   pname = "pytest-mock";
-  version = "3.14.1";
+  version = "3.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pytest-dev";
     repo = "pytest-mock";
     tag = "v${version}";
-    hash = "sha256-aOa/MQAgQePX/NivQ6G37r70sZnqBA+y+GXvPVBxmvs=";
+    hash = "sha256-a9Mu0FfU8rTbMeA1YoM/Kb5R2IUO8FyzQfscBVuBFfo=";
   };
 
-  nativeBuildInputs = [
+  build-system = [
     setuptools
     setuptools-scm
   ];
