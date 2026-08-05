From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexploitdb: 0.3.37 -> 0.3.38
Date: Wed, 05 Aug 2026 07:38:00 +0000
Message-ID: <549423.patch.7cbb0438bb63@nixpkgs.nixlore.dev>
In-Reply-To: <549423@nixpkgs.nixlore.dev>
References: <549423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549423/commits/7cbb0438bb63937e56159462ff06c1652802298a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Hackman238/pyExploitDb/blob/master/ChangeLog.md
---
 pkgs/development/python-modules/pyexploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index cf55e16c2c3d..005b3c78ca8b 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexploitdb";
-  version = "0.3.37";
+  version = "0.3.38";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Pl5Ve0IxRW+8gGT07EaIGE4G1C0SNJnTXNEK0KLHnOE=";
+    hash = "sha256-qFbUC9lGaUgOqm6ERhbiccxEexaQzht2Khre7GiZSVQ=";
   };
 
   build-system = [ setuptools ];
