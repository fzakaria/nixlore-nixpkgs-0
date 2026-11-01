From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytest-benchmark: 5.3.0 -> 5.3.1
Date: Sun, 01 Nov 2026 23:28:20 +0000
Message-ID: <581998.patch.678b674ac965@nixpkgs.nixlore.dev>
In-Reply-To: <581998@nixpkgs.nixlore.dev>
References: <581998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581998/commits/678b674ac965e952fd65c2c0c19245d1e4ac21a4
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ionelmc/pytest-benchmark/compare/v5.3.0...v5.3.1

Changelog: https://github.com/ionelmc/pytest-benchmark/blob/v5.3.1/CHANGELOG.rst
---
 pkgs/development/python-modules/pytest-benchmark/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytest-benchmark/default.nix b/pkgs/development/python-modules/pytest-benchmark/default.nix
index 5bb2386b3dfa..f9a78280342c 100644
--- a/pkgs/development/python-modules/pytest-benchmark/default.nix
+++ b/pkgs/development/python-modules/pytest-benchmark/default.nix
@@ -20,14 +20,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytest-benchmark";
-  version = "5.3.0";
+  version = "5.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ionelmc";
     repo = "pytest-benchmark";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-f3v+jAPMz4Cc+Al3pwqb887QzhGI5k5W80C4Vnk4qt4=";
+    hash = "sha256-PPrkvqfW0YOPgxJhiUDIQLw04oNX0kl4JoXakBO6Pok=";
   };
 
   build-system = [ setuptools ];
