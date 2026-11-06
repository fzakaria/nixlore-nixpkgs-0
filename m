From: "Seth Flynn" <getchoo@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] prismlauncher: 11.1.0 -> 11.1.1
Date: Fri, 06 Nov 2026 15:26:24 +0000
Message-ID: <584051.patch.36d0a1721e0e@nixpkgs.nixlore.dev>
In-Reply-To: <584051@nixpkgs.nixlore.dev>
References: <584051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584051/commits/36d0a1721e0e6bdbc3ba6616cd5c6cf6921eb532
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/PrismLauncher/PrismLauncher/compare/11.1.0...11.1.1

Changelog: https://github.com/PrismLauncher/PrismLauncher/releases/tag/11.1.1
(cherry picked from commit fee466ab9928d722e49ef0720f233babfabe90ea)
---
 pkgs/by-name/pr/prismlauncher-unwrapped/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix b/pkgs/by-name/pr/prismlauncher-unwrapped/package.nix
index f70fa7b52735..963ea5b02f00 100644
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
@@ -64,7 +63,6 @@ stdenv.mkDerivation (finalAttrs: {
     libarchive
     qrencode
     tomlplusplus
-    vulkan-headers
     zlib
   ]
   ++ lib.optional stdenv.hostPlatform.isLinux gamemode;
