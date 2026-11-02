From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.homematicip: 2.20.0 -> 2.21.0
Date: Mon, 02 Nov 2026 14:46:08 +0000
Message-ID: <582264.patch.e70f3e401c19@nixpkgs.nixlore.dev>
In-Reply-To: <582264@nixpkgs.nixlore.dev>
References: <582264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582264/commits/e70f3e401c199fec40ad98d640eafdd2ad5125df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/homematicip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/homematicip/default.nix b/pkgs/development/python-modules/homematicip/default.nix
index 12bfe90b317e..ff6e638a1164 100644
--- a/pkgs/development/python-modules/homematicip/default.nix
+++ b/pkgs/development/python-modules/homematicip/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "homematicip";
-  version = "2.20.0";
+  version = "2.21.0";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -24,7 +24,7 @@ buildPythonPackage (finalAttrs: {
     owner = "hahn-th";
     repo = "homematicip-rest-api";
     tag = finalAttrs.version;
-    hash = "sha256-9v+bbTXBvbkc5zUDm6ZQs1S5dl7KE9VhCmHfLLyoQ1s=";
+    hash = "sha256-txqT2ACnDbp6plqkApcSrvRKGxcD5Soi+yf/dhSiThM=";
   };
 
   build-system = [
