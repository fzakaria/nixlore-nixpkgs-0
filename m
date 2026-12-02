From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xiaomi-ble: 1.22.1 -> 1.25.0
Date: Wed, 02 Dec 2026 08:47:25 +0000
Message-ID: <596498.patch.1bfa5400b928@nixpkgs.nixlore.dev>
In-Reply-To: <596498@nixpkgs.nixlore.dev>
References: <596498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596498/commits/1bfa5400b9280ba68c615e55e597feb363ab8786
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/xiaomi-ble/compare/v1.22.1...v1.25.0

Changelog: https://github.com/Bluetooth-Devices/xiaomi-ble/releases/tag/v1.25.0
---
 pkgs/development/python-modules/xiaomi-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xiaomi-ble/default.nix b/pkgs/development/python-modules/xiaomi-ble/default.nix
index bd229283ae02..f880890add0d 100644
--- a/pkgs/development/python-modules/xiaomi-ble/default.nix
+++ b/pkgs/development/python-modules/xiaomi-ble/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xiaomi-ble";
-  version = "1.22.1";
+  version = "1.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "xiaomi-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I7iTreeJp9RxKVWHHTBf21TO2GanFAvDJNj+Va8KKHg=";
+    hash = "sha256-PnyqLv6Gqrztt2lszS4RUleG62Nix8WCL1zPnfwhqIM=";
   };
 
   build-system = [ poetry-core ];
