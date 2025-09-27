From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.cfn-lint: 1.38.3 -> 1.39.1
Date: Sat, 27 Sep 2025 18:51:12 +0000
Message-ID: <446735.patch.34115c432fe4@nixpkgs.nixlore.dev>
In-Reply-To: <446735@nixpkgs.nixlore.dev>
References: <446735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446735/commits/34115c432fe4a149d4f14924605680d8f8f6c5a8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws-cloudformation/cfn-lint/compare/v1.38.3...v1.39.1

Changelog: https://github.com/aws-cloudformation/cfn-lint/blob/v1.39.1/CHANGELOG.md
---
 pkgs/development/python-modules/cfn-lint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cfn-lint/default.nix b/pkgs/development/python-modules/cfn-lint/default.nix
index e3bea6456b11..9c2b77df4134 100644
--- a/pkgs/development/python-modules/cfn-lint/default.nix
+++ b/pkgs/development/python-modules/cfn-lint/default.nix
@@ -22,7 +22,7 @@
 
 buildPythonPackage rec {
   pname = "cfn-lint";
-  version = "1.38.3";
+  version = "1.39.1";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -31,7 +31,7 @@ buildPythonPackage rec {
     owner = "aws-cloudformation";
     repo = "cfn-lint";
     tag = "v${version}";
-    hash = "sha256-n3NHmbo3qRhP7oqUOokw8oGnNXo4rhRhuAgL66hvfog=";
+    hash = "sha256-5j3sEniKTh8lzG1yHJQ4/84oPNZxxgJVs/1/c55U3aQ=";
   };
 
   build-system = [ setuptools ];
