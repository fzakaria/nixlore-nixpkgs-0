From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.robotframework-seleniumlibrary: 6.8.0 -> 6.9.0
Date: Mon, 18 May 2026 18:33:45 +0000
Message-ID: <521664.patch.edeafee436e5@nixpkgs.nixlore.dev>
In-Reply-To: <521664@nixpkgs.nixlore.dev>
References: <521664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521664/commits/edeafee436e50b0b4640bf7f524f9747979b85eb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/robotframework/SeleniumLibrary/compare/v6.8.0...v6.9.0

Changelog: https://github.com/robotframework/SeleniumLibrary/blob/v6.9.0/docs/SeleniumLibrary-6.9.0.rst
---
 .../python-modules/robotframework-seleniumlibrary/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix b/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
index e961bf26a03b..a2002907ec4c 100644
--- a/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
+++ b/pkgs/development/python-modules/robotframework-seleniumlibrary/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "robotframework-seleniumlibrary";
-  version = "6.8.0";
+  version = "6.9.0";
   pyproject = true;
 
   # no tests included in PyPI tarball
@@ -23,7 +23,7 @@ buildPythonPackage (finalAttrs: {
     owner = "robotframework";
     repo = "SeleniumLibrary";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TyYlcmoV5q3mfV4II/7P/SApfSNd3yC1EFYcuHllcyQ=";
+    hash = "sha256-NiB1dJWivyDc1ucldQ2cs3jTWt3hHY6AGsboKPmY+mo=";
   };
 
   build-system = [ setuptools ];
