From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/42] cargo-bazel: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:27 +0000
Message-ID: <597089.patch.e1ed107c3d4c@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/e1ed107c3d4c9a941a066e2777c584558cd6a19c
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-bazel/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-bazel/package.nix b/pkgs/by-name/ca/cargo-bazel/package.nix
index 4b206b6c04d6..e889fde74bdd 100644
--- a/pkgs/by-name/ca/cargo-bazel/package.nix
+++ b/pkgs/by-name/ca/cargo-bazel/package.nix
@@ -3,7 +3,7 @@
   stdenv,
   fetchCrate,
   rustPlatform,
-  libz,
+  zlib,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
@@ -15,7 +15,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hash = "sha256-KWcxZxzDbiBfBpr37M6HoqHMCYXq6sTVxU9KR3PIiJc=";
   };
 
-  buildInputs = lib.optional stdenv.hostPlatform.isDarwin libz;
+  buildInputs = lib.optional stdenv.hostPlatform.isDarwin zlib;
 
   cargoHash = "sha256-wNsGggyKL6CyldPsNADwGKm3HGfxQwjCCOdgzWcAx4g=";
 
