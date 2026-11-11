From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rs-reticulum: 1.3.0 -> 1.4.0
Date: Wed, 11 Nov 2026 21:01:36 +0000
Message-ID: <586906.patch.186c63c8a930@nixpkgs.nixlore.dev>
In-Reply-To: <586906@nixpkgs.nixlore.dev>
References: <586906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586906/commits/186c63c8a930faedd729d21eddb9a2c900866ecc
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ratspeak/rsReticulum/compare/v1.3.0...v1.4.0

Changelog: https://github.com/ratspeak/rsReticulum/releases/tag/v1.4.0
---
 pkgs/by-name/rs/rs-reticulum/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rs/rs-reticulum/package.nix b/pkgs/by-name/rs/rs-reticulum/package.nix
index 7b422895e0e5..104f2d2924de 100644
--- a/pkgs/by-name/rs/rs-reticulum/package.nix
+++ b/pkgs/by-name/rs/rs-reticulum/package.nix
@@ -13,17 +13,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rs-reticulum";
-  version = "1.3.0";
+  version = "1.4.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ratspeak";
     repo = "rsReticulum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EnmM9H6Ag6xUhROTBV5XUOE6jRF50g+nfw8/p1e59pY=";
+    hash = "sha256-EtSgR/UkAaPxn7L72XaWq0Q9L6c/CzUz5UB3WrMJM38=";
   };
 
-  cargoHash = "sha256-0xSFr02hvrPoUZ6ZPH0q8R+VWliKmWlVWBIKYqGhxcE=";
+  cargoHash = "sha256-e6VvDbtm7bHo/YBurInp5safMcjLClkPDyPgbdCeTiE=";
 
   nativeBuildInputs = [
     pkg-config
@@ -55,7 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/ratspeak/rsReticulum/releases/tag/${finalAttrs.src.tag}";
     description = "Rust implementation of the Reticulum networking stack";
     homepage = "https://github.com/ratspeak/rsReticulum";
-    license = lib.licenses.agpl3Only;
+    license = lib.licenses.reticulum;
     maintainers = with lib.maintainers; [ drupol ];
   };
 })
