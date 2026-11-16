From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] rust-bindgen-unwrapped: 0.72.1 -> 0.73.2
Date: Mon, 16 Nov 2026 15:12:58 +0000
Message-ID: <589058.patch.079fd0cdb440@nixpkgs.nixlore.dev>
In-Reply-To: <589058@nixpkgs.nixlore.dev>
References: <589058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589058/commits/079fd0cdb44023c309d41668b2833f46c8b3080e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/rust-lang/rust-bindgen/blob/v0.73.2/CHANGELOG.md
diff: https://github.com/rust-lang/rust-bindgen/compare/v0.72.1...v0.73.2
---
 pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix b/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix
index 3d6b7a731f4b..36c9e7b31abc 100644
--- a/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix
+++ b/pkgs/by-name/ru/rust-bindgen-unwrapped/package.nix
@@ -12,7 +12,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rust-bindgen-unwrapped";
-  version = "0.72.1";
+  version = "0.73.2";
 
   __structuredAttrs = true;
 
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rust-lang";
     repo = "rust-bindgen";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cswBbshxTAcZtUk3PxH9jD55X1a/fBAyZyYpzVkt27M=";
+    hash = "sha256-b+0LM4AbngOsOPp0YjLww3EINHJFSbISLbUa2H/HiaA=";
   };
 
-  cargoHash = "sha256-HKhoLKqk0KeQXdSl8L+w2S6RGXbjfoGAryB5zCCeDZ8=";
+  cargoHash = "sha256-eiIw/FcTb+s1Syf7hLnlLyeU1+TEZa8Mz4c1NC1dEN0=";
 
   preConfigure = ''
     export LIBCLANG_PATH="${lib.getLib clang.cc}/lib"
