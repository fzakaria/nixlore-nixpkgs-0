From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymisp: 2.5.34.1 -> 2.5.34.2
Date: Sat, 15 Aug 2026 20:17:36 +0000
Message-ID: <553096.patch.6a62de4dbefb@nixpkgs.nixlore.dev>
In-Reply-To: <553096@nixpkgs.nixlore.dev>
References: <553096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553096/commits/6a62de4dbefb9480e7e9644ef7f52c95153d7ecf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/MISP/PyMISP/compare/v2.5.34.1...v2.5.34.2

Changelog: https://github.com/MISP/PyMISP/blob/refs/tags/v2.5.34.2/CHANGELOG.txt
---
 pkgs/development/python-modules/pymisp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymisp/default.nix b/pkgs/development/python-modules/pymisp/default.nix
index 076d8a210b2c..196df1a43dab 100644
--- a/pkgs/development/python-modules/pymisp/default.nix
+++ b/pkgs/development/python-modules/pymisp/default.nix
@@ -28,7 +28,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pymisp";
-  version = "2.5.34.1";
+  version = "2.5.34.2";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -37,7 +37,7 @@ buildPythonPackage (finalAttrs: {
     owner = "MISP";
     repo = "PyMISP";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-68XJ6lqoNGnUneNIu0ZOKZhrumrt6CPLAt45UaZC5q0=";
+    hash = "sha256-d3veOFVQSA7jbiT02xmwIYYHdK+4gRkXOunc22YV20o=";
   };
 
   build-system = [ poetry-core ];
