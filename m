From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/42] solana-agave: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:45 +0000
Message-ID: <597288.patch.139721c8be86@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/139721c8be86c847ef6e81fa7d603a559e40f8c0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5939a8c6610a613cbb24cc03d8e05c9a7aecdc80)
---
 pkgs/by-name/so/solana-agave/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/solana-agave/package.nix b/pkgs/by-name/so/solana-agave/package.nix
index 80916c8b4c15..fd54ce042597 100644
--- a/pkgs/by-name/so/solana-agave/package.nix
+++ b/pkgs/by-name/so/solana-agave/package.nix
@@ -10,7 +10,7 @@
   apple-sdk_15,
   udev,
   openssl,
-  libz,
+  zlib,
   protobuf,
   cmake,
   gnumake,
@@ -50,7 +50,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   buildInputs = [
     openssl
-    libz
+    zlib
     rust-jemalloc-sys-unprefixed
     zstd
     rustPlatform.bindgenHook
