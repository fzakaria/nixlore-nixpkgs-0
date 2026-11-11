From: "abc12345d" <44512722+abc12345d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lookapp: fix build with sqlite
Date: Wed, 11 Nov 2026 00:51:57 +0000
Message-ID: <586510.patch.a75e8d1a82ee@nixpkgs.nixlore.dev>
In-Reply-To: <586510@nixpkgs.nixlore.dev>
References: <586510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586510/commits/a75e8d1a82ee68d105c9b6980044a55177104263
X-GitHub-Login: abc12345d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lookapp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/lo/lookapp/package.nix b/pkgs/by-name/lo/lookapp/package.nix
index a5406ddf9a4f..5f2bc569c9d3 100644
--- a/pkgs/by-name/lo/lookapp/package.nix
+++ b/pkgs/by-name/lo/lookapp/package.nix
@@ -23,6 +23,7 @@
   procps,
   copyDesktopItems,
   makeDesktopItem,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -62,6 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     dbus
     openssl
     libappindicator
+    sqlite
   ];
 
   desktopItems = [
