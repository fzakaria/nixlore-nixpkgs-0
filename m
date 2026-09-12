From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymisp: 2.5.34.2 -> 2.5.34.3
Date: Sat, 12 Sep 2026 07:50:12 +0000
Message-ID: <562513.patch.7d986ee0d895@nixpkgs.nixlore.dev>
In-Reply-To: <562513@nixpkgs.nixlore.dev>
References: <562513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562513/commits/7d986ee0d895ac53fa1259f673c7c6a9536ecbd5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MISP/PyMISP/compare/v2.5.34.2...v2.5.34.3

Changelog: https://github.com/MISP/PyMISP/blob/refs/tags/v2.5.34.3/CHANGELOG.txt
---
 pkgs/development/python-modules/pymisp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymisp/default.nix b/pkgs/development/python-modules/pymisp/default.nix
index 196df1a43dab..dfacfd961c3a 100644
--- a/pkgs/development/python-modules/pymisp/default.nix
+++ b/pkgs/development/python-modules/pymisp/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymisp";
-  version = "2.5.34.2";
+  version = "2.5.34.3";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     owner = "MISP";
     repo = "PyMISP";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-d3veOFVQSA7jbiT02xmwIYYHdK+4gRkXOunc22YV20o=";
+    hash = "sha256-BHA1rSXdusQC/oFERg2gpxi4zlug7qVQVRdNt8/Dkfg=";
   };
 
   build-system = [ poetry-core ];
