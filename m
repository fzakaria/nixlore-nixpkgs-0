From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.qingping-ble: 1.1.5 -> 1.1.6
Date: Sat, 12 Sep 2026 07:49:24 +0000
Message-ID: <562509.patch.5c0338a458e1@nixpkgs.nixlore.dev>
In-Reply-To: <562509@nixpkgs.nixlore.dev>
References: <562509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562509/commits/5c0338a458e1f99479e9b935768264a9de3f3908
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bluetooth-devices/qingping-ble/compare/v1.1.5...v1.1.6

Changelog: https://github.com/Bluetooth-Devices/qingping-ble/blob/v1.1.6/CHANGELOG.md
---
 pkgs/development/python-modules/qingping-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qingping-ble/default.nix b/pkgs/development/python-modules/qingping-ble/default.nix
index 771ac965e82e..68b43b07285e 100644
--- a/pkgs/development/python-modules/qingping-ble/default.nix
+++ b/pkgs/development/python-modules/qingping-ble/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "qingping-ble";
-  version = "1.1.5";
+  version = "1.1.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bluetooth-devices";
     repo = "qingping-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mUlOSagQADaHDiJkyFdEz3voh8a/zGb1RwqCI3PywYU=";
+    hash = "sha256-vVofgr05rHwr3FjaNwAZbmDf9NIDR9M1bBmkyJlx66c=";
   };
 
   build-system = [ poetry-core ];
