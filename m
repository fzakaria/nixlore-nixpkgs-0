From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.volvooncall: pin to pytest-asyncio 0.x
Date: Tue, 05 Aug 2025 02:52:51 +0000
Message-ID: <431074.patch.90d1c27ea533@nixpkgs.nixlore.dev>
In-Reply-To: <431074@nixpkgs.nixlore.dev>
References: <431074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431074/commits/90d1c27ea5330b4c618b1fc05c5df9d11d6ec09b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/volvooncall/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/volvooncall/default.nix b/pkgs/development/python-modules/volvooncall/default.nix
index bb630bbe02ed..deaa8c466f37 100644
--- a/pkgs/development/python-modules/volvooncall/default.nix
+++ b/pkgs/development/python-modules/volvooncall/default.nix
@@ -9,7 +9,7 @@
   fetchpatch,
   geopy,
   mock,
-  pytest-asyncio,
+  pytest-asyncio_0,
   pytestCheckHook,
   pythonOlder,
 }:
@@ -53,7 +53,7 @@ buildPythonPackage rec {
 
   checkInputs = [
     mock
-    pytest-asyncio
+    pytest-asyncio_0
     pytestCheckHook
   ]
   ++ optional-dependencies.mqtt;
