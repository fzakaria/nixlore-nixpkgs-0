From: "wt" <wt@qkzy.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] qingjian: drop unnecessary rec (nixf-diagnose sema)
Date: Wed, 07 Oct 2026 05:45:27 +0000
Message-ID: <571185.patch.858b5c8bf6ca@nixpkgs.nixlore.dev>
In-Reply-To: <571185@nixpkgs.nixlore.dev>
References: <571185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571185/commits/858b5c8bf6cac22c75d224115073c7c5ca5a8bd9
X-GitHub-Login: Aozora-Wings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcitx5-qingjian/package.nix | 2 +-
 pkgs/by-name/qi/qingjian-server/package.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fc/fcitx5-qingjian/package.nix b/pkgs/by-name/fc/fcitx5-qingjian/package.nix
index 4e8835995f49..28e371fea82d 100644
--- a/pkgs/by-name/fc/fcitx5-qingjian/package.nix
+++ b/pkgs/by-name/fc/fcitx5-qingjian/package.nix
@@ -13,7 +13,7 @@
   fetchFromGitHub,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation {
   strictDeps = true;
   __structuredAttrs = true;
   pname = "fcitx5-qingjian";
diff --git a/pkgs/by-name/qi/qingjian-server/package.nix b/pkgs/by-name/qi/qingjian-server/package.nix
index 4a8c9a96b398..09e4b32b8991 100644
--- a/pkgs/by-name/qi/qingjian-server/package.nix
+++ b/pkgs/by-name/qi/qingjian-server/package.nix
@@ -16,7 +16,7 @@
   fetchFromGitHub,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage {
   strictDeps = true;
   __structuredAttrs = true;
   pname = "qingjian-server";
