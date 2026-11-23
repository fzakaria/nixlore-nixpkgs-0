From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexploitdb: 0.3.53 -> 0.3.54
Date: Mon, 23 Nov 2026 10:43:23 +0000
Message-ID: <592070.patch.8ae452c666d9@nixpkgs.nixlore.dev>
In-Reply-To: <592070@nixpkgs.nixlore.dev>
References: <592070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592070/commits/8ae452c666d93e22b575a3c7c6d69fc7d7add7ea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Hackman238/pyExploitDb/blob/master/ChangeLog.md
---
 pkgs/development/python-modules/pyexploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index 0dba52a9074d..6bd3a7ab4022 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexploitdb";
-  version = "0.3.53";
+  version = "0.3.54";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-+rCpxrecOWf37h6i6xGMDdR/keUhOdUZ9J58Qs6xgLY=";
+    hash = "sha256-frvgQgEs+vRGHlUe4qezNXNo4lCXP1gTdpFFdjgFnbk=";
   };
 
   build-system = [ setuptools ];
