From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 088/100] python3Packages.darabonba-core: 1.0.7 -> 1.0.8
Date: Thu, 23 Jul 2026 18:11:02 +0000
Message-ID: <544946.patch.6e9013050406@nixpkgs.nixlore.dev>
In-Reply-To: <544946@nixpkgs.nixlore.dev>
References: <544946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544946/commits/6e9013050406cb5753e03d156bcde0adc09603fc
X-GitHub-Login: panchoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/aliyun/tea-python/blob/master/ChangeLog.md
---
 pkgs/development/python-modules/darabonba-core/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/darabonba-core/default.nix b/pkgs/development/python-modules/darabonba-core/default.nix
index 00b697641aca..418aa9f4360f 100644
--- a/pkgs/development/python-modules/darabonba-core/default.nix
+++ b/pkgs/development/python-modules/darabonba-core/default.nix
@@ -6,11 +6,12 @@
   fetchPypi,
   requests,
   setuptools,
+  websocket-client,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "darabonba-core";
-  version = "1.0.7";
+  version = "1.0.8";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -18,7 +19,7 @@ buildPythonPackage (finalAttrs: {
   src = fetchPypi {
     pname = "darabonba_core";
     inherit (finalAttrs) version;
-    hash = "sha256-wt4u4mBoK0wIyexneT3maivfMWNjuRZfFSuayqFrTcM=";
+    hash = "sha256-8WYZYLNo40LT02Q0voLSZLcKAcSehDkh2KTazSFzdq4=";
   };
 
   build-system = [ setuptools ];
@@ -27,6 +28,7 @@ buildPythonPackage (finalAttrs: {
     aiohttp
     alibabacloud-tea
     requests
+    websocket-client
   ];
 
   pythonImportsCheck = [ "Tea" ];
