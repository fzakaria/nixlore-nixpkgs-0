From: "Bruno Bigras" <24027+bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] veilid: 0.5.7 -> 0.5.8
Date: Tue, 03 Nov 2026 07:48:46 +0000
Message-ID: <582572.patch.ab2f32c32f2b@nixpkgs.nixlore.dev>
In-Reply-To: <582572@nixpkgs.nixlore.dev>
References: <582572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582572/commits/ab2f32c32f2b631d0f3de60b3b4e35afbc58895e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit aa9172c99595ba588ee9fc577681a83f35ad89fc)
---
 pkgs/by-name/ve/veilid/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ve/veilid/package.nix b/pkgs/by-name/ve/veilid/package.nix
index 71973bcba1d6..a410439c4ede 100644
--- a/pkgs/by-name/ve/veilid/package.nix
+++ b/pkgs/by-name/ve/veilid/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "veilid";
-  version = "0.5.7";
+  version = "0.5.8";
 
   src = fetchFromGitLab {
     owner = "veilid";
     repo = "veilid";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-tl7K7yn+wdXlc3Gw4MbdCUY6vhI38hAuwdV1RfkORbQ=";
+    hash = "sha256-Z2H0bXjAZex0OKI0QN+f/8vqoXLeLt0bh8/Ss6MFs08=";
   };
 
-  cargoHash = "sha256-a48+kCpsYjql+IGf3l0t4RXkthbc2mxqu9zCaeRPaR4=";
+  cargoHash = "sha256-AHWqH9Zb7bGJrHgI0HPf7HXNqCtuAYXs6+cNhL5bnWM=";
 
   nativeBuildInputs = [
     capnproto
