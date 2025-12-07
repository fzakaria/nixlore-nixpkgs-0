From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flashgbx: 4.4 -> 5.1
Date: Sun, 07 Dec 2025 20:45:05 +0000
Message-ID: <468780.patch.1773fa719247@nixpkgs.nixlore.dev>
In-Reply-To: <468780@nixpkgs.nixlore.dev>
References: <468780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468780/commits/1773fa719247c2587b56f2dd38b48e072f3bab43
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/flashgbx/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fl/flashgbx/package.nix b/pkgs/by-name/fl/flashgbx/package.nix
index 6f9456da8212..9b5f5b19d9c4 100644
--- a/pkgs/by-name/fl/flashgbx/package.nix
+++ b/pkgs/by-name/fl/flashgbx/package.nix
@@ -9,13 +9,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "flashgbx";
-  version = "4.4";
+  version = "5.1";
 
   src = fetchFromGitHub {
     repo = "FlashGBX";
     owner = "lesserkuma";
     tag = finalAttrs.version;
-    hash = "sha256-C5RljQB6km5yYvFRj/s5AZfMIuMmaqsHnn9BhYWAP4o=";
+    hash = "sha256-34oMTYHVTdDdJ+Bt4XlO2PIjDQa5/rkDpA/N1RQDuaI=";
   };
 
   desktopItems = [
