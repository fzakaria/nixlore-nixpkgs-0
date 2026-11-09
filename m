From: "stefan" <stefan.r.boca@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] topcoat-cli: 0.11.0 -> 0.12.0
Date: Mon, 09 Nov 2026 19:25:07 +0000
Message-ID: <585656.patch.2aff34aefd76@nixpkgs.nixlore.dev>
In-Reply-To: <585656@nixpkgs.nixlore.dev>
References: <585656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585656/commits/2aff34aefd76b48171c9324aa06377d111309d4f
X-GitHub-Login: stefanboca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/tokio-rs/topcoat/releases/tag/v0.12.0
---
 pkgs/by-name/to/topcoat-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/topcoat-cli/package.nix b/pkgs/by-name/to/topcoat-cli/package.nix
index 2a1dbb0f0631..9a3537637474 100644
--- a/pkgs/by-name/to/topcoat-cli/package.nix
+++ b/pkgs/by-name/to/topcoat-cli/package.nix
@@ -8,7 +8,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "topcoat-cli";
-  version = "0.11.0";
+  version = "0.12.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tokio-rs";
     repo = "topcoat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4zyzziMw1VNG333QwBos9hAQqeNRB4zUSqbQe23F3MU=";
+    hash = "sha256-1hdoCBRelS6FZV5qv/zYV64MpovCeAK1G/XezVFFfqs=";
   };
 
-  cargoHash = "sha256-ALeX5Sr3w7TRWiwx28hFbwc8feLn27T6X8Wlo8QYj6Q=";
+  cargoHash = "sha256-Dew2dgqeAOmnf0TkwRMMrdWuSS8o2KU05bb9O07C45E=";
 
   cargoBuildFlags = [
     "-p"
