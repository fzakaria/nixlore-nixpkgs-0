From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3Packages.pypdf: 7.2.0 -> 7.3.1
Date: Thu, 10 Dec 2026 17:37:29 +0000
Message-ID: <600436.patch.0dfca50be264@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/0dfca50be2646c3cd0afecfcc12aa86b768b2470
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/py-pdf/pypdf/compare/7.2.0...7.3.1

Changelog: https://github.com/py-pdf/pypdf/blob/7.3.1/CHANGELOG.md
---
 pkgs/development/python-modules/pypdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pypdf/default.nix b/pkgs/development/python-modules/pypdf/default.nix
index fa51b877f01a..b940bcca2cc1 100644
--- a/pkgs/development/python-modules/pypdf/default.nix
+++ b/pkgs/development/python-modules/pypdf/default.nix
@@ -26,7 +26,7 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "pypdf";
-  version = "7.2.0";
+  version = "7.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     tag = finalAttrs.version;
     # fetch sample files used in tests
     fetchSubmodules = true;
-    hash = "sha256-chgdoLSpE2m7HXaX9Z3wkvZd639vgK7QA4PEQBnkyhM=";
+    hash = "sha256-vOxOAF+U5I0xUosaOom9nQxO4qqjVLy4uyzRH9trh08=";
   };
 
   outputs = [
