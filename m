From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyaxencoapi: 1.0.7 -> 1.0.7.post1
Date: Thu, 05 Nov 2026 00:48:23 +0000
Message-ID: <583406.patch.66f5b86151bc@nixpkgs.nixlore.dev>
In-Reply-To: <583406@nixpkgs.nixlore.dev>
References: <583406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583406/commits/66f5b86151bc8b3257d5d08bf128c60f140ae570
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AXENCO-FR/ha-py-axenco-api/compare/v1.0.7...v1.0.7.post1

Changelog: https://github.com/AXENCO-FR/ha-py-axenco-api/releases/tag/v1.0.7.post1
---
 pkgs/development/python-modules/pyaxencoapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyaxencoapi/default.nix b/pkgs/development/python-modules/pyaxencoapi/default.nix
index 9053e8b558e4..0afe1b14a247 100644
--- a/pkgs/development/python-modules/pyaxencoapi/default.nix
+++ b/pkgs/development/python-modules/pyaxencoapi/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyaxencoapi";
-  version = "1.0.7";
+  version = "1.0.7.post1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AXENCO-FR";
     repo = "ha-py-axenco-api";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Ml58+kstIpqQUXDt/jpZeR8ueu5U3nnH7hiUcZxveAM=";
+    hash = "sha256-br3HR7uWjD5WSmO3dwtUfRx13rGfDpI9a0Igt/aG3yo=";
   };
 
   build-system = [ setuptools ];
