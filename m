From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysignalclirestapi: 0.3.24 -> 0.3.25
Date: Sun, 22 Mar 2026 18:41:15 +0000
Message-ID: <502270.patch.e16bb4773a4b@nixpkgs.nixlore.dev>
In-Reply-To: <502270@nixpkgs.nixlore.dev>
References: <502270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502270/commits/e16bb4773a4bda15f5139fb3ad84273c53344ce3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bbernhard/pysignalclirestapi/compare/0.3.24...0.3.25

Changelog: https://github.com/bbernhard/pysignalclirestapi/releases/tag/0.3.25
---
 .../python-modules/pysignalclirestapi/default.nix         | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pysignalclirestapi/default.nix b/pkgs/development/python-modules/pysignalclirestapi/default.nix
index 882244293988..e998d2364e90 100644
--- a/pkgs/development/python-modules/pysignalclirestapi/default.nix
+++ b/pkgs/development/python-modules/pysignalclirestapi/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "pysignalclirestapi";
-  version = "0.3.24";
+  version = "0.3.25";
 
   pyproject = true;
 
@@ -17,12 +17,12 @@ buildPythonPackage rec {
     owner = "bbernhard";
     repo = "pysignalclirestapi";
     tag = version;
-    hash = "sha256-LGP/Oo4FCvOq3LuUZRYFkK2JV1kEu3MeCDgnYo+91o4=";
+    hash = "sha256-pMijhYKcy1w6aVKdpMU3e0CF48SMa7uQS7ky2Ifaq1w=";
   };
 
-  nativeBuildInputs = [ setuptools ];
+  build-system = [ setuptools ];
 
-  propagatedBuildInputs = [
+  dependencies = [
     requests
     six
   ];
