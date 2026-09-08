From: "Nguyen Hong Hiep" <syaorancode@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fcitx5-areca: 4.0.3 -> 5.2.4
Date: Tue, 08 Sep 2026 02:07:46 +0000
Message-ID: <561126.patch.69604a787b03@nixpkgs.nixlore.dev>
In-Reply-To: <561126@nixpkgs.nixlore.dev>
References: <561126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561126/commits/69604a787b0327486fbe5c3222819206675a375b
X-GitHub-Login: justanoobcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-areca/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-areca/package.nix b/pkgs/by-name/fc/fcitx5-areca/package.nix
index d1d98d0eb590..bc7132c524db 100644
--- a/pkgs/by-name/fc/fcitx5-areca/package.nix
+++ b/pkgs/by-name/fc/fcitx5-areca/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   cmake,
+  dbus,
   fcitx5,
   fetchFromGitHub,
   go,
@@ -11,13 +12,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "fcitx5-areca";
-  version = "4.0.3";
+  version = "5.2.4";
 
   src = fetchFromGitHub {
     owner = "xhkzeroone";
     repo = "ArecaIME";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-tjNKRU3yTIOGxkpE2RSuTa7lLZtQvFcUQ0ELCQyinVc=";
+    hash = "sha256-KVcvIYeDgsstRJ3OaXv1EhjCZA0cfae8H1/uVktY6DA=";
     fetchSubmodules = true;
   };
 
@@ -33,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
+    dbus
     fcitx5
   ];
 
