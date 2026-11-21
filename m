From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wezterm: 0-unstable-2026-11-08 -> 0-unstable-2026-11-20
Date: Sat, 21 Nov 2026 04:06:43 +0000
Message-ID: <591144.patch.fd265fcf40e6@nixpkgs.nixlore.dev>
In-Reply-To: <591144@nixpkgs.nixlore.dev>
References: <591144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591144/commits/fd265fcf40e69a1aeced44313a0669ca1afd46e3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wezterm/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/wezterm/package.nix b/pkgs/by-name/we/wezterm/package.nix
index 8f38307cce22..04d5ef35a5fd 100644
--- a/pkgs/by-name/we/wezterm/package.nix
+++ b/pkgs/by-name/we/wezterm/package.nix
@@ -33,14 +33,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "wezterm";
-  version = "0-unstable-2026-11-08";
+  version = "0-unstable-2026-11-20";
 
   src = fetchFromGitHub {
     owner = "wezterm";
     repo = "wezterm";
-    rev = "458a100c1bf4134d36cb5c42dd90e4c8266d9e1a";
+    rev = "ee6f3044d09f83f21a32aead8dac2bc2a32e7fcb";
     fetchSubmodules = true;
-    hash = "sha256-mi+KIahT+w8itvt0Q6uY2Oc0dHAfYio/WV1cJMXSAoE=";
+    hash = "sha256-Yk+GadCT6XbnZtl5YbvPec08oDo9Vf5PbZ/mr8xzpxI=";
   };
 
   postPatch = ''
@@ -63,7 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # https://github.com/wezterm/wezterm/blob/main/nix/flake.nix#L134
   auditable = false;
 
-  cargoHash = "sha256-GiHuJkkcPKoQpzVKDlbI2eZVj+5Fns/CHKxRtBw39WU=";
+  cargoHash = "sha256-mzP4cd8ufA9Q7/nYN0ptmqoSmgi4BypWlfHx8KxOCNI=";
 
   nativeBuildInputs = [
     installShellFiles
