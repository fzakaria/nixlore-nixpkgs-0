From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexploitdb: 0.3.54 -> 0.3.55
Date: Mon, 30 Nov 2026 10:01:04 +0000
Message-ID: <595490.patch.bb57188e487c@nixpkgs.nixlore.dev>
In-Reply-To: <595490@nixpkgs.nixlore.dev>
References: <595490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595490/commits/bb57188e487cbda586320b399bf35b553c1023dc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Hackman238/pyExploitDb/blob/master/ChangeLog.md
---
 pkgs/development/python-modules/pyexploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index 6bd3a7ab4022..c326303bd3d6 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexploitdb";
-  version = "0.3.54";
+  version = "0.3.55";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-frvgQgEs+vRGHlUe4qezNXNo4lCXP1gTdpFFdjgFnbk=";
+    hash = "sha256-IhO+xb2wsnCfQDVUtZC894DX0hYBsd5ST0CV+f/bK1c=";
   };
 
   build-system = [ setuptools ];
