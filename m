From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.modbus-connection: 3.8.1 -> 3.9.0
Date: Mon, 27 Jul 2026 19:45:56 +0000
Message-ID: <546406.patch.5f633eec056e@nixpkgs.nixlore.dev>
In-Reply-To: <546406@nixpkgs.nixlore.dev>
References: <546406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546406/commits/5f633eec056e9100e2b0e04c3e488dc611699515
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/home-assistant-libs/modbus-connection/releases/tag/3.9.0
---
 .../python-modules/modbus-connection/default.nix           | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/modbus-connection/default.nix b/pkgs/development/python-modules/modbus-connection/default.nix
index 112ff7ad48b8..7ba1641e9cd2 100644
--- a/pkgs/development/python-modules/modbus-connection/default.nix
+++ b/pkgs/development/python-modules/modbus-connection/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "modbus-connection";
-  version = "3.8.1";
+  version = "3.9.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -20,7 +20,7 @@ buildPythonPackage (finalAttrs: {
     owner = "home-assistant-libs";
     repo = "modbus-connection";
     tag = finalAttrs.version;
-    hash = "sha256-2XuOrouOnK6MyhX8Pf7RSma49/V8/5ZlHRqYZl0JY90=";
+    hash = "sha256-WmPjIAxC9e6tYxPJSQpvdhUNj2tbYim5e1RP5MIiL9M=";
   };
 
   nativeBuildInputs = [
@@ -39,8 +39,7 @@ buildPythonPackage (finalAttrs: {
     tmodbus = [
       tmodbus
     ]
-    ++ tmodbus.optional-dependencies.async-serial
-    ++ tmodbus.optional-dependencies.smart;
+    ++ tmodbus.optional-dependencies.async-serial;
   };
 
   nativeCheckInputs = [
