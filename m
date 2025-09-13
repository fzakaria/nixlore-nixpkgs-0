From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.deid: 0.4.0 -> 0.4.6
Date: Sat, 13 Sep 2025 01:23:01 +0000
Message-ID: <442518.patch.0a1d51ca12ce@nixpkgs.nixlore.dev>
In-Reply-To: <442518@nixpkgs.nixlore.dev>
References: <442518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442518/commits/0a1d51ca12ceb90c2f35aa8f7021a39751ea6852
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/deid/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/deid/default.nix b/pkgs/development/python-modules/deid/default.nix
index d8a0abf7ac58..d51a351a0ff9 100644
--- a/pkgs/development/python-modules/deid/default.nix
+++ b/pkgs/development/python-modules/deid/default.nix
@@ -37,7 +37,7 @@ let
 in
 buildPythonPackage rec {
   pname = "deid";
-  version = "0.4.0";
+  version = "0.4.6";
   pyproject = true;
 
   # Pypi version has no tests
@@ -45,8 +45,8 @@ buildPythonPackage rec {
     owner = "pydicom";
     repo = "deid";
     # the github repo does not contain Pypi version tags:
-    rev = "14d1e4eb70f2c9fda43fca411794be9d8a5a8516";
-    hash = "sha256-YsLWHIO6whcBQriMYb0tDD9s/RrxlfeKGORF1UCOilI=";
+    rev = "f2e125e5a13ae1c3ccfeb55d9431d3a627a4d0db";
+    hash = "sha256-Vk6MD3MNf1JejqACxjjHkFniK7YDgmdH7k1iQi+enEY=";
   };
 
   build-system = [ setuptools ];
