From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.python-octaviaclient: 3.12.0 -> 3.13.0
Date: Sat, 28 Feb 2026 14:05:31 +0000
Message-ID: <495211.patch.32a6c2da25ed@nixpkgs.nixlore.dev>
In-Reply-To: <495211@nixpkgs.nixlore.dev>
References: <495211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495211/commits/32a6c2da25ed97f0a2a501c1a983b6998ef3559d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-octaviaclient/default.nix       | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/python-octaviaclient/default.nix b/pkgs/development/python-modules/python-octaviaclient/default.nix
index 7808dd5c2c11..dd7574d829f8 100644
--- a/pkgs/development/python-modules/python-octaviaclient/default.nix
+++ b/pkgs/development/python-modules/python-octaviaclient/default.nix
@@ -4,14 +4,11 @@
   cliff,
   fetchPypi,
   keystoneauth1,
-  makePythonPath,
   openstackdocstheme,
-  installer,
   osc-lib,
   oslo-serialization,
   oslo-utils,
   pbr,
-  python-neutronclient,
   requests,
   setuptools,
   sphinx,
@@ -21,13 +18,13 @@
 
 buildPythonPackage rec {
   pname = "python-octaviaclient";
-  version = "3.12.0";
+  version = "3.13.0";
   pyproject = true;
 
   src = fetchPypi {
     pname = "python_octaviaclient";
     inherit version;
-    hash = "sha256-5brfxkpJQousEcXl0YerzYDjrfl0XyWV0RXPTz146Y4=";
+    hash = "sha256-Iq1TdXMUDqrE33V+yh8H7yYPIW01NVEa6cPqFPq4Yv4=";
   };
 
   # NOTE(vinetos): This explicit dependency is removed to avoid infinite recursion
@@ -47,7 +44,6 @@ buildPythonPackage rec {
   dependencies = [
     cliff
     keystoneauth1
-    python-neutronclient
     osc-lib
     oslo-serialization
     oslo-utils
