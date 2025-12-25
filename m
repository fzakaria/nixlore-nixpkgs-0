From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.axis: 65 -> 66
Date: Thu, 25 Dec 2025 14:54:53 +0000
Message-ID: <474128.patch.81b0db5419e1@nixpkgs.nixlore.dev>
In-Reply-To: <474128@nixpkgs.nixlore.dev>
References: <474128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474128/commits/81b0db5419e182d66e04417b4c69c0bd0495ae1b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kane610/axis/compare/v65...v66

Changelog: https://github.com/Kane610/axis/releases/tag/v66
---
 pkgs/development/python-modules/axis/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/axis/default.nix b/pkgs/development/python-modules/axis/default.nix
index 888cf7aff198..6062cce8beee 100644
--- a/pkgs/development/python-modules/axis/default.nix
+++ b/pkgs/development/python-modules/axis/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "axis";
-  version = "65";
+  version = "66";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "Kane610";
     repo = "axis";
     tag = "v${version}";
-    hash = "sha256-65njqnnahpYhx5CShjWOuNlkckQbt8tMjKf8OUCrmbw=";
+    hash = "sha256-h3ySZeGlWeWIywtZoK8LcnxaqRe6lvJ7VTds1J+Jc3M=";
   };
 
   postPatch = ''
