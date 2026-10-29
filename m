From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycaption: 2.3.13 -> 2.3.14
Date: Thu, 29 Oct 2026 03:59:33 +0000
Message-ID: <580374.patch.2a00e87c607b@nixpkgs.nixlore.dev>
In-Reply-To: <580374@nixpkgs.nixlore.dev>
References: <580374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580374/commits/2a00e87c607bb39ef5f6cd3649a231b5808fcf49
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pbs/pycaption/compare/2.3.13...2.3.14

Changelog: https://github.com/pbs/pycaption/blob/2.3.14/docs/changelog.rst
---
 pkgs/development/python-modules/pycaption/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pycaption/default.nix b/pkgs/development/python-modules/pycaption/default.nix
index 180c83de757d..3ed811bf242a 100644
--- a/pkgs/development/python-modules/pycaption/default.nix
+++ b/pkgs/development/python-modules/pycaption/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pycaption";
-  version = "2.3.13";
+  version = "2.3.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pbs";
     repo = "pycaption";
     tag = finalAttrs.version;
-    hash = "sha256-86ox/x155TvkrvQbj3T3Mh30/1p2bmMJ71eRcH+vbco=";
+    hash = "sha256-8EYqCAem0qy4y3LS8MnoWhdmovRODs1QyYqwBJ8C1cA=";
   };
 
   build-system = [ setuptools ];
