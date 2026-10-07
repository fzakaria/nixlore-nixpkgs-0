From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.ourgroceries: 1.5.4 -> 1.6.0
Date: Wed, 07 Oct 2026 16:29:41 +0000
Message-ID: <571402.patch.5214df560365@nixpkgs.nixlore.dev>
In-Reply-To: <571402@nixpkgs.nixlore.dev>
References: <571402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571402/commits/5214df5603659db46506be0aeda3e6722a691bb1
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/ljmerza/py-our-groceries/releases/tag/1.6.0
---
 pkgs/development/python-modules/ourgroceries/default.nix | 9 ++-------
 1 file changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/ourgroceries/default.nix b/pkgs/development/python-modules/ourgroceries/default.nix
index b95a92ed680c..91c55ff69c2c 100644
--- a/pkgs/development/python-modules/ourgroceries/default.nix
+++ b/pkgs/development/python-modules/ourgroceries/default.nix
@@ -9,21 +9,16 @@
 
 buildPythonPackage rec {
   pname = "ourgroceries";
-  version = "1.5.4";
+  version = "1.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ljmerza";
     repo = "py-our-groceries";
     tag = version;
-    hash = "sha256-tlgctQvbR2YzM6Q1A/P1i40LSt4/2hsetlDeO07RBPE=";
+    hash = "sha256-s6koCh6udktS/NTp67QpyYjzhSYAn874B8FxeBbp2og=";
   };
 
-  postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail "version='1.5.3'" "version='${version}'"
-  '';
-
   build-system = [ setuptools ];
 
   dependencies = [
