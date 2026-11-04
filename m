From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.adbc-driver-manager: 1.12.0 -> 1.13.0
Date: Wed, 04 Nov 2026 01:48:37 +0000
Message-ID: <582952.patch.3d08f4e055c8@nixpkgs.nixlore.dev>
In-Reply-To: <582952@nixpkgs.nixlore.dev>
References: <582952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582952/commits/3d08f4e055c8bad080969708c7ed730b0bed1398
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
