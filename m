From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexploitdb: 0.3.46 -> 0.3.47
Date: Sun, 04 Oct 2026 15:44:33 +0000
Message-ID: <570201.patch.916b70fc51b4@nixpkgs.nixlore.dev>
In-Reply-To: <570201@nixpkgs.nixlore.dev>
References: <570201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570201/commits/916b70fc51b43f1a7c443a123f2d42673aa85375
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Hackman238/pyExploitDb/blob/master/ChangeLog.md
---
 pkgs/development/python-modules/pyexploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index 3f43268ce331..459a4c62b088 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexploitdb";
-  version = "0.3.46";
+  version = "0.3.47";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-D3dAGHaIR6z+jhV11ZcYE9l3RgkSQARTYFxCn56vzas=";
+    hash = "sha256-7jWcmB83PXTliGnZQY4vNuMJVGL0+6weVNjcP6x6RCY=";
   };
 
   build-system = [ setuptools ];
