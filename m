From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.typer-shell: 0.2.1 -> 1.0.3
Date: Mon, 01 Sep 2025 19:01:57 +0000
Message-ID: <439293.patch.455fa0b19162@nixpkgs.nixlore.dev>
In-Reply-To: <439293@nixpkgs.nixlore.dev>
References: <439293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439293/commits/455fa0b191623a8f2c0f50df5cf7b3cdb9f838d9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/typer-shell/default.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/typer-shell/default.nix b/pkgs/development/python-modules/typer-shell/default.nix
index cdc436273118..973d481fff7d 100644
--- a/pkgs/development/python-modules/typer-shell/default.nix
+++ b/pkgs/development/python-modules/typer-shell/default.nix
@@ -1,11 +1,11 @@
 {
   lib,
   buildPythonPackage,
-  click,
   click-shell,
+  click,
   fetchFromGitHub,
+  hatchling,
   iterfzf,
-  poetry-core,
   pythonOlder,
   pyyaml,
   rich,
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "typer-shell";
-  version = "0.2.1";
+  version = "1.0.3";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "FergusFettes";
     repo = "typer-shell";
     tag = "v${version}";
-    hash = "sha256-ch5xElSIIIYNtE1Wb6aWUvbV0gT5MU1sLIY+suYzjHE=";
+    hash = "sha256-vjinzBCaEPWbroxT7OmUQIvtwlPivYO0soGqvyRXVc4=";
   };
 
   pythonRelaxDeps = [
@@ -32,7 +32,7 @@ buildPythonPackage rec {
     "typer"
   ];
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     click
