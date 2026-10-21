From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustup: 1.29.1 -> 1.29.2
Date: Wed, 21 Oct 2026 18:38:25 +0000
Message-ID: <576946.patch.c46b786628c9@nixpkgs.nixlore.dev>
In-Reply-To: <576946@nixpkgs.nixlore.dev>
References: <576946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576946/commits/c46b786628c9b1b7bd35a270d055c6265f352b3e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

blog: https://blog.rust-lang.org/2026/10/20/Rustup-1.29.2/
changelog: https://github.com/rust-lang/rustup/blob/1.29.2/CHANGELOG.md
diff: https://github.com/rust-lang/rustup/compare/1.29.1...1.29.2
(cherry picked from commit f38b6c1d44c927bacfbec37f672364e95d6d359a)
---
 pkgs/development/tools/rust/rustup/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/rust/rustup/default.nix b/pkgs/development/tools/rust/rustup/default.nix
index a475a97b6130..2be6093f5736 100644
--- a/pkgs/development/tools/rust/rustup/default.nix
+++ b/pkgs/development/tools/rust/rustup/default.nix
@@ -25,16 +25,16 @@ in
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustup";
-  version = "1.29.1";
+  version = "1.29.2";
 
   src = fetchFromGitHub {
     owner = "rust-lang";
     repo = "rustup";
     tag = finalAttrs.version;
-    hash = "sha256-zL/N2Bx3HIEzrRQQVdTQ7VnSoNNbqe8FE26GcjwHSjM=";
+    hash = "sha256-vtfZNMkUAmbdXv0sv7wdm62AjCkYJY188jLx8RrmO2M=";
   };
 
-  cargoHash = "sha256-soSeDzZzIPxR9cham+0VQfI21LgLX5o/9r00xK7fNHY=";
+  cargoHash = "sha256-UL6nS3SbxKXFWftJLeFY622VQEyAimhNz+YJgZsLHJc=";
 
   nativeBuildInputs = [
     makeBinaryWrapper
