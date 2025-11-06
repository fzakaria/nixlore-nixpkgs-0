From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyfireservicerota: 0.0.46 -> 0.0.47
Date: Thu, 06 Nov 2025 18:01:16 +0000
Message-ID: <459219.patch.136e4c0286e4@nixpkgs.nixlore.dev>
In-Reply-To: <459219@nixpkgs.nixlore.dev>
References: <459219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459219/commits/136e4c0286e4d52157e34048c9cbf8813d057403
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cyberjunky/python-fireservicerota/compare/0.0.46...0.0.47

Changelog: https://github.com/cyberjunky/python-fireservicerota/releases/tag/0.0.47
---
 .../development/python-modules/pyfireservicerota/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pyfireservicerota/default.nix b/pkgs/development/python-modules/pyfireservicerota/default.nix
index 2fb94c1b28df..f9f19b7680ee 100644
--- a/pkgs/development/python-modules/pyfireservicerota/default.nix
+++ b/pkgs/development/python-modules/pyfireservicerota/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   pdm-backend,
   pytz,
@@ -12,11 +11,9 @@
 
 buildPythonPackage rec {
   pname = "pyfireservicerota";
-  version = "0.0.46";
+  version = "0.0.47";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "cyberjunky";
     repo = "python-fireservicerota";
