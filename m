From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python3Packages.zha: 2.3.1 -> 2.4.2
Date: Fri, 06 Nov 2026 01:23:40 +0000
Message-ID: <583840.patch.1fc9001116d9@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/1fc9001116d90b80d3cf60e2b9a582fd144f7003
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zigpy/zha/compare/2.3.1...2.4.2

Changelog: https://github.com/zigpy/zha/releases/tag/2.4.2
---
 pkgs/development/python-modules/zha/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/zha/default.nix b/pkgs/development/python-modules/zha/default.nix
index f1ca7f7dc65e..b82cacf03096 100644
--- a/pkgs/development/python-modules/zha/default.nix
+++ b/pkgs/development/python-modules/zha/default.nix
@@ -8,7 +8,7 @@
   frozendict,
   looptime,
   pyprojectVersionPatchHook,
-  pytest-asyncio_0,
+  pytest-asyncio,
   pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
@@ -26,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "zha";
-  version = "2.3.1";
+  version = "2.4.2";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -35,7 +35,7 @@ buildPythonPackage (finalAttrs: {
     owner = "zigpy";
     repo = "zha";
     tag = finalAttrs.version;
-    hash = "sha256-OwYO22/DEVn6746+KKyUjxCM7C/MdSvPGMfu8/p2y10=";
+    hash = "sha256-0d3bh1gHCQ4YC4NSi4gKXRzsyTazwY8AC9f/sbbwPrA=";
   };
 
   postPatch = ''
@@ -69,7 +69,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     freezegun
     looptime
-    pytest-asyncio_0
+    pytest-asyncio
     pytest-timeout
     pytest-xdist
     pytestCheckHook
