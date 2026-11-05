From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustup: 1.29.2 -> 1.29.3
Date: Thu, 05 Nov 2026 20:49:06 +0000
Message-ID: <583782.patch.ddc0d0932eeb@nixpkgs.nixlore.dev>
In-Reply-To: <583782@nixpkgs.nixlore.dev>
References: <583782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583782/commits/ddc0d0932eebd8f7f906b33eb86d6dae21815ca0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 77ea5d1b38abf337d83ed81d435e343022c1fe05)
---
 pkgs/development/tools/rust/rustup/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
index 2be6093f5736..4ebf69b4c91e 100644
--- a/pkgs/development/tools/rust/rustup/default.nix
+++ b/pkgs/development/tools/rust/rustup/default.nix
@@ -25,16 +25,16 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustup";
-  version = "1.29.2";
+  version = "1.29.3";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "rustup";
     tag = finalAttrs.version;
-    hash = "sha256-vtfZNMkUAmbdXv0sv7wdm62AjCkYJY188jLx8RrmO2M=";
+    hash = "sha256-KEfqZtjUSVg0aJTgf5jC7jNJOPYIRuf+8uZRtOXQQ9o=";
   };
 
-  cargoHash = "sha256-UL6nS3SbxKXFWftJLeFY622VQEyAimhNz+YJgZsLHJc=";
+  cargoHash = "sha256-7NvkXWG8sa7zDveU1jWJ5C+KMpoSg/zSoP44UXNyjUw=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
