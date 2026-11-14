From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.reqif: 0.0.54 -> 0.1.0
Date: Sat, 14 Nov 2026 03:19:52 +0000
Message-ID: <587944.patch.b0303523316b@nixpkgs.nixlore.dev>
In-Reply-To: <587944@nixpkgs.nixlore.dev>
References: <587944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587944/commits/b0303523316bc034cbc5549feae0642b4c322218
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/strictdoc-project/reqif/compare/0.0.54...0.1.0

Changelog: https://github.com/strictdoc-project/reqif/releases/tag/0.1.0
---
 pkgs/development/python-modules/reqif/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/reqif/default.nix b/pkgs/development/python-modules/reqif/default.nix
index 488ffbb00a6b..2ebf6066be30 100644
--- a/pkgs/development/python-modules/reqif/default.nix
+++ b/pkgs/development/python-modules/reqif/default.nix
@@ -5,6 +5,7 @@
   hatchling,
   jinja2,
   lxml,
+  openpyxl,
   pytestCheckHook,
   python,
   xmlschema,
@@ -12,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "reqif";
-  version = "0.0.54";
+  version = "0.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "strictdoc-project";
     repo = "reqif";
     tag = version;
-    hash = "sha256-42iDfZTlNiYMWz/l5NO4aQ/MqfhNj/RXcv9qOiAaloM=";
+    hash = "sha256-aMjq2x9/aC7HRDL2T2v/yvz+TP+AAKSY3e/TmboKq9Q=";
   };
 
   postPatch = ''
@@ -32,7 +33,7 @@ buildPythonPackage rec {
     hatchling
   ];
 
-  dependencies = with python.pkgs; [
+  dependencies = [
     lxml
     jinja2
     xmlschema
