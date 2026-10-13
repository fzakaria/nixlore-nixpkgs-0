From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxide-rs: 0.18.0+2026073100.0.0 -> 0.19.0+2026091500.0.0
Date: Tue, 13 Oct 2026 20:43:23 +0000
Message-ID: <573762.patch.93632ac89d53@nixpkgs.nixlore.dev>
In-Reply-To: <573762@nixpkgs.nixlore.dev>
References: <573762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573762/commits/93632ac89d53e881aaa4db578a5f64784bccc289
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxide-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/oxide-rs/package.nix b/pkgs/by-name/ox/oxide-rs/package.nix
index 0d6a4d60bcfc..7fc4c1343bbc 100644
--- a/pkgs/by-name/ox/oxide-rs/package.nix
+++ b/pkgs/by-name/ox/oxide-rs/package.nix
@@ -12,13 +12,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxide-rs";
-  version = "0.18.0+2026073100.0.0";
+  version = "0.19.0+2026091500.0.0";
 
   src = fetchFromGitHub {
     owner = "oxidecomputer";
     repo = "oxide.rs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-zFLWqZGICGZSDFFA0Twzhoz0TXGH188OvNFxmHtpVl8=";
+    hash = "sha256-N1qy++YPTmYTo4YFW7WXxdVdk58/CUkguANwNKO6Kd4=";
   };
 
   patches = [
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=test_cmd_auth_debug_logging"
   ];
 
-  cargoHash = "sha256-c1tTTdbj8QFfgT0gco8WAMSGZl0iHly7ykCuAlt5sfc=";
+  cargoHash = "sha256-ZalQT5ItKnXRArwgf7Znoy6tDwmvlI9JJ4YukSWUDyE=";
 
   cargoBuildFlags = [
     "--package=oxide-cli"
