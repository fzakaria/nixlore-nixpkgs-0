From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-jsonpath: 2.0.1 -> 2.0.2
Date: Tue, 06 Jan 2026 10:02:19 +0000
Message-ID: <477401.patch.80333f43eb37@nixpkgs.nixlore.dev>
In-Reply-To: <477401@nixpkgs.nixlore.dev>
References: <477401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477401/commits/80333f43eb37bdfa37e99bb47069cbdb8cdcf102
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jg-rp/python-jsonpath/compare/v2.0.1...v2.0.2

Changelog: https://github.com/jg-rp/python-jsonpath/blob/v2.0.2/CHANGELOG.md
---
 .../python-modules/python-jsonpath/default.nix        | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/python-jsonpath/default.nix b/pkgs/development/python-modules/python-jsonpath/default.nix
index fbc94587688a..587425be0b6a 100644
--- a/pkgs/development/python-modules/python-jsonpath/default.nix
+++ b/pkgs/development/python-modules/python-jsonpath/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "python-jsonpath";
-  version = "2.0.1";
+  version = "2.0.2";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -17,14 +17,7 @@ buildPythonPackage rec {
     repo = "python-jsonpath";
     tag = "v${version}";
     fetchSubmodules = true;
-    preFetch = ''
-      # can't clone using ssh
-      # https://github.com/jg-rp/python-jsonpath/pull/122
-      export GIT_CONFIG_COUNT=1
-      export GIT_CONFIG_KEY_0=url.https://github.com/.insteadOf
-      export GIT_CONFIG_VALUE_0=git@github.com:
-    '';
-    hash = "sha256-DiXBIo/I36rrn+RCQda+khfViCnzHwiGzK2X9ACF3io=";
+    hash = "sha256-eVypnFeqFW2WJfCinWXJulVtxaFpNomK2tZNbmxsxrY=";
   };
 
   build-system = [ hatchling ];
