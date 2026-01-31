From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wyoming-piper: 2.1.2 -> 2.2.1
Date: Sat, 31 Jan 2026 13:37:21 +0000
Message-ID: <485625.patch.1c64688d1850@nixpkgs.nixlore.dev>
In-Reply-To: <485625@nixpkgs.nixlore.dev>
References: <485625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485625/commits/1c64688d1850a1fb73fa782a425031f72246c536
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/rhasspy/wyoming-piper/blob/refs/tags/v2.2.1/CHANGELOG.md
---
 pkgs/by-name/wy/wyoming-piper/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/wy/wyoming-piper/package.nix b/pkgs/by-name/wy/wyoming-piper/package.nix
index e45e4398911b..84299b89d82f 100644
--- a/pkgs/by-name/wy/wyoming-piper/package.nix
+++ b/pkgs/by-name/wy/wyoming-piper/package.nix
@@ -7,14 +7,14 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "wyoming-piper";
-  version = "2.1.2";
+  version = "2.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "rhasspy";
     repo = "wyoming-piper";
     tag = "v${version}";
-    hash = "sha256-j6QvGChAkASKdD+4XqIwC6UWdhi5oMDfYmSk6kvRrNE=";
+    hash = "sha256-f8bUNgPrO5n/5sxY8JGZKmwk4oWYqOTM3FMFw1RYfJk=";
   };
 
   build-system = with python3Packages; [
@@ -22,7 +22,6 @@ python3Packages.buildPythonApplication rec {
   ];
 
   pythonRelaxDeps = [
-    "regex"
     "sentence-stream"
     "wyoming"
   ];
