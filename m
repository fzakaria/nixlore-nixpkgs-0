From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pypdf: 6.21.4 -> 7.0.0
Date: Tue, 10 Nov 2026 18:10:42 +0000
Message-ID: <586304.patch.679406e97e89@nixpkgs.nixlore.dev>
In-Reply-To: <586304@nixpkgs.nixlore.dev>
References: <586304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586304/commits/679406e97e891e33057dcfcd889a791bb21aad12
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-pdf/pypdf/compare/6.21.4...7.0.0

Changelog: https://github.com/py-pdf/pypdf/blob/7.0.0/CHANGELOG.md
(cherry picked from commit df08cd6a1a2feb47a780c02981729525206e196e)
---
 pkgs/development/python-modules/pypdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index 59126744a426..d3ce21dba19d 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pypdf";
-  version = "6.21.4";
+  version = "7.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     tag = finalAttrs.version;
     # fetch sample files used in tests
     fetchSubmodules = true;
-    hash = "sha256-q1dM5InR7yuv3DdnemT3i32jZBUlCQhpY/XJuXUZgew=";
+    hash = "sha256-UqJgeCSIMQn2Bgt1G4Ujvvsuyts0eVlsfTx+h+yUwOI=";
   };
 
   outputs = [
