From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python3Packages.zigpy-ziggurat: 1.0.1 -> 1.1.1
Date: Wed, 05 Aug 2026 17:38:08 +0000
Message-ID: <549606.patch.31bb27963409@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/31bb279634092cbf3fc656b368d2c99b1a165a19
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zigpy/zigpy-ziggurat/releases/tag/v1.1.1
---
 pkgs/development/python-modules/zigpy-ziggurat/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy-ziggurat/default.nix b/pkgs/development/python-modules/zigpy-ziggurat/default.nix
index 802656960311..e9ba18410df2 100644
--- a/pkgs/development/python-modules/zigpy-ziggurat/default.nix
+++ b/pkgs/development/python-modules/zigpy-ziggurat/default.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   setuptools,
   aiohttp,
+  aiospinel,
   mashumaro,
   pyprojectVersionPatchHook,
   pytest-asyncio,
@@ -13,7 +14,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zigpy-ziggurat";
-  version = "1.0.1";
+  version = "1.1.1";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "zigpy";
     repo = "zigpy-ziggurat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/yOj4ktxEmfFCiZwJVrYqY0PXnZUi8/LwuaUgxTfBCs=";
+    hash = "sha256-Xde97LKGs7Z/qWhjZSNfFowSsExrQiHkp73DqDCGvLQ=";
   };
 
   postPatch = ''
@@ -40,6 +41,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     aiohttp
+    aiospinel
     mashumaro
     zigpy
   ];
