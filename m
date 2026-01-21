From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] swt: 4.34 -> 4.41
Date: Wed, 21 Jan 2026 05:52:14 +0000
Message-ID: <482179.patch.e6151e6fd36c@nixpkgs.nixlore.dev>
In-Reply-To: <482179@nixpkgs.nixlore.dev>
References: <482179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482179/commits/e6151e6fd36ca26f22a68ca3f4dfd96207ffb694
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swt/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/sw/swt/package.nix b/pkgs/by-name/sw/swt/package.nix
index d4e6761718a8..d57f2af49987 100644
--- a/pkgs/by-name/sw/swt/package.nix
+++ b/pkgs/by-name/sw/swt/package.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation (finalAttrs: {
   # NOTE: In case you wish to override, don't override version, override
   # `fullVersion`.
   version = builtins.elemAt (lib.splitString "-" finalAttrs.fullVersion) 1;
-  fullVersion = "R-4.34-202411201800";
+  fullVersion = "R-4.41-202608281142";
 
   hardeningDisable = [ "format" ];
 
@@ -23,15 +23,15 @@ stdenv.mkDerivation (finalAttrs: {
     # equal on all linux systems as well as all darwin systems. Even though each
     # of these zip archives themselves contains a different hash.
     x86_64-linux.platform = "gtk-linux-x86_64";
-    x86_64-linux.hash = "sha256-lKAB2aCI3dZdt3pE7uSvSfxc8vc3oMSTCx5R+71Aqdk=";
+    x86_64-linux.hash = "sha256-Uf37V8CcaCwPHAuuzIaqKxytp4OzjD5Zr4DbHLFGPAE=";
     aarch64-linux.platform = "gtk-linux-aarch64";
-    aarch64-linux.hash = "sha256-lKAB2aCI3dZdt3pE7uSvSfxc8vc3oMSTCx5R+71Aqdk=";
+    aarch64-linux.hash = "sha256-Uf37V8CcaCwPHAuuzIaqKxytp4OzjD5Zr4DbHLFGPAE=";
     ppc64le-linux.platform = "gtk-linux-ppc64le";
-    ppc64le-linux.hash = "sha256-lKAB2aCI3dZdt3pE7uSvSfxc8vc3oMSTCx5R+71Aqdk=";
+    ppc64le-linux.hash = "sha256-Uf37V8CcaCwPHAuuzIaqKxytp4OzjD5Zr4DbHLFGPAE=";
     riscv64-linux.platform = "gtk-linux-riscv64";
-    riscv64-linux.hash = "sha256-lKAB2aCI3dZdt3pE7uSvSfxc8vc3oMSTCx5R+71Aqdk=";
+    riscv64-linux.hash = "sha256-Uf37V8CcaCwPHAuuzIaqKxytp4OzjD5Zr4DbHLFGPAE=";
     aarch64-darwin.platform = "cocoa-macosx-aarch64";
-    aarch64-darwin.hash = "sha256-jvxmoRFGquYClPgMqWi2ylw26YiGSG5bONnM1PcjlTM=";
+    aarch64-darwin.hash = "sha256-J6/zODKrfPf9WZ/cGksUi4ibdIy0RYwv758rumio2QY=";
   };
   passthru.srcMetadata =
     finalAttrs.passthru.srcMetadataByPlatform.${stdenv.hostPlatform.system} or null;
