From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plezy: 2.19.0 -> 2.19.1
Date: Mon, 14 Sep 2026 11:30:32 +0000
Message-ID: <563176.patch.7317cf25cb4b@nixpkgs.nixlore.dev>
In-Reply-To: <563176@nixpkgs.nixlore.dev>
References: <563176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563176/commits/7317cf25cb4bb695b51f33670ec07d0a1606e084
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pl/plezy/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pl/plezy/package.nix b/pkgs/by-name/pl/plezy/package.nix
index 290202dbe76c..b6eb1fb124d0 100644
--- a/pkgs/by-name/pl/plezy/package.nix
+++ b/pkgs/by-name/pl/plezy/package.nix
@@ -25,13 +25,13 @@
 }:
 let
   pname = "plezy";
-  version = "2.19.0";
+  version = "2.19.1";
 
   src = fetchFromGitHub {
     owner = "edde746";
     repo = "plezy";
     tag = version;
-    hash = "sha256-gsC6ENRxgJxmF0//d98W73lFHeVpGmCBPIa/f1Q3hpw=";
+    hash = "sha256-vafKdaMUR6O3QzsPbMc/cW4cPmKxe9nDEe7bfIvfVFA=";
   };
 
   simdutf = fetchurl {
@@ -143,7 +143,7 @@ let
 
     src = fetchurl {
       url = "https://github.com/edde746/plezy/releases/download/${version}/plezy-macos.dmg";
-      hash = "sha256-K5TXoU7ydxZ57RPv/OfyO7rvV5atj2bYLRFDhY7BuaA=";
+      hash = "sha256-fT/9DvzPTbX68GPo7MA+iX7jDQjp+jsAfRJ8Y8vxh+I=";
     };
 
     nativeBuildInputs = [
