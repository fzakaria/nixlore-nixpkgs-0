From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tiny-wii-backup-manager: fix build
Date: Wed, 11 Nov 2026 15:18:10 +0000
Message-ID: <586767.patch.da7a8fa4f0a0@nixpkgs.nixlore.dev>
In-Reply-To: <586767@nixpkgs.nixlore.dev>
References: <586767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586767/commits/da7a8fa4f0a08503f735f62f410e95c510d7c1e6
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tiny-wii-backup-manager/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix b/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
index c2f7d76ab0d3..46d8cf779313 100644
--- a/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
+++ b/pkgs/by-name/ti/tiny-wii-backup-manager/package.nix
@@ -21,6 +21,7 @@
   wayland,
   xdg-utils,
   zenity,
+  zstd,
 
   nix-update-script,
 }:
@@ -63,6 +64,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     openssl
     vulkan-loader
     wayland
+    zstd
   ];
 
   # Upstream does not currently ship tests.
