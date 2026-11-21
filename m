From: "Giovanni d'Amelio" <gio@damelio.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] little_boxes: 1.12.1 -> 1.13.0
Date: Sat, 21 Nov 2026 01:35:03 +0000
Message-ID: <591121.patch.ec77e9646f04@nixpkgs.nixlore.dev>
In-Reply-To: <591121@nixpkgs.nixlore.dev>
References: <591121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591121/commits/ec77e9646f041326d0869667b748db5d6235acea
X-GitHub-Login: giodamelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/little_boxes/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/little_boxes/package.nix b/pkgs/by-name/li/little_boxes/package.nix
index d3cfd6f718a1..7958625aea67 100644
--- a/pkgs/by-name/li/little_boxes/package.nix
+++ b/pkgs/by-name/li/little_boxes/package.nix
@@ -8,7 +8,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "little_boxes";
-  version = "1.12.1";
+  version = "1.13.0";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "giodamelio";
     repo = "little_boxes";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ejFo+BYoXf889G/iLuKITwY3ephkEMS6nLtfi3PozHQ=";
+    hash = "sha256-RRjIB5P159snYV9WbwBw67qAHEEkPXKoP7s0m9JkTe4=";
   };
 
   cargoVendorDir = "vendor";
