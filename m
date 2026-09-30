From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexploitdb: 0.3.45 -> 0.3.46
Date: Wed, 30 Sep 2026 10:49:09 +0000
Message-ID: <568585.patch.1f25d7abd3da@nixpkgs.nixlore.dev>
In-Reply-To: <568585@nixpkgs.nixlore.dev>
References: <568585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568585/commits/1f25d7abd3da7b77e1563e26dce59b218fca24c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Hackman238/pyExploitDb/blob/master/ChangeLog.md
---
 pkgs/development/python-modules/pyexploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index 6b67f1b9357a..3f43268ce331 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexploitdb";
-  version = "0.3.45";
+  version = "0.3.46";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Gl5wpbq2iI5LU/SPp4VaTvBNLv6YX6ej8RGGfA05La4=";
+    hash = "sha256-D3dAGHaIR6z+jhV11ZcYE9l3RgkSQARTYFxCn56vzas=";
   };
 
   build-system = [ setuptools ];
