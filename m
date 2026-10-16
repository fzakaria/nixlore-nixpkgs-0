From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/37] python3Packages.airthings-ble: 1.2.0 -> 1.3.1
Date: Fri, 16 Oct 2026 21:01:49 +0000
Message-ID: <574983.patch.35aa93e3b190@nixpkgs.nixlore.dev>
In-Reply-To: <574983@nixpkgs.nixlore.dev>
References: <574983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574983/commits/35aa93e3b190b27dd6dfb95dd910a2c4ddf902ba
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/vincegio/airthings-ble/compare/1.2.0...1.3.1

Changelog: https://github.com/vincegio/airthings-ble/releases/tag/1.3.1
---
 pkgs/development/python-modules/airthings-ble/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/airthings-ble/default.nix b/pkgs/development/python-modules/airthings-ble/default.nix
index b8a9bfab784c..24a46372ab24 100644
--- a/pkgs/development/python-modules/airthings-ble/default.nix
+++ b/pkgs/development/python-modules/airthings-ble/default.nix
@@ -7,6 +7,7 @@
   cbor2,
   fetchFromGitHub,
   poetry-core,
+  pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
   pythonOlder,
@@ -14,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "airthings-ble";
-  version = "1.2.0";
+  version = "1.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vincegio";
     repo = "airthings-ble";
     tag = version;
-    hash = "sha256-y6vpkq3u5JKImwxevMupUVVAclUcsyrqxoIOYRK0YGQ=";
+    hash = "sha256-W9Cy5iOwQKDeyr40w/U4V61YyW7LprS24rxkHZL0OCY=";
   };
 
   build-system = [ poetry-core ];
@@ -36,6 +37,7 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
+    pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
   ];
