From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-local-registry: add missing sqlite dependency
Date: Sat, 07 Nov 2026 11:07:15 +0000
Message-ID: <584383.patch.56c1713cc085@nixpkgs.nixlore.dev>
In-Reply-To: <584383@nixpkgs.nixlore.dev>
References: <584383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584383/commits/56c1713cc085f6fd1b6501d4df023591b6fc450b
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-local-registry/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/ca/cargo-local-registry/package.nix b/pkgs/by-name/ca/cargo-local-registry/package.nix
index 6b0fdd40d8d9..67f3b48df923 100644
--- a/pkgs/by-name/ca/cargo-local-registry/package.nix
+++ b/pkgs/by-name/ca/cargo-local-registry/package.nix
@@ -9,6 +9,7 @@
   zlib,
   versionCheckHook,
   nix-update-script,
+  sqlite,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -34,6 +35,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     libgit2
     openssl
     zlib
+    sqlite
   ];
 
   # tests require internet access
