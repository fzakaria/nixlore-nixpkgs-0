From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.rapt-ble: 0.1.2 -> 2.0.0
Date: Sun, 06 Sep 2026 18:26:23 +0000
Message-ID: <560630.patch.00dd090ab80d@nixpkgs.nixlore.dev>
In-Reply-To: <560630@nixpkgs.nixlore.dev>
References: <560630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560630/commits/00dd090ab80dd08d8b931ae9aeb24488274c9ed9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rapt-ble/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rapt-ble/default.nix b/pkgs/development/python-modules/rapt-ble/default.nix
index 6a8025665c53..9dead1c0bae6 100644
--- a/pkgs/development/python-modules/rapt-ble/default.nix
+++ b/pkgs/development/python-modules/rapt-ble/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "rapt-ble";
-  version = "0.1.2";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sairon";
     repo = "rapt-ble";
     tag = "v${version}";
-    hash = "sha256-ozZwVgTV/xYl1nXLiybcPs6DQKocNdbxTEYDfYyQuvY=";
+    hash = "sha256-T70Zrpspng7Rlkas/ZQos3AsxPN9NctjBQc+GDHD3aE=";
   };
 
   build-system = [ poetry-core ];
