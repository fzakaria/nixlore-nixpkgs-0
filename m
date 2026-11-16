From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.pyvex: 10.0.5 -> 10.0.7
Date: Mon, 16 Nov 2026 22:48:05 +0000
Message-ID: <589217.patch.ac5124b009bd@nixpkgs.nixlore.dev>
In-Reply-To: <589217@nixpkgs.nixlore.dev>
References: <589217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589217/commits/ac5124b009bd85cdb76b2382d2da0d1cfccfd2d9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/pyvex/compare/v10.0.5...v10.0.7
---
 pkgs/development/python-modules/pyvex/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvex/default.nix b/pkgs/development/python-modules/pyvex/default.nix
index 1d890e9ecafb..bcb92bdf1c57 100644
--- a/pkgs/development/python-modules/pyvex/default.nix
+++ b/pkgs/development/python-modules/pyvex/default.nix
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
   pname = "pyvex";
   # Keep angr-management, angr, archinfo, cle, and pyvex in sync.
   # nixpkgs-update: no auto update
-  version = "10.0.5";
+  version = "10.0.7";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -26,7 +26,7 @@ buildPythonPackage (finalAttrs: {
     owner = "angr";
     repo = "pyvex";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3tYpSYdPZQ1aKAVonG9sMHZSjAguGIXQwNFSgL9J6bY=";
+    hash = "sha256-uBorm371eTLDbjN+wS8+C4SNiy09q5dYLuJLUqW5+rw=";
     fetchSubmodules = true;
   };
 
