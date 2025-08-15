From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.tilt-ble: 0.2.4 -> 0.3.1
Date: Fri, 15 Aug 2025 19:21:23 +0000
Message-ID: <434046.patch.05d8040c468e@nixpkgs.nixlore.dev>
In-Reply-To: <434046@nixpkgs.nixlore.dev>
References: <434046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434046/commits/05d8040c468e7992a3182744adb2c674cdc8e3f9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/tilt-ble/compare/refs/tags/v0.2.4...refs/tags/v0.3.1

Changelog: https://github.com/Bluetooth-Devices/tilt-ble/releases/tag/v0.3.1
---
 pkgs/development/python-modules/tilt-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tilt-ble/default.nix b/pkgs/development/python-modules/tilt-ble/default.nix
index f870643f01b6..11800b5d649b 100644
--- a/pkgs/development/python-modules/tilt-ble/default.nix
+++ b/pkgs/development/python-modules/tilt-ble/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "tilt-ble";
-  version = "0.2.4";
+  version = "0.3.1";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "Bluetooth-Devices";
     repo = "tilt-ble";
     tag = "v${version}";
-    hash = "sha256-ok9XWx47hcke535480NORfS1pSagaOJvMR48lYTa/Tg=";
+    hash = "sha256-sT8tMsA9w3HwM/wPsqKTgHWvhf83zxQ5P/bQHlqolH4=";
   };
 
   build-system = [ poetry-core ];
