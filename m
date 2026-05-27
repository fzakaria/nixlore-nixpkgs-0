From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.led-ble: 1.1.8 -> 1.1.11
Date: Wed, 27 May 2026 10:50:22 +0000
Message-ID: <524804.patch.d2ec97442b97@nixpkgs.nixlore.dev>
In-Reply-To: <524804@nixpkgs.nixlore.dev>
References: <524804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524804/commits/d2ec97442b975d064a7c1b3fabd512c0f1fc7e8b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/led-ble/compare/v1.1.8...v1.1.11

Changelog: https://github.com/Bluetooth-Devices/led-ble/blob/v1.1.11/CHANGELOG.md
---
 pkgs/development/python-modules/led-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/led-ble/default.nix b/pkgs/development/python-modules/led-ble/default.nix
index 056113a0fd87..348a2d86d817 100644
--- a/pkgs/development/python-modules/led-ble/default.nix
+++ b/pkgs/development/python-modules/led-ble/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "led-ble";
-  version = "1.1.8";
+  version = "1.1.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "led-ble";
     tag = "v${version}";
-    hash = "sha256-98nAtv2p6WNxg6wwlGviVRzaKGCWGZNqPG4k3jwQpjw=";
+    hash = "sha256-YPOjbmHR6WpmAEpYFl/ajzojgiIYEk+6H5LFjl1yo1c=";
   };
 
   build-system = [ poetry-core ];
