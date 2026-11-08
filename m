From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytensor: 3.3.7 -> 3.3.8
Date: Sun, 08 Nov 2026 11:48:50 +0000
Message-ID: <584911.patch.999e8c2436d6@nixpkgs.nixlore.dev>
In-Reply-To: <584911@nixpkgs.nixlore.dev>
References: <584911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584911/commits/999e8c2436d659b6566b44884995a36add1bb4c0
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pymc-devs/pytensor/compare/rel-3.3.7...rel-3.3.8

Changelog: https://github.com/pymc-devs/pytensor/releases/tag/rel-3.3.8
---
 pkgs/development/python-modules/pytensor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytensor/default.nix b/pkgs/development/python-modules/pytensor/default.nix
index 29f1d194c8e4..0195a01abd7d 100644
--- a/pkgs/development/python-modules/pytensor/default.nix
+++ b/pkgs/development/python-modules/pytensor/default.nix
@@ -34,7 +34,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytensor";
-  version = "3.3.7";
+  version = "3.3.8";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -44,7 +44,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       sed -i 's/git_refnames = "[^"]*"/git_refnames = " (tag: ${finalAttrs.src.tag})"/' $out/pytensor/_version.py
     '';
-    hash = "sha256-GM7F2YnRC06m6WPQ4hOrg1EMMfjvhxRxfFFx47dj8ls=";
+    hash = "sha256-gAFBjNcKQkKnAwqnNWILgKU7PvXmb6tOQQ/eKN7OuSE=";
   };
 
   build-system = [
