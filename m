From: "Kenichi Kamiya" <kachick1@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qui: drop unused typescript_7 from qui-web nativeBuildInputs
Date: Tue, 08 Sep 2026 03:16:45 +0000
Message-ID: <561134.patch.5695fff83ced@nixpkgs.nixlore.dev>
In-Reply-To: <561134@nixpkgs.nixlore.dev>
References: <561134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561134/commits/5695fff83ced6c670f25b822af50d36f1d79ad8e
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tsc` command runs through pnpm:
https://github.com/autobrr/qui/blob/v1.26.0/web/package.json#L12
---
 pkgs/by-name/qu/qui/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/qu/qui/package.nix b/pkgs/by-name/qu/qui/package.nix
index 678d00be0ee9..d61fa1ecfeca 100644
--- a/pkgs/by-name/qu/qui/package.nix
+++ b/pkgs/by-name/qu/qui/package.nix
@@ -9,7 +9,6 @@
   pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
-  typescript_7,
   versionCheckHook,
 }:
 buildGo126Module (finalAttrs: {
@@ -30,7 +29,6 @@ buildGo126Module (finalAttrs: {
       nodejs
       pnpmConfigHook
       pnpm_11
-      typescript_7
     ];
 
     sourceRoot = "${finalAttrs.src.name}/web";
