From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] genealogos-api: 1.0.0 -> 1.1.0
Date: Wed, 20 May 2026 19:40:26 +0000
Message-ID: <522348.patch.dacaa577fecb@nixpkgs.nixlore.dev>
In-Reply-To: <522348@nixpkgs.nixlore.dev>
References: <522348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522348/commits/dacaa577fecbee1a88fa3e0cd6e962027c5cea8c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/genealogos-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/genealogos-cli/package.nix b/pkgs/by-name/ge/genealogos-cli/package.nix
index c64d04e10d1f..d60fd9077c29 100644
--- a/pkgs/by-name/ge/genealogos-cli/package.nix
+++ b/pkgs/by-name/ge/genealogos-cli/package.nix
@@ -10,13 +10,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "genealogos-${crate}";
-  version = "1.0.0";
+  version = "1.1.0";
 
   src = fetchFromGitHub {
     owner = "tweag";
     repo = "genealogos";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-EQrKInsrqlpjySX6duylo++2qwglB3EqGfLFJucOQM8=";
+    hash = "sha256-7DD3anpFpQD4RMOUyuJZtbSi/U4Kb78v0FnfwUEFTOU=";
     # Genealogos' fixture tests contain valid nix store paths, and are thus incompatible with a fixed-output-derivation.
     # To avoid this, we just remove the tests
     postFetch = ''
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
   };
 
-  cargoHash = "sha256-R3HQXPpTtqgXfc7nLNdJp5zUMEpfccKWOQtS5Y786Jc=";
+  cargoHash = "sha256-VPtj26ShMERqCMCKT6dTNp4rwQDqFVP8zO0rUSeqgrQ=";
 
   cargoBuildFlags = [
     "-p"
