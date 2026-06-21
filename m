From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pycaption: 2.2.22 -> 2.2.23
Date: Sun, 21 Jun 2026 23:15:42 +0000
Message-ID: <534073.patch.defc19aa4ed4@nixpkgs.nixlore.dev>
In-Reply-To: <534073@nixpkgs.nixlore.dev>
References: <534073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534073/commits/defc19aa4ed4fe8b80706b6b612321dca4e4db68
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pbs/pycaption/compare/2.2.22...2.2.23

Changelog: https://github.com/pbs/pycaption/blob/2.2.23/docs/changelog.rst
---
 pkgs/development/python-modules/pycaption/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycaption/default.nix b/pkgs/development/python-modules/pycaption/default.nix
index 71b0e8dcc957..abfdb2acd532 100644
--- a/pkgs/development/python-modules/pycaption/default.nix
+++ b/pkgs/development/python-modules/pycaption/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "pycaption";
-  version = "2.2.22";
+  version = "2.2.23";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pbs";
     repo = "pycaption";
     tag = version;
-    hash = "sha256-EHw4Ev5AyFvinZtN0NZPl+Egs6KQ9/OzDHZf+mhqztc=";
+    hash = "sha256-7U2TgjEgRYiDW0xkTRm4eyU3yHBqnfLqEw7/ZgdGJsI=";
   };
 
   build-system = [ setuptools ];
