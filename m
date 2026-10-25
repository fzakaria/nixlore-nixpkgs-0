From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] oxide-rs: 0.19.0+2026091500.0.0 -> 0.19.1+2026091500.0.0
Date: Sun, 25 Oct 2026 15:00:37 +0000
Message-ID: <578840.patch.7753c26af88b@nixpkgs.nixlore.dev>
In-Reply-To: <578840@nixpkgs.nixlore.dev>
References: <578840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578840/commits/7753c26af88b0fb6b8aef63ddb3d4a3c095d6ef1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ox/oxide-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ox/oxide-rs/package.nix b/pkgs/by-name/ox/oxide-rs/package.nix
index 7fc4c1343bbc..d27ce456b66a 100644
--- a/pkgs/by-name/ox/oxide-rs/package.nix
+++ b/pkgs/by-name/ox/oxide-rs/package.nix
@@ -12,13 +12,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "oxide-rs";
-  version = "0.19.0+2026091500.0.0";
+  version = "0.19.1+2026091500.0.0";
 
   src = fetchFromGitHub {
     owner = "oxidecomputer";
     repo = "oxide.rs";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-N1qy++YPTmYTo4YFW7WXxdVdk58/CUkguANwNKO6Kd4=";
+    hash = "sha256-tyuXXwho4x4VRiKmXGezRFCqPEukZSw+TgwBxDFDqOc=";
   };
 
   patches = [
@@ -41,7 +41,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=test_cmd_auth_debug_logging"
   ];
 
-  cargoHash = "sha256-ZalQT5ItKnXRArwgf7Znoy6tDwmvlI9JJ4YukSWUDyE=";
+  cargoHash = "sha256-efvEKXKdbIJbv3oOj/emkDRcrSFHlYh1oqMF0RROlfg=";
 
   cargoBuildFlags = [
     "--package=oxide-cli"
