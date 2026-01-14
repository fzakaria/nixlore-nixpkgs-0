From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uiprotect: 8.0.0 -> 8.1.1
Date: Wed, 14 Jan 2026 15:47:44 +0000
Message-ID: <480070.patch.8435c0da7f0c@nixpkgs.nixlore.dev>
In-Reply-To: <480070@nixpkgs.nixlore.dev>
References: <480070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480070/commits/8435c0da7f0cf8e8335d50901b7e0a7d4917d750
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/uilibs/uiprotect/blob/v8.1.1/CHANGELOG.md
---
 pkgs/development/python-modules/uiprotect/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/uiprotect/default.nix b/pkgs/development/python-modules/uiprotect/default.nix
index 31a87ad75008..35cef9e154de 100644
--- a/pkgs/development/python-modules/uiprotect/default.nix
+++ b/pkgs/development/python-modules/uiprotect/default.nix
@@ -29,7 +29,6 @@
   # tests
   aiosqlite,
   asttokens,
-  ffmpeg,
   pytest-asyncio,
   pytest-benchmark,
   pytest-cov-stub,
@@ -40,14 +39,14 @@
 
 buildPythonPackage rec {
   pname = "uiprotect";
-  version = "8.0.0";
+  version = "8.1.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "uilibs";
     repo = "uiprotect";
     tag = "v${version}";
-    hash = "sha256-YYF7YERl9pKpnfD1Q00NlL8zWfEohMBO3UuidedLHn0=";
+    hash = "sha256-9iMHupHSojOMFSqkfXu6wWeYI/Az4mi4wbvcKjozsBE=";
   };
 
   build-system = [ poetry-core ];
@@ -81,7 +80,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     aiosqlite
     asttokens
-    ffmpeg # Required for command ffprobe
     pytest-asyncio
     pytest-benchmark
     pytest-cov-stub
