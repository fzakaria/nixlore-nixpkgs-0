From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python313Packages.mill-local: 0.4.0 -> 0.5.0
Date: Fri, 05 Dec 2025 14:44:46 +0000
Message-ID: <468132.patch.677109597e06@nixpkgs.nixlore.dev>
In-Reply-To: <468132@nixpkgs.nixlore.dev>
References: <468132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468132/commits/677109597e065c54c108570b46749e3a2b31a521
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Danielhiversen/pyMillLocal/compare/0.4.0...0.5.0

Changelog: https://github.com/Danielhiversen/pyMillLocal/releases/tag/0.5.0
---
 pkgs/development/python-modules/mill-local/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mill-local/default.nix b/pkgs/development/python-modules/mill-local/default.nix
index e10f27161c3a..ea35d5ced97b 100644
--- a/pkgs/development/python-modules/mill-local/default.nix
+++ b/pkgs/development/python-modules/mill-local/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "mill-local";
-  version = "0.4.0";
+  version = "0.5.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "Danielhiversen";
     repo = "pyMillLocal";
     tag = version;
-    hash = "sha256-WPL9vPK625gs3IO2XMFRCD+J6dQSxmEqg6FsX+2RLNk=";
+    hash = "sha256-t6nZ6KXX5GFIcdNIXyFxYtSjOuuUJmCekaBITNgcIkU=";
   };
 
   propagatedBuildInputs = [
