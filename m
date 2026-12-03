From: "Kenji Berthold" <aks.kenji@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] cosmic-initial-setup: remove openssl
Date: Thu, 03 Dec 2026 15:20:59 +0000
Message-ID: <597085.patch.e40d5546e89d@nixpkgs.nixlore.dev>
In-Reply-To: <597085@nixpkgs.nixlore.dev>
References: <597085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597085/commits/e40d5546e89dd682ef3ed0f4b49441f6af23a849
X-GitHub-Login: a-kenji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of the same `openssl` -> `aws-lc-rs` migration.

Part of: #508830
---
 pkgs/by-name/co/cosmic-initial-setup/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/co/cosmic-initial-setup/package.nix b/pkgs/by-name/co/cosmic-initial-setup/package.nix
index c7286c8b2fd0..78d36e7c0556 100644
--- a/pkgs/by-name/co/cosmic-initial-setup/package.nix
+++ b/pkgs/by-name/co/cosmic-initial-setup/package.nix
@@ -8,7 +8,6 @@
   killall,
   libcosmicAppHook,
   libinput,
-  openssl,
   udev,
   zstd,
   nixosTests,
@@ -61,9 +60,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     aws-lc
-    killall
     libinput
-    openssl
     udev
     zstd
   ];
