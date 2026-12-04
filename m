From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/42] cargo-preflight: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:17 +0000
Message-ID: <597288.patch.ead5bef5b040@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/ead5bef5b040e9def2b496c20e7d3f5d9c11503d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 66de6331553e67d64a71afe884aad4d10b24f565)
---
 pkgs/by-name/ca/cargo-preflight/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-preflight/package.nix b/pkgs/by-name/ca/cargo-preflight/package.nix
index 4b4d8b000071..6cbfc3c9229c 100644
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
 
@@ -33,7 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     libgit2
-    libz
+    zlib
     openssl
   ];
 
