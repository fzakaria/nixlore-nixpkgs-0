From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-duplicates: add missing sqlite dependency
Date: Sat, 07 Nov 2026 11:42:55 +0000
Message-ID: <584396.patch.0dbff15405d7@nixpkgs.nixlore.dev>
In-Reply-To: <584396@nixpkgs.nixlore.dev>
References: <584396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584396/commits/0dbff15405d74ffee23f23dcbcb524aeca3813be
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-duplicates/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-duplicates/package.nix b/pkgs/by-name/ca/cargo-duplicates/package.nix
index e3344d2c2d29..f8434c15a3fe 100644
--- a/pkgs/by-name/ca/cargo-duplicates/package.nix
+++ b/pkgs/by-name/ca/cargo-duplicates/package.nix
@@ -6,6 +6,7 @@
   pkg-config,
   libgit2,
   openssl,
+  sqlite,
   zlib,
 }:
 
@@ -31,6 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     curl
     libgit2
     openssl
+    sqlite
     zlib
   ];
 
