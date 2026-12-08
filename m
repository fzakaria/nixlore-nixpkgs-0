From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexploitdb: 0.3.55 -> 0.3.56
Date: Tue, 08 Dec 2026 08:13:28 +0000
Message-ID: <599110.patch.4ef5d129b428@nixpkgs.nixlore.dev>
In-Reply-To: <599110@nixpkgs.nixlore.dev>
References: <599110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599110/commits/4ef5d129b428a34c554da2cd8916b4b542e4e0bb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Hackman238/pyExploitDb/blob/master/ChangeLog.md
---
 pkgs/development/python-modules/pyexploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index c326303bd3d6..1659bebe1944 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexploitdb";
-  version = "0.3.55";
+  version = "0.3.56";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-IhO+xb2wsnCfQDVUtZC894DX0hYBsd5ST0CV+f/bK1c=";
+    hash = "sha256-+5H6HGhld6IHt1+s/Vb0OJNQIliZpay5JTey/oRHSVs=";
   };
 
   build-system = [ setuptools ];
