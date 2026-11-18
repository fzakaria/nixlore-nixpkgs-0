From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.thermopro-ble: 1.1.4 -> 1.3.0
Date: Wed, 18 Nov 2026 09:22:15 +0000
Message-ID: <589836.patch.41f0748000cf@nixpkgs.nixlore.dev>
In-Reply-To: <589836@nixpkgs.nixlore.dev>
References: <589836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589836/commits/41f0748000cfc7c757bc9ac1c75fb579833b5ffc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bluetooth-devices/thermopro-ble/compare/v1.1.4...v1.3.0

Changelog: https://github.com/Bluetooth-Devices/thermopro-ble/releases/tag/v1.3.0
---
 pkgs/development/python-modules/thermopro-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/thermopro-ble/default.nix b/pkgs/development/python-modules/thermopro-ble/default.nix
index 08430d51d81f..c771a2f30830 100644
--- a/pkgs/development/python-modules/thermopro-ble/default.nix
+++ b/pkgs/development/python-modules/thermopro-ble/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "thermopro-ble";
-  version = "1.1.4";
+  version = "1.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bluetooth-devices";
     repo = "thermopro-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-goTJwTMaWBm5gc0/LOkjpKeRTkLStHkKJYsbE5Wj/X4=";
+    hash = "sha256-0CqH6gVEU+Se5huRMkJ3S11qIYSovqEeAD2axlGK1sA=";
   };
 
   build-system = [ poetry-core ];
