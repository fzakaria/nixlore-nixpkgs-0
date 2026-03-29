From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysvn: 1.9.23 -> 1.9.25
Date: Sun, 29 Mar 2026 01:50:36 +0000
Message-ID: <504563.patch.57373374cd58@nixpkgs.nixlore.dev>
In-Reply-To: <504563@nixpkgs.nixlore.dev>
References: <504563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504563/commits/57373374cd58d2d88d4a869ec9ef3509f76c8b53
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pysvn/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysvn/default.nix b/pkgs/development/python-modules/pysvn/default.nix
index 4616cc98e196..dba40e596a18 100644
--- a/pkgs/development/python-modules/pysvn/default.nix
+++ b/pkgs/development/python-modules/pysvn/default.nix
@@ -14,12 +14,12 @@
 
 buildPythonPackage rec {
   pname = "pysvn";
-  version = "1.9.23";
+  version = "1.9.25";
   pyproject = false;
 
   src = fetchurl {
     url = "mirror://sourceforge/project/pysvn/pysvn/V${version}/pysvn-${version}.tar.gz";
-    hash = "sha256-ABru1nng1RaYfZwe0Z0NxE90rU/J2h/BhzUnvgrasCk=";
+    hash = "sha256-M9LzUr/6FZSUWFQdGM6Ew1/ySE5C/Q7cNXi+jGa+JdY=";
   };
 
   patches = [ ./replace-python-first.patch ];
