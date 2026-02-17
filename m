From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] super-productivity: bump electron to v39
Date: Tue, 17 Feb 2026 02:24:10 +0000
Message-ID: <491247.patch.de3b3d0d9bf0@nixpkgs.nixlore.dev>
In-Reply-To: <491247@nixpkgs.nixlore.dev>
References: <491247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491247/commits/de3b3d0d9bf09a6f7b21d2244954a0a2c5816361
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build failure caused by EOL for electron 39 (#483957).

(cherry picked from commit 1324fb4122a7ba788ef26b080d0d5fd8dec11d2b)
---
 pkgs/by-name/su/super-productivity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index f67d27fe9313..824857728747 100644
--- a/pkgs/by-name/su/super-productivity/package.nix
+++ b/pkgs/by-name/su/super-productivity/package.nix
@@ -1,7 +1,7 @@
 {
   buildNpmPackage,
   copyDesktopItems,
-  electron_37,
+  electron_39,
   fetchFromGitHub,
   lib,
   makeDesktopItem,
@@ -13,7 +13,7 @@
   nodejs_22,
 }:
 let
-  electron = electron_37;
+  electron = electron_39;
   nodejs = nodejs_22;
 in
 buildNpmPackage rec {
