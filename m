From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] treewide: mark as broken on darwin (haskellPackages last successful Hydra build from 2015 to 2024)
Date: Fri, 07 Nov 2025 14:06:43 +0000
Message-ID: <459465.patch.d613a0e386ea@nixpkgs.nixlore.dev>
In-Reply-To: <459465@nixpkgs.nixlore.dev>
References: <459465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459465/commits/d613a0e386ea004cb8d9b8e4e54da92a2e53bbbf
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-darwin.nix  | 30 +++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 9569f4b36597..0c08482b6fcf 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -346,6 +346,33 @@ self: super:
           "/rdrand/rngAddEntropy/"
         ]);
     }) super.botan-low;
+
+    # 2025-11-07: Broken since 2015 - https://github.com/NixOS/nixpkgs/pull/459465
+    hamid = markBroken super.hamid;
+    # 2025-11-07: Broken since 2016 - https://github.com/NixOS/nixpkgs/pull/459465
+    huckleberry = markBroken super.huckleberry;
+    log = markBroken super.log;
+    # 2025-11-07: Broken since 2017 - https://github.com/NixOS/nixpkgs/pull/459465
+    gtk-traymanager = markBroken super.gtk-traymanager;
+    pipes-zlib = markBroken super.pipes-zlib;
+    pthread = markBroken super.pthread;
+    # 2025-11-07: Broken since 2018 - https://github.com/NixOS/nixpkgs/pull/459465
+    system-linux-proc = markBroken super.system-linux-proc;
+    # 2025-11-07: Broken since 2021 - https://github.com/NixOS/nixpkgs/pull/459465
+    gerrit = markBroken super.gerrit;
+    # 2025-11-07: Broken since 2023 - https://github.com/NixOS/nixpkgs/pull/459465
+    copilot-c99 = markBroken super.copilot-c99;
+    error-codes = markBroken super.error-codes;
+    epub-metadata = markBroken super.epub-metadata;
+    HsHTSLib = markBroken super.HsHTSLib;
+    zlib-bytes = markBroken super.zlib-bytes;
+    # 2025-11-07: Broken since 2024 - https://github.com/NixOS/nixpkgs/pull/459465
+    bytestring-encoding = markBroken super.bytestring-encoding;
+    duckdb-haskell = markBroken super.duckdb-haskell;
+    freetype2 = markBroken super.freetype2;
+    memzero = markBroken super.memzero;
+    rawfilepath = markBroken super.rawfilepath;
+    reform-blaze = markBroken super.reform-blaze;
   }
   // lib.optionalAttrs pkgs.stdenv.hostPlatform.isAarch64 {
     # aarch64-darwin
@@ -448,5 +475,8 @@ self: super:
         "!/issue-108/"
       ];
     }) super.ad;
+
+    # 2025-11-07: Broken since 2024 - https://github.com/NixOS/nixpkgs/pull/459465
+    hlibgit2 = markBroken super.hlibgit2;
   }
 )
