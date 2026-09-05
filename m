From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.trailbase: 0.7.2 -> 0.7.3
Date: Sat, 05 Sep 2026 23:17:06 +0000
Message-ID: <560351.patch.d251ac578297@nixpkgs.nixlore.dev>
In-Reply-To: <560351@nixpkgs.nixlore.dev>
References: <560351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560351/commits/d251ac5782973d84e2214ccca3e4832bb9e72cd2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/trailbase/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/trailbase/default.nix b/pkgs/development/python-modules/trailbase/default.nix
index b0c1ef17a86e..939ed45c47d3 100644
--- a/pkgs/development/python-modules/trailbase/default.nix
+++ b/pkgs/development/python-modules/trailbase/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trailbase";
-  version = "0.7.2";
+  version = "0.7.3";
   pyproject = true;
 
   disabled = pythonOlder "3.13";
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-iWdxMgjEPd5RkCRY3JnzuaJ1nW6LOESciTB6j2lzPzM=";
+    hash = "sha256-TNaNN/n2GAZYdzz7e66k7CqGrMJF2c9R1bCmf+gKuTc=";
   };
 
   # Tests are not on PyPI.
@@ -71,6 +71,8 @@ buildPythonPackage (finalAttrs: {
 
   passthru.updateScript = nix-update-script { };
 
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "TrailBase client for Python";
     homepage = "https://pypi.org/project/trailbase/";
