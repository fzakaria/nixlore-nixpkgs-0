From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.xiaomi-ble: 1.21.1 -> 1.21.2
Date: Tue, 03 Nov 2026 23:37:28 +0000
Message-ID: <582888.patch.0a99b3e61343@nixpkgs.nixlore.dev>
In-Reply-To: <582888@nixpkgs.nixlore.dev>
References: <582888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582888/commits/0a99b3e613434d7ee5c8532f7e0c4cbbb8b483b4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xiaomi-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xiaomi-ble/default.nix b/pkgs/development/python-modules/xiaomi-ble/default.nix
index 401c3c26c361..fd7b08d755d3 100644
--- a/pkgs/development/python-modules/xiaomi-ble/default.nix
+++ b/pkgs/development/python-modules/xiaomi-ble/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xiaomi-ble";
-  version = "1.21.1";
+  version = "1.21.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Bluetooth-Devices";
     repo = "xiaomi-ble";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Yem3gH61HMZEpx78iNCKfd//XXsB9uQlgXJ5w/YD/yQ=";
+    hash = "sha256-ED/jAUdBr/bfH/BabG/W2joq10dVHT6lYCYHE0+SQkg=";
   };
 
   build-system = [ poetry-core ];
