From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] super-productivity: bump electron to v39
Date: Sat, 21 Mar 2026 11:21:10 +0000
Message-ID: <501911.patch.e370b50dcbfa@nixpkgs.nixlore.dev>
In-Reply-To: <501911@nixpkgs.nixlore.dev>
References: <501911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501911/commits/e370b50dcbfa674c1afb3c22d1196326cd1e1215
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build failure caused by EOL for electron 39 (#483957).

(cherry picked from commit 1324fb4122a7ba788ef26b080d0d5fd8dec11d2b)
---
 pkgs/by-name/su/super-productivity/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/su/super-productivity/package.nix b/pkgs/by-name/su/super-productivity/package.nix
index dbc7ccd66237..6bce390432d5 100644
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
