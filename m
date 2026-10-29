From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bthome-ble: 3.24.0 -> 3.25.0
Date: Thu, 29 Oct 2026 23:55:35 +0000
Message-ID: <580729.patch.a5f76c278496@nixpkgs.nixlore.dev>
In-Reply-To: <580729@nixpkgs.nixlore.dev>
References: <580729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580729/commits/a5f76c278496aa59396ec2a63122d296d9c67a8c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Bluetooth-Devices/bthome-ble/compare/v3.24.0...v3.25.0

Changelog: https://github.com/bluetooth-devices/bthome-ble/blob/v3.25.0/CHANGELOG.md
---
 pkgs/development/python-modules/bthome-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bthome-ble/default.nix b/pkgs/development/python-modules/bthome-ble/default.nix
index e3daea61cf64..90e6154808f5 100644
--- a/pkgs/development/python-modules/bthome-ble/default.nix
+++ b/pkgs/development/python-modules/bthome-ble/default.nix
@@ -14,14 +14,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bthome-ble";
-  version = "3.24.0";
+  version = "3.25.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "bthome-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2ywurY3qxDxbTzHpkitIoak4wpevU1Tr910oVyTtCAw=";
+    hash = "sha256-sCvx3C3MQIjLJubPgrQjM+R/eTXwzwJUV2vFKXGStnw=";
   };
 
   build-system = [ poetry-core ];
