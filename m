From: "Marc Bornand" <dev.mbornand@systemb.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boa: Add missing jemalloc dependency
Date: Tue, 10 Nov 2026 13:34:31 +0000
Message-ID: <586092.patch.ba803002468d@nixpkgs.nixlore.dev>
In-Reply-To: <586092@nixpkgs.nixlore.dev>
References: <586092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586092/commits/ba803002468d694da53bc860220aa482f476809f
X-GitHub-Login: mBornand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/boa/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/bo/boa/package.nix b/pkgs/by-name/bo/boa/package.nix
index 6023a4e50479..77206c79e8b6 100644
--- a/pkgs/by-name/bo/boa/package.nix
+++ b/pkgs/by-name/bo/boa/package.nix
@@ -7,6 +7,7 @@
   pkg-config,
   bzip2,
   openssl,
+  rust-jemalloc-sys,
   zstd,
 }:
 
@@ -37,6 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildInputs = [
     bzip2
     openssl
+    rust-jemalloc-sys
     zstd
   ];
 
