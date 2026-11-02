From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytensor: 3.3.6 -> 3.3.7
Date: Mon, 02 Nov 2026 11:55:14 +0000
Message-ID: <582201.patch.af0c58785c60@nixpkgs.nixlore.dev>
In-Reply-To: <582201@nixpkgs.nixlore.dev>
References: <582201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582201/commits/af0c58785c60b49da1fc644e3c58872344314090
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pytensor/compare/rel-3.3.6...rel-3.3.7

Changelog: https://github.com/pymc-devs/pytensor/releases/tag/rel-3.3.7
---
 pkgs/development/python-modules/pytensor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 42ff14ca849f..986511e26405 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -34,7 +34,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytensor";
-  version = "3.3.6";
+  version = "3.3.7";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -45,7 +45,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${finalAttrs.src.tag})"/' $out/pytensor/_version.py
     '';
-    hash = "sha256-PqyEjcY8uuD+L/QgjJ5x/6umwBcZ7i+Zl7PCaBOcx3I=";
+    hash = "sha256-GM7F2YnRC06m6WPQ4hOrg1EMMfjvhxRxfFFx47dj8ls=";
   };
 
   build-system = [
