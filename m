From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] python3Packages.python-ipware: 3.0.0 -> 4.1.1
Date: Wed, 14 Oct 2026 20:54:45 +0000
Message-ID: <574142.patch.a2247b515c48@nixpkgs.nixlore.dev>
In-Reply-To: <574142@nixpkgs.nixlore.dev>
References: <574142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574142/commits/a2247b515c48659af01f7b2705ce8ded376a5cab
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/un33k/python-ipware/compare/v3.0.0...v4.1.1

Changelog: https://github.com/un33k/python-ipware/blob/v4.1.1/CHANGELOG.md
---
 pkgs/development/python-modules/python-ipware/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/python-ipware/default.nix b/pkgs/development/python-modules/python-ipware/default.nix
index 7c00ebb9755f..f7c6b2bc5298 100644
--- a/pkgs/development/python-modules/python-ipware/default.nix
+++ b/pkgs/development/python-modules/python-ipware/default.nix
@@ -2,23 +2,23 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  setuptools,
+  hatchling,
   unittestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "python-ipware";
-  version = "3.0.0";
+  version = "4.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "un33k";
     repo = "python-ipware";
     tag = "v${version}";
-    hash = "sha256-S8/HbRztYGzrpLQRTHcvO7Zv3mNn/0+y5PNBYLpd++E=";
+    hash = "sha256-PYWOihNMHaYAnDeLQ2T5RnS5N9T1E5skv33EANgVdX8=";
   };
 
-  build-system = [ setuptools ];
+  build-system = [ hatchling ];
 
   nativeCheckInputs = [ unittestCheckHook ];
 
