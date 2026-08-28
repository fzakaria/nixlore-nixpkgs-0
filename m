From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyqwest: 0.9.0 -> 0.10.0
Date: Fri, 28 Aug 2026 19:52:14 +0000
Message-ID: <557489.patch.a8990c14a6cd@nixpkgs.nixlore.dev>
In-Reply-To: <557489@nixpkgs.nixlore.dev>
References: <557489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557489/commits/a8990c14a6cd5887bbfb958d747358dcdd0a22a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyqwest/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyqwest/default.nix b/pkgs/development/python-modules/pyqwest/default.nix
index c44d0a863ccd..ed5d6294e751 100644
--- a/pkgs/development/python-modules/pyqwest/default.nix
+++ b/pkgs/development/python-modules/pyqwest/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyqwest";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "curioswitch";
     repo = "pyqwest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-K/zkPD7x3qKRPo7YJDWFrTLczaXvayKc8Zf/SQr2xL0=";
+    hash = "sha256-1TngkJkiYYgPiit+jAzFVbBcHzoRCQyODHkVWLnW5dc=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
