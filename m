From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.calmjs-parse: 1.3.3 -> 1.3.4
Date: Mon, 10 Nov 2025 16:32:49 +0000
Message-ID: <460396.patch.66db77627fc2@nixpkgs.nixlore.dev>
In-Reply-To: <460396@nixpkgs.nixlore.dev>
References: <460396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460396/commits/66db77627fc2e24d0cc4607f0a83d205df882798
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/calmjs/calmjs.parse/compare/1.3.3...1.3.4

Changelog: https://github.com/calmjs/calmjs.parse/blob/refs/tags/1.3.4/CHANGES.rst
---
 .../python-modules/calmjs-parse/default.nix         | 13 ++++++-------
 1 file changed, 6 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/calmjs-parse/default.nix b/pkgs/development/python-modules/calmjs-parse/default.nix
index 59818f92153e..ae6a1fa38b4a 100644
--- a/pkgs/development/python-modules/calmjs-parse/default.nix
+++ b/pkgs/development/python-modules/calmjs-parse/default.nix
@@ -9,15 +9,14 @@
 
 buildPythonPackage rec {
   pname = "calmjs-parse";
-  version = "1.3.3";
-
+  version = "1.3.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "calmjs";
     repo = "calmjs.parse";
     tag = version;
-    hash = "sha256-aGGIwQBHToujc69zzIeEbvmYwLKA5X3bamVWBRmJtSE=";
+    hash = "sha256-OX3031omx9PdrVeNbekWzJKrrrKleP7q7yDosKsvH8U=";
   };
 
   postPatch = ''
@@ -46,11 +45,11 @@ buildPythonPackage rec {
     "calmjs.parse.walkers"
   ];
 
-  meta = with lib; {
-    changelog = "https://github.com/calmjs/calmjs.parse/blob/${src.rev}/CHANGES.rst";
+  meta = {
+    changelog = "https://github.com/calmjs/calmjs.parse/blob/${src.tag}/CHANGES.rst";
     description = "Various parsers for ECMA standards";
     homepage = "https://github.com/calmjs/calmjs.parse";
-    license = licenses.mit;
-    maintainers = with maintainers; [ dotlambda ];
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ dotlambda ];
   };
 }
