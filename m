From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.py-melissa-climate: 2.1.2 -> 2.1.4
Date: Fri, 19 Sep 2025 23:49:55 +0000
Message-ID: <444469.patch.32b363cf8771@nixpkgs.nixlore.dev>
In-Reply-To: <444469@nixpkgs.nixlore.dev>
References: <444469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444469/commits/32b363cf877144915d35a02b973a2b1271afafb9
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/kennedyshead/py-melissa-climate/compare/2.1.2...2.1.4
---
 .../python-modules/py-melissa-climate/default.nix           | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/py-melissa-climate/default.nix b/pkgs/development/python-modules/py-melissa-climate/default.nix
index 019b84bbf9fc..dc66538400e2 100644
--- a/pkgs/development/python-modules/py-melissa-climate/default.nix
+++ b/pkgs/development/python-modules/py-melissa-climate/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "py-melissa-climate";
-  version = "2.1.2";
+  version = "2.1.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kennedyshead";
     repo = "py-melissa-climate";
-    tag = "V${version}";
-    hash = "sha256-Z1A0G3g8dyoG+zUxUTqI/OxczvUVy2kSI04YP0WeXso=";
+    tag = version;
+    hash = "sha256-zYr+nKdO+lCLLYGSvY16MUs8TxbWcyaoQk9cwNQ704Y=";
   };
 
   postPatch = ''
