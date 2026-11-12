From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rapt-ble: 2.0.0 -> 2.0.1
Date: Thu, 12 Nov 2026 09:46:56 +0000
Message-ID: <587096.patch.998162638b98@nixpkgs.nixlore.dev>
In-Reply-To: <587096@nixpkgs.nixlore.dev>
References: <587096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587096/commits/998162638b9836c82f293a74e977f0e47bd65a13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rapt-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rapt-ble/default.nix b/pkgs/development/python-modules/rapt-ble/default.nix
index 9dead1c0bae6..63d2b0a7fce3 100644
--- a/pkgs/development/python-modules/rapt-ble/default.nix
+++ b/pkgs/development/python-modules/rapt-ble/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "rapt-ble";
-  version = "2.0.0";
+  version = "2.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sairon";
     repo = "rapt-ble";
     tag = "v${version}";
-    hash = "sha256-T70Zrpspng7Rlkas/ZQos3AsxPN9NctjBQc+GDHD3aE=";
+    hash = "sha256-3+E/ZDoakUGcSyoNw9N2Z5XBQ5hZUseesaq5Iz9EoK4=";
   };
 
   build-system = [ poetry-core ];
