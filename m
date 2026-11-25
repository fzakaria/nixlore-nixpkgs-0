From: "Leonard Sheng Sheng Lee" <leonard.sheng.sheng.lee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] renovate: 44.247.1 -> 44.262.1
Date: Wed, 25 Nov 2026 15:34:49 +0000
Message-ID: <593135.patch.c675734f381a@nixpkgs.nixlore.dev>
In-Reply-To: <593135@nixpkgs.nixlore.dev>
References: <593135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593135/commits/c675734f381a68e5d6668859d21ad3711392064a
X-GitHub-Login: sheeeng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/renovatebot/renovate/releases/tag/44.262.1
---
 pkgs/by-name/re/renovate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index 674694dc4d5e..b4a2f5362f56 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -22,7 +22,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "renovate";
-  version = "44.247.1";
+  version = "44.262.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "renovatebot";
     repo = "renovate";
     tag = finalAttrs.version;
-    hash = "sha256-P0tlgSjt3OY6UymMoPobz1NAUmh5gLm2NqpL9JG91fM=";
+    hash = "sha256-L3J3ATlm+kbVkX35aJjdGCzsUtZpYFCPanyu/eWpPH4=";
   };
 
   postPatch = ''
@@ -56,7 +56,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-KM5vpUTleTwzsIgmHp3qRNy4FBa0INURWXAlvDq33KI=";
+    hash = "sha256-aXvcNgdIRB+0QudcJRJ6Tu9z7T8OAqupGHYxGBdpDgg=";
   };
 
   env.COREPACK_ENABLE_STRICT = 0;
