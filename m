From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netbird-combined: 0.83.2 -> 0.84.1
Date: Tue, 10 Nov 2026 14:49:32 +0000
Message-ID: <586160.patch.394104f67363@nixpkgs.nixlore.dev>
In-Reply-To: <586160@nixpkgs.nixlore.dev>
References: <586160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586160/commits/394104f67363e2f8fcc61143742de5b9ab92bcb7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netbird/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ne/netbird/package.nix b/pkgs/by-name/ne/netbird/package.nix
index 95d15f0bab33..8defc143c723 100644
--- a/pkgs/by-name/ne/netbird/package.nix
+++ b/pkgs/by-name/ne/netbird/package.nix
@@ -78,7 +78,7 @@ let
 in
 buildGoModule (finalAttrs: {
   pname = "netbird-${componentName}";
-  version = "0.83.2";
+  version = "0.84.1";
 
   __structuredAttrs = true;
 
@@ -86,7 +86,7 @@ buildGoModule (finalAttrs: {
     owner = "netbirdio";
     repo = "netbird";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t4ldTHghqmSNQf2VFRgR/rYGd0ARnok6Bu31Vhv0t4A=";
+    hash = "sha256-M1ATAwUM9JAXXzX8zjlfOs4r7cIto287rXYOgoWnxkM=";
   };
 
   overrideModAttrs = final: prev: {
@@ -100,7 +100,7 @@ buildGoModule (finalAttrs: {
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-iIbATQiIfazszBSi4jl5Ys/27uYwfweEMo+4BLSnRms=";
+  vendorHash = "sha256-PVwfCc3U3Px1IYafpkoC9GRdurwFlysmokO7IQWxbiE=";
 
   nativeBuildInputs = [
     installShellFiles
