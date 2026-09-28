From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prismlauncher: 11.1.0 -> 11.1.1
Date: Mon, 28 Sep 2026 23:36:22 +0000
Message-ID: <568055.patch.fee466ab9928@nixpkgs.nixlore.dev>
In-Reply-To: <568055@nixpkgs.nixlore.dev>
References: <568055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568055/commits/fee466ab9928d722e49ef0720f233babfabe90ea
X-GitHub-Login: getchoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PrismLauncher/PrismLauncher/compare/11.1.0...11.1.1

Changelog: https://github.com/PrismLauncher/PrismLauncher/releases/tag/11.1.1
---
 pkgs/by-name/pr/prismlauncher-unwrapped/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
index 3b1fe9480eae..ae2c05e09475 100644
--- a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
+++ b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
@@ -14,7 +14,6 @@
   qrencode,
   stripJavaArchivesHook,
   tomlplusplus,
-  vulkan-headers,
   zlib,
   msaClientID ? null,
 }:
@@ -28,13 +27,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "prismlauncher-unwrapped";
-  version = "11.1.0";
+  version = "11.1.1";
 
   src = fetchFromGitHub {
     owner = "PrismLauncher";
     repo = "PrismLauncher";
     tag = finalAttrs.version;
-    hash = "sha256-bt2ofUj4PXWKNmdACMpXtbVWdNz1aBOUTrPnOsM7NCA=";
+    hash = "sha256-vSCiCDatoRnA1vpqLDuelC/2cBCKp+fXGT/O0DYjHuk=";
   };
 
   postUnpack = ''
@@ -64,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     libarchive
     qrencode
     tomlplusplus
-    vulkan-headers
     zlib
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux gamemode;
