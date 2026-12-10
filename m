From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rsign2: 0.6.7 -> 0.7.0
Date: Thu, 10 Dec 2026 17:27:20 +0000
Message-ID: <600432.patch.62a613be7aa5@nixpkgs.nixlore.dev>
In-Reply-To: <600432@nixpkgs.nixlore.dev>
References: <600432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600432/commits/62a613be7aa5ffef5aeb6b1452c0f6ee3f3dfb6e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsign2/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rs/rsign2/package.nix b/pkgs/by-name/rs/rsign2/package.nix
index d8591553c22d..ec04b7a32450 100644
--- a/pkgs/by-name/rs/rsign2/package.nix
+++ b/pkgs/by-name/rs/rsign2/package.nix
@@ -6,14 +6,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rsign2";
-  version = "0.6.7";
+  version = "0.7.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-wqIckE3yG99kaycpwYSEIH2m/reZMfoDKN26jDTH3u4=";
+    hash = "sha256-V7pe4LaitTfQhdBW7OZxK3IRtsc/H2q4DR3yhQLKd+0=";
   };
 
-  cargoHash = "sha256-llZiklXfBrBLnB3Y+HDiAi1g7QzARaeun/q/wPAwLp4=";
+  cargoHash = "sha256-CYbWYjzdg87IoaH1HSC7xMgT6UkREa4jdfDzht7KG+k=";
 
   meta = {
     description = "Command-line tool to sign files and verify signatures";
