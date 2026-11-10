From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gmqtt: 0.8.0 -> 0.8.1
Date: Tue, 10 Nov 2026 10:03:45 +0000
Message-ID: <586027.patch.00762805b3a8@nixpkgs.nixlore.dev>
In-Reply-To: <586027@nixpkgs.nixlore.dev>
References: <586027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586027/commits/00762805b3a8a786f4ad582dd51d261f72ba6c6f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gmqtt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gmqtt/default.nix b/pkgs/development/python-modules/gmqtt/default.nix
index 7e58816e47c7..193ec6b8ce95 100644
--- a/pkgs/development/python-modules/gmqtt/default.nix
+++ b/pkgs/development/python-modules/gmqtt/default.nix
@@ -13,12 +13,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "gmqtt";
-  version = "0.8.0";
+  version = "0.8.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Yft2QRCfV8op9z0tjyy0h95J12M474xoIo25YbbpaWo=";
+    hash = "sha256-S3YbuVn3fC7Gjt8rLJ0ET19kzWzVvmW0AgajnZ4m53Q=";
   };
 
   build-system = [ setuptools ];
