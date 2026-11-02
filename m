From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] conmon-rs: 1.1.1 -> 1.2.2
Date: Mon, 02 Nov 2026 12:35:23 +0000
Message-ID: <582218.patch.2313c3ace06f@nixpkgs.nixlore.dev>
In-Reply-To: <582218@nixpkgs.nixlore.dev>
References: <582218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582218/commits/2313c3ace06fa1caa768f347eaf0c4f94fc93ecf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/conmon-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/conmon-rs/package.nix b/pkgs/by-name/co/conmon-rs/package.nix
index f71a1b08b1c4..6dc75dbb03bf 100644
--- a/pkgs/by-name/co/conmon-rs/package.nix
+++ b/pkgs/by-name/co/conmon-rs/package.nix
@@ -8,13 +8,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "conmon-rs";
-  version = "1.1.1";
+  version = "1.2.2";
 
   src = fetchFromGitHub {
     owner = "containers";
     repo = "conmon-rs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-nGBQXgHoDtCqOY8jZKj5j+AgbvnkY3NtJbe3SkUiXRY=";
+    hash = "sha256-o0ojciZPhfHxRtvuc4kvd6ZM6uTizzCLB1Y+VF7ngiE=";
   };
 
   nativeBuildInputs = [
@@ -23,7 +23,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   doCheck = false;
 
-  cargoHash = "sha256-n4DM7jk8kWEJfxPKno60f+umiT+uipsk8Sx0IHzRUos=";
+  cargoHash = "sha256-Q1jM0yfuQXHKoYKtYxceL/6WHGmNr0MYPfhqlPOzCR4=";
 
   meta = {
     description = "OCI container runtime monitor written in Rust";
