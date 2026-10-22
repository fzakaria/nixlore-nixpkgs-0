From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.xiaomi-ble: 1.17.0 -> 1.21.1
Date: Thu, 22 Oct 2026 11:20:55 +0000
Message-ID: <577289.patch.7a9b342f7e9e@nixpkgs.nixlore.dev>
In-Reply-To: <577289@nixpkgs.nixlore.dev>
References: <577289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577289/commits/7a9b342f7e9e9d5d6be22183c213519f66bbc65d
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/xiaomi-ble/compare/v1.17.0...v1.21.1

Changelog: https://github.com/Bluetooth-Devices/xiaomi-ble/releases/tag/v1.21.1
---
 pkgs/development/python-modules/xiaomi-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xiaomi-ble/default.nix b/pkgs/development/python-modules/xiaomi-ble/default.nix
index 7482d73379df..401c3c26c361 100644
--- a/pkgs/development/python-modules/xiaomi-ble/default.nix
+++ b/pkgs/development/python-modules/xiaomi-ble/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xiaomi-ble";
-  version = "1.17.0";
+  version = "1.21.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "xiaomi-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wzl2E3LOPALnj40luIE16Kxj+2qHx3iNzmaGL4umxvE=";
+    hash = "sha256-Yem3gH61HMZEpx78iNCKfd//XXsB9uQlgXJ5w/YD/yQ=";
   };
 
   build-system = [ poetry-core ];
