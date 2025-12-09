From: "Dmitry Shachnev" <mitya57@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.aiosql: 13.4 -> 14.1
Date: Tue, 09 Dec 2025 11:31:39 +0000
Message-ID: <469261.patch.c14f32e46d25@nixpkgs.nixlore.dev>
In-Reply-To: <469261@nixpkgs.nixlore.dev>
References: <469261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469261/commits/c14f32e46d259b4dabfa5b231c0c89619dca50f5
X-GitHub-Login: mitya57
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also drop check for Python version: we don’t have anything older than
Python 3.10 anyway (thanks dotlambda for the suggestion).
---
 pkgs/development/python-modules/aiosql/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiosql/default.nix b/pkgs/development/python-modules/aiosql/default.nix
index 1c233d8f9f2c..751a89329bd4 100644
--- a/pkgs/development/python-modules/aiosql/default.nix
+++ b/pkgs/development/python-modules/aiosql/default.nix
@@ -14,11 +14,9 @@
 
 buildPythonPackage rec {
   pname = "aiosql";
-  version = "13.4";
+  version = "14.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   outputs = [
     "doc"
     "out"
@@ -28,7 +26,7 @@ buildPythonPackage rec {
     owner = "nackjicholson";
     repo = "aiosql";
     tag = version;
-    hash = "sha256-a3pRzcDMXdaDs0ub6k5bPRwnk+RCbxZ7ceIt8/fMSPg=";
+    hash = "sha256-BNsjVVyYRfp3sNdzQwHy9nQveP2AHfXGK10DLybat9I=";
   };
 
   sphinxRoot = "docs/source";
