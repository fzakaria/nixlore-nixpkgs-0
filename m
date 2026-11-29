From: "Alessandro Suha" <plarpoon@zandark.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] tutanota-desktop: 361.261006.0 -> 371.261123.0
Date: Sun, 29 Nov 2026 05:33:37 +0000
Message-ID: <594894.patch.a01a919bae47@nixpkgs.nixlore.dev>
In-Reply-To: <594894@nixpkgs.nixlore.dev>
References: <594894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594894/commits/a01a919bae47840f7dd8e676f53c74565ef87925
X-GitHub-Login: plarpoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

on 26.05 the version bump is from version 348.260506.0, had to manually resolve the conflicts

(cherry picked from commit 8c655b4a981b029affaa2c8274b6570e421d2dba)
---
 pkgs/by-name/tu/tutanota-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index f0088c68dabe..b50d74ec1bf4 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -8,11 +8,11 @@
 
 appimageTools.wrapType2 rec {
   pname = "tutanota-desktop";
-  version = "348.260506.0";
+  version = "371.261123.0";
 
   src = fetchurl {
     url = "https://github.com/tutao/tutanota/releases/download/tutanota-desktop-release-${version}/tutanota-desktop-linux.AppImage";
-    hash = "sha256-SzhC2ZF60SfXugpb4RGHV26jtXRqquznzvgr/h8iUyc=";
+    hash = "sha256-amk1qmbgkv9QebEwxtDpW7ploFF+ldvr2YXsXyrViWI=";
   };
 
   extraPkgs = pkgs: [ pkgs.libsecret ];
