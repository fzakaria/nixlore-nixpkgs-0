From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] cosmic-store: drop openssl
Date: Thu, 03 Dec 2026 15:20:55 +0000
Message-ID: <597085.patch.1c0a952c568e@nixpkgs.nixlore.dev>
In-Reply-To: <597085@nixpkgs.nixlore.dev>
References: <597085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597085/commits/1c0a952c568e285955b8f87b74a2910de00eaf56
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Like many projects `cosmic-store` went the `openssl` -> `aws-lc-rs`
route.

Part of: #508830
---
 pkgs/by-name/co/cosmic-store/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-store/package.nix b/pkgs/by-name/co/cosmic-store/package.nix
index 64e325fcd4e9..e26792ce1e82 100644
--- a/pkgs/by-name/co/cosmic-store/package.nix
+++ b/pkgs/by-name/co/cosmic-store/package.nix
@@ -9,7 +9,6 @@
   aws-lc,
   glib,
   flatpak,
-  openssl,
   zstd,
   nix-update-script,
   nixosTests,
@@ -44,7 +43,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     aws-lc
     glib
     flatpak
-    openssl
     zstd
   ];
 
