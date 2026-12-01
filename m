From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/87] wezterm: 0-unstable-2026-11-20 -> 0-unstable-2026-11-29
Date: Tue, 01 Dec 2026 15:28:47 +0000
Message-ID: <596149.patch.9d962260030a@nixpkgs.nixlore.dev>
In-Reply-To: <596149@nixpkgs.nixlore.dev>
References: <596149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596149/commits/9d962260030a4084d337f3fed21e3aa084d0115a
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 04d5ef35a5fd..455f633d43ba 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -33,14 +33,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wezterm";
-  version = "0-unstable-2026-11-20";
+  version = "0-unstable-2026-11-29";
 
   src = fetchFromGitHub {
     owner = "wezterm";
     repo = "wezterm";
-    rev = "ee6f3044d09f83f21a32aead8dac2bc2a32e7fcb";
+    rev = "b65608c35ff43c8cc746945b48f1f6d96472e116";
     fetchSubmodules = true;
-    hash = "sha256-Yk+GadCT6XbnZtl5YbvPec08oDo9Vf5PbZ/mr8xzpxI=";
+    hash = "sha256-gqYb6YzQ2v9q0HoiRk7Oz7dBGwox3LdKCdZz1CGrq6g=";
   };
 
   postPatch = ''
@@ -63,7 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # https://github.com/wezterm/wezterm/blob/main/nix/flake.nix#L134
   auditable = false;
 
-  cargoHash = "sha256-mzP4cd8ufA9Q7/nYN0ptmqoSmgi4BypWlfHx8KxOCNI=";
+  cargoHash = "sha256-OGJWS4itQIS4zVte7He4LavcveDu1Iig6XMtNUkoN2w=";
 
   nativeBuildInputs = [
     installShellFiles
