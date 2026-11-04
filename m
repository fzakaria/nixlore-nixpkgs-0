From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adbc-driver-manager: 1.12.0 -> 1.13.0
Date: Wed, 04 Nov 2026 01:52:27 +0000
Message-ID: <582954.patch.65ba9fa4c49a@nixpkgs.nixlore.dev>
In-Reply-To: <582954@nixpkgs.nixlore.dev>
References: <582954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582954/commits/65ba9fa4c49a9f9b2b2e4e844c33186b6722b10c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adbc-driver-manager/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adbc-driver-manager/default.nix b/pkgs/development/python-modules/adbc-driver-manager/default.nix
index ed21dc6d28c1..2badd9b1fada 100644
--- a/pkgs/development/python-modules/adbc-driver-manager/default.nix
+++ b/pkgs/development/python-modules/adbc-driver-manager/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "adbc-driver-manager";
-  version = "1.12.0";
+  version = "1.13.0";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchPypi {
     pname = "adbc_driver_manager";
     inherit (finalAttrs) version;
-    hash = "sha256-RZkfDC3jadMwxqIRyi7bzOY4nF3IHN5wRhvetvj3smg=";
+    hash = "sha256-ctYW5D0DtzXkAAtlMwdTGi0YIPH34M6Ullbwq5Ob1T4=";
   };
 
   build-system = [
