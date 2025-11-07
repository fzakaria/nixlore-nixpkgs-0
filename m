From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haskelModules.{log,reform-blaze}: remove it from configuration-darwin.nix
Date: Fri, 07 Nov 2025 14:06:44 +0000
Message-ID: <459465.patch.3e2cad49ebbc@nixpkgs.nixlore.dev>
In-Reply-To: <459465@nixpkgs.nixlore.dev>
References: <459465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459465/commits/3e2cad49ebbca22f2192eae399f6e4e4512147de
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Already defined in `configuration-hackage2nix/broken.yaml`.
---
 pkgs/development/haskell-modules/configuration-darwin.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 0c08482b6fcf..8598b9dd12e6 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -351,7 +351,6 @@ self: super:
     hamid = markBroken super.hamid;
     # 2025-11-07: Broken since 2016 - https://github.com/NixOS/nixpkgs/pull/459465
     huckleberry = markBroken super.huckleberry;
-    log = markBroken super.log;
     # 2025-11-07: Broken since 2017 - https://github.com/NixOS/nixpkgs/pull/459465
     gtk-traymanager = markBroken super.gtk-traymanager;
     pipes-zlib = markBroken super.pipes-zlib;
@@ -367,12 +366,12 @@ self: super:
     HsHTSLib = markBroken super.HsHTSLib;
     zlib-bytes = markBroken super.zlib-bytes;
     # 2025-11-07: Broken since 2024 - https://github.com/NixOS/nixpkgs/pull/459465
+    # https://github.com/msakai/bytestring-encoding/issues/15
     bytestring-encoding = markBroken super.bytestring-encoding;
     duckdb-haskell = markBroken super.duckdb-haskell;
     freetype2 = markBroken super.freetype2;
     memzero = markBroken super.memzero;
     rawfilepath = markBroken super.rawfilepath;
-    reform-blaze = markBroken super.reform-blaze;
   }
   // lib.optionalAttrs pkgs.stdenv.hostPlatform.isAarch64 {
     # aarch64-darwin
