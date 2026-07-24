From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.quart: 0.20.0 -> 0.21.0
Date: Fri, 24 Jul 2026 13:51:07 +0000
Message-ID: <545241.patch.2f99d4b2419e@nixpkgs.nixlore.dev>
In-Reply-To: <545241@nixpkgs.nixlore.dev>
References: <545241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545241/commits/2f99d4b2419e39067931930247668418cfed0a54
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pallets/quart/blob/0.21.0/CHANGES.md
---
 pkgs/development/python-modules/quart/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/quart/default.nix b/pkgs/development/python-modules/quart/default.nix
index 13c862261919..a4e6789c5c4a 100644
--- a/pkgs/development/python-modules/quart/default.nix
+++ b/pkgs/development/python-modules/quart/default.nix
@@ -30,14 +30,14 @@
 
 buildPythonPackage rec {
   pname = "quart";
-  version = "0.20.0";
+  version = "0.21.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pallets";
     repo = "quart";
     tag = version;
-    hash = "sha256-NApev3nRBS4QDMGq8++rSmK5YgeljkaVAsdezsTbZr4=";
+    hash = "sha256-BrZtknO8Xne5r4CENF0Uz8NVc8Zc+Yu35spvPw7qZ/w=";
   };
 
   build-system = [ flit-core ];
@@ -67,11 +67,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # click 8.4 compat
-    "test_cli_blueprints"
-  ];
-
   meta = {
     description = "Async Python micro framework for building web applications";
     mainProgram = "quart";
