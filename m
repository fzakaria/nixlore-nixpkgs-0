From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/73] python3Packages.aiorussound: 4.9.1 -> 5.0.1
Date: Wed, 06 May 2026 16:41:47 +0000
Message-ID: <517365.patch.67f65de73be8@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/67f65de73be82e63bb55d5d1bda6521d1fe74a45
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/noahhusby/aiorussound/compare/4.9.1...5.0.1

Changelog: https://github.com/noahhusby/aiorussound/releases/tag/5.0.1
---
 pkgs/development/python-modules/aiorussound/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/aiorussound/default.nix b/pkgs/development/python-modules/aiorussound/default.nix
index 5841e5992817..3a1b6ea6f8b4 100644
--- a/pkgs/development/python-modules/aiorussound/default.nix
+++ b/pkgs/development/python-modules/aiorussound/default.nix
@@ -10,7 +10,7 @@
   # dependencies
   mashumaro,
   orjson,
-  pyserial-asyncio-fast,
+  serialx,
 
   # tests
   pytestCheckHook,
@@ -18,7 +18,7 @@
 
 buildPythonPackage rec {
   pname = "aiorussound";
-  version = "4.9.1";
+  version = "5.0.1";
   pyproject = true;
 
   # requires newer f-strings introduced in 3.12
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "noahhusby";
     repo = "aiorussound";
     tag = version;
-    hash = "sha256-vDGNb2eXvNLWzEs9ZI2vOk4+7RJQ/ISu9PCkIWCBJQw=";
+    hash = "sha256-TFRxeQQwgoI4O0k6A1pO622oEONOxANQDLr7SAkjuA0=";
   };
 
   build-system = [ poetry-core ];
@@ -36,7 +36,7 @@ buildPythonPackage rec {
   dependencies = [
     mashumaro
     orjson
-    pyserial-asyncio-fast
+    serialx
   ];
 
   nativeCheckInputs = [
