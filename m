From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.pyexploitdb: 0.3.49 -> 0.3.50
Date: Sun, 25 Oct 2026 09:15:19 +0000
Message-ID: <578700.patch.f752e344fc69@nixpkgs.nixlore.dev>
In-Reply-To: <578700@nixpkgs.nixlore.dev>
References: <578700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578700/commits/f752e344fc69dbf217a7cdfd3cd8113e185355fa
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Hackman238/pyExploitDb/blob/master/ChangeLog.md
---
 pkgs/development/python-modules/pyexploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index c826b94fd9f5..d60ec2ffed2d 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexploitdb";
-  version = "0.3.49";
+  version = "0.3.50";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-DiTMTuvYilbQaaPXlw1bTwWKh89GNWbecxcG/e1dgtk=";
+    hash = "sha256-iSu8+azxhl0XM7KdKa9m7lWYrKC2dFjtZVJgz9og2Sc=";
   };
 
   build-system = [ setuptools ];
