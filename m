From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ua-parser: 1.0.1 -> 1.0.2
Date: Mon, 06 Apr 2026 18:39:56 +0000
Message-ID: <507342.patch.3404e2f651cb@nixpkgs.nixlore.dev>
In-Reply-To: <507342@nixpkgs.nixlore.dev>
References: <507342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507342/commits/3404e2f651cb0d3ece411823dcec0509bc87f919
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ua-parser/uap-python/compare/1.0.1...1.0.2

Changelog: https://github.com/ua-parser/uap-python/releases/tag/1.0.2
---
 pkgs/development/python-modules/ua-parser/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/ua-parser/default.nix b/pkgs/development/python-modules/ua-parser/default.nix
index 2fe36aa84e7a..7faa54029e9a 100644
--- a/pkgs/development/python-modules/ua-parser/default.nix
+++ b/pkgs/development/python-modules/ua-parser/default.nix
@@ -6,14 +6,13 @@
   pyyaml,
   pytestCheckHook,
   setuptools,
-  setuptools-scm,
   ua-parser-builtins,
   ua-parser-rs,
 }:
 
 buildPythonPackage rec {
   pname = "ua-parser";
-  version = "1.0.1";
+  version = "1.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -21,13 +20,12 @@ buildPythonPackage rec {
     repo = "uap-python";
     tag = version;
     fetchSubmodules = true;
-    hash = "sha256-l8EBQq5Hqw/Vx4zvWy2QQ1m7mrAiqYNK2x3yUmJj8Xw=";
+    hash = "sha256-KKQlM1AonRqanhWlWIqPMoD+AzDCdwAzBsAbhqpZ4cs=";
   };
 
   build-system = [
     pyyaml
     setuptools
-    setuptools-scm
   ];
 
   dependencies = [
