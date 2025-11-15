From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.coverage: 7.11.0 -> 7.11.3
Date: Sat, 15 Nov 2025 17:24:20 +0000
Message-ID: <461984.patch.4568ce9463d8@nixpkgs.nixlore.dev>
In-Reply-To: <461984@nixpkgs.nixlore.dev>
References: <461984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461984/commits/4568ce9463d8716d1e9b33b90b094df62ada7cef
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/coveragepy/coveragepy/compare/7.11.0...7.11.3

Changelog: https://github.com/coveragepy/coveragepy/blob/7.11.3/CHANGES.rst
---
 pkgs/development/python-modules/coverage/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/coverage/default.nix b/pkgs/development/python-modules/coverage/default.nix
index 53374790cedd..9d262342d07a 100644
--- a/pkgs/development/python-modules/coverage/default.nix
+++ b/pkgs/development/python-modules/coverage/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "coverage";
-  version = "7.11.0";
+  version = "7.11.3";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "nedbat";
+    owner = "coveragepy";
     repo = "coveragepy";
     tag = version;
-    hash = "sha256-l4JeGgy+WAN6NHz0ZkPYqiNw0k5VxaX32Vcp11sylgU=";
+    hash = "sha256-NE5lvAy7TjsQwvduYS3+qo96YOymCIyepdPYTyIe3IA=";
   };
 
   build-system = [ setuptools ];
@@ -69,9 +69,9 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/nedbat/coveragepy/blob/${src.tag}/CHANGES.rst";
+    changelog = "https://github.com/coveragepy/coveragepy/blob/${src.tag}/CHANGES.rst";
     description = "Code coverage measurement for Python";
-    homepage = "https://github.com/nedbat/coveragepy";
+    homepage = "https://github.com/coveragepy/coveragepy";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
