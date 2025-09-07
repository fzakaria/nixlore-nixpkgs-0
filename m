From: "Volker Diels-Grabsch" <v@njh.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wireguard-go: 0.0.20230223 -> 0.0.20250522
Date: Sun, 07 Sep 2025 14:46:20 +0000
Message-ID: <440959.patch.72a5d2a21263@nixpkgs.nixlore.dev>
In-Reply-To: <440959@nixpkgs.nixlore.dev>
References: <440959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440959/commits/72a5d2a212630792b673891ad29af4a8d45850e6
X-GitHub-Login: vog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wi/wireguard-go/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/wi/wireguard-go/package.nix b/pkgs/by-name/wi/wireguard-go/package.nix
index b77c1ea2f827..d686cab9925b 100644
--- a/pkgs/by-name/wi/wireguard-go/package.nix
+++ b/pkgs/by-name/wi/wireguard-go/package.nix
@@ -9,16 +9,16 @@
 buildGoModule (
   finalAttrs:
   let
-    rev = "12269c2761734b15625017d8565745096325392f";
+    rev = "f333402bd9cbe0f3eeb02507bd14e23d7d639280";
     shortVer = "${finalAttrs.version} (${lib.substring 0 7 rev})";
   in
   {
     pname = "wireguard-go";
-    version = "0-unstable-2023-12-11";
+    version = "0.0.20250522";
 
     src = fetchzip {
       url = "https://git.zx2c4.com/wireguard-go/snapshot/wireguard-go-${rev}.tar.xz";
-      hash = "sha256-br7/dwr/e4HvBGJXh+6lWqxBUezt5iZNy9BFqEA1bLk=";
+      hash = "sha256-GRr8NKKb4SHd0WxmNL84eiofFHcauDDmSyNNrXermcA=";
     };
 
     postPatch = ''
@@ -29,7 +29,7 @@ buildGoModule (
       printf 'package main\n\nconst Version = "${shortVer}"' > version.go
     '';
 
-    vendorHash = "sha256-RqZ/3+Xus5N1raiUTUpiKVBs/lrJQcSwr1dJib2ytwc=";
+    vendorHash = "sha256-sCajxTV26jjlmgmbV4GG6hg9NkLGS773ZbFyKucvuBE=";
 
     subPackages = [ "." ];
 
