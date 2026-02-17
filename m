From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] tiledb: drop libpqxx
Date: Tue, 17 Feb 2026 00:07:36 +0000
Message-ID: <491215.patch.8e039708e688@nixpkgs.nixlore.dev>
In-Reply-To: <491215@nixpkgs.nixlore.dev>
References: <491215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491215/commits/8e039708e6886cb7d0950192536e152be7d7fa2a
X-GitHub-Login: angus-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is no reference in code or a difference when rebuild without
libpqxx.
---
 pkgs/by-name/ti/tiledb/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/ti/tiledb/package.nix b/pkgs/by-name/ti/tiledb/package.nix
index 10c6edc9e22e..e05636bcb210 100644
--- a/pkgs/by-name/ti/tiledb/package.nix
+++ b/pkgs/by-name/ti/tiledb/package.nix
@@ -26,7 +26,6 @@
   nlohmann_json,
   c-blosc2,
   useAVX2 ? stdenv.hostPlatform.avx2Support,
-  libpqxx,
 }:
 
 let
@@ -83,7 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
     curl
     file
     libpng
-    libpqxx
     lz4
     nlohmann_json
     onetbb
