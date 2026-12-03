From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/42] cargo-preflight: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:28 +0000
Message-ID: <597089.patch.66de6331553e@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/66de6331553e67d64a71afe884aad4d10b24f565
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-preflight/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-preflight/package.nix b/pkgs/by-name/ca/cargo-preflight/package.nix
index c9da52540f99..da10c11aa9d1 100644
--- a/pkgs/by-name/ca/cargo-preflight/package.nix
+++ b/pkgs/by-name/ca/cargo-preflight/package.nix
@@ -5,7 +5,7 @@
   nix-update-script,
   pkg-config,
   libgit2,
-  libz,
+  zlib,
   openssl,
 }:
 
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     libgit2
-    libz
+    zlib
     openssl
   ];
 
