From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.adbc-driver-manager: 1.11.0 -> 1.12.0
Date: Sun, 02 Aug 2026 19:24:31 +0000
Message-ID: <548523.patch.c8ef4f2611a4@nixpkgs.nixlore.dev>
In-Reply-To: <548523@nixpkgs.nixlore.dev>
References: <548523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548523/commits/c8ef4f2611a4e68335d34995b7b6bd9db3e4b134
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/adbc-driver-manager/default.nix            | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/adbc-driver-manager/default.nix b/pkgs/development/python-modules/adbc-driver-manager/default.nix
index ede872592456..ed21dc6d28c1 100644
--- a/pkgs/development/python-modules/adbc-driver-manager/default.nix
+++ b/pkgs/development/python-modules/adbc-driver-manager/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "adbc-driver-manager";
-  version = "1.11.0";
+  version = "1.12.0";
   pyproject = true;
   __structuredAttrs = true;
 
   src = fetchPypi {
     pname = "adbc_driver_manager";
     inherit (finalAttrs) version;
-    hash = "sha256-xkqqvrWBAQmrPSlhAI8bAU6fLYez30QWwqCApAI3r1A=";
+    hash = "sha256-RZkfDC3jadMwxqIRyi7bzOY4nF3IHN5wRhvetvj3smg=";
   };
 
   build-system = [
