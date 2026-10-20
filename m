From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] demucs-rs: 0.3.4 -> 0.3.5
Date: Tue, 20 Oct 2026 05:48:55 +0000
Message-ID: <576251.patch.9e7c14fa6eb5@nixpkgs.nixlore.dev>
In-Reply-To: <576251@nixpkgs.nixlore.dev>
References: <576251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576251/commits/9e7c14fa6eb53c7b9ee1389e30332f9b837be821
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/demucs-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/demucs-rs/package.nix b/pkgs/by-name/de/demucs-rs/package.nix
index c6021386813b..6394efe269b9 100644
--- a/pkgs/by-name/de/demucs-rs/package.nix
+++ b/pkgs/by-name/de/demucs-rs/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "demucs-rs";
-  version = "0.3.4";
+  version = "0.3.5";
 
   src = fetchFromGitHub {
     owner = "nikhilunni";
     repo = "demucs-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IidfPS+/T8aJoW30gdnKhhsgluMt+h9RllAXH9Yrq1g=";
+    hash = "sha256-M3Lujw2c6dkvjH8kzE1WbWHPCeFaomUlLqFcWA1mLY0=";
   };
 
-  cargoHash = "sha256-xngHyenlB3sMqzJHNk9utk4TNhdt+awutDuP1JzhhBA=";
+  cargoHash = "sha256-M0p/RzWjVSSWgSeWYrF5pRuoJRw5XNpj3vnLWLTjlDo=";
 
   # Only build the CLI crate, not the DAW plugin or WASM targets
   buildAndTestSubdir = "demucs-cli";
