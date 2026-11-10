From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cambia: Add missing zstd dependency
Date: Tue, 10 Nov 2026 13:19:02 +0000
Message-ID: <586083.patch.3d2feee1f140@nixpkgs.nixlore.dev>
In-Reply-To: <586083@nixpkgs.nixlore.dev>
References: <586083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586083/commits/3d2feee1f1403b30f6f875912ba6291584f443e8
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Part of: #570944
---
 pkgs/by-name/ca/cambia/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cambia/package.nix b/pkgs/by-name/ca/cambia/package.nix
index ab00e0cd0009..9eef490c36ab 100644
--- a/pkgs/by-name/ca/cambia/package.nix
+++ b/pkgs/by-name/ca/cambia/package.nix
@@ -5,6 +5,7 @@
   fetchpatch,
   nix-update-script,
   openssl,
+  zstd,
   pkg-config,
   rustPlatform,
 }:
@@ -74,6 +75,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     openssl
+    zstd
   ];
 
   passthru = {
