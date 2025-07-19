From: "fumnanya" <fmowete@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] mochi: 1.18.11 -> 1.19.0
Date: Sat, 19 Jul 2025 20:52:40 +0000
Message-ID: <426758.patch.ab9c80a0a495@nixpkgs.nixlore.dev>
In-Reply-To: <426758@nixpkgs.nixlore.dev>
References: <426758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426758/commits/ab9c80a0a49527d5ed8036b723a0146a1c810f84
X-GitHub-Login: dibenzepin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mochi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/mochi/package.nix b/pkgs/by-name/mo/mochi/package.nix
index b853970d329e..56cbc585dd38 100644
--- a/pkgs/by-name/mo/mochi/package.nix
+++ b/pkgs/by-name/mo/mochi/package.nix
@@ -10,7 +10,7 @@
 
 let
   pname = "mochi";
-  version = "1.18.11";
+  version = "1.19.0";
   appName = "Mochi";
 
   linux = appimageTools.wrapType2 rec {
@@ -18,7 +18,7 @@ let
 
     src = fetchurl {
       url = "https://mochi.cards/releases/Mochi-${version}.AppImage";
-      hash = "sha256-NQ591KtWQz8hlXPhV83JEwGm+Au26PIop5KVzsyZKp4=";
+      hash = "";
     };
 
     appimageContents = appimageTools.extractType2 { inherit pname version src; };
@@ -43,7 +43,7 @@ let
 
     src = fetchurl {
       url = "https://mochi.cards/releases/Mochi-${version}.dmg";
-      hash = "sha256-Bv0EFBZVZMxHCvdDHfBdL267cwyeciBqZhrKgppxtm4=";
+      hash = "sha256-2y9gwO+l2Hs5+Le87vROYb7Nq2G/gYu0DUHJFfQ+Imw=";
     };
 
     sourceRoot = "${appName}.app";
