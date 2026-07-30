From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dep-scan: 6.2.0 -> 6.3.0
Date: Thu, 30 Jul 2026 17:45:26 +0000
Message-ID: <547468.patch.0412fc9c68a8@nixpkgs.nixlore.dev>
In-Reply-To: <547468@nixpkgs.nixlore.dev>
References: <547468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547468/commits/0412fc9c68a8e2a7a75a66751f5d7eec7295a4e9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/owasp-dep-scan/dep-scan/releases/tag/v6.3.0
---
 pkgs/by-name/de/dep-scan/package.nix                        | 4 ++--
 pkgs/development/python-modules/ds-analysis-lib/default.nix | 6 ++++++
 2 files changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
index c079070f8a75..3c09f9be7dd7 100644
--- a/pkgs/by-name/de/dep-scan/package.nix
+++ b/pkgs/by-name/de/dep-scan/package.nix
@@ -9,14 +9,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "dep-scan";
-  version = "6.2.0";
+  version = "6.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "owasp-dep-scan";
     repo = "dep-scan";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pMqEzJhGVmLhy4HJE6O/doYGMPiys7KqM5jW5pJI6sU=";
+    hash = "sha256-DQo8GLO2d9QqS44zwkAt5I3GWk/pi4HAF/CChKf1SB4=";
   };
 
   build-system = with python3Packages; [ setuptools ];
diff --git a/pkgs/development/python-modules/ds-analysis-lib/default.nix b/pkgs/development/python-modules/ds-analysis-lib/default.nix
index c9b9442bca1c..edb038bdab7f 100644
--- a/pkgs/development/python-modules/ds-analysis-lib/default.nix
+++ b/pkgs/development/python-modules/ds-analysis-lib/default.nix
@@ -10,6 +10,9 @@
   appthreat-vulnerability-db,
   custom-json-diff,
   cvss,
+  ds-xbom-lib,
+  jsonschema,
+  referencing,
   rich,
   toml,
 
@@ -34,6 +37,9 @@ buildPythonPackage rec {
     appthreat-vulnerability-db
     custom-json-diff
     cvss
+    ds-xbom-lib
+    jsonschema
+    referencing
     rich
     toml
   ];
