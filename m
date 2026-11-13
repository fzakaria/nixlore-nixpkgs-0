From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ccusage: 20.0.48 -> 20.0.50
Date: Fri, 13 Nov 2026 09:25:47 +0000
Message-ID: <587574.patch.269d68cc5e4e@nixpkgs.nixlore.dev>
In-Reply-To: <587574@nixpkgs.nixlore.dev>
References: <587574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587574/commits/269d68cc5e4ea8abaa72f206e969a66570fce24b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cc/ccusage/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cc/ccusage/package.nix b/pkgs/by-name/cc/ccusage/package.nix
index 7c626e0a533e..e7900284f630 100644
--- a/pkgs/by-name/cc/ccusage/package.nix
+++ b/pkgs/by-name/cc/ccusage/package.nix
@@ -25,8 +25,8 @@ let
   #
   # Both values below are kept in sync with the package version by
   # passthru.updateScript — do not edit them by hand.
-  litellmPricingUrl = "https://raw.githubusercontent.com/BerriAI/litellm/1046716b6d3d45f30d5efad42becbd440d6187ee/model_prices_and_context_window.json";
-  litellmPricingHash = "sha256-j4Bg2M56QMkbmVx01qJ2V1Q9SePBxTQw2r1VbyRDksY=";
+  litellmPricingUrl = "https://raw.githubusercontent.com/BerriAI/litellm/20d53f2951c79bb9164af9032588c8b0a561727b/model_prices_and_context_window.json";
+  litellmPricingHash = "sha256-dpiVrPsVyEacsLCStpazgGIax+OX6COUjS1GmxYQ1/g=";
   litellmPricing = fetchurl {
     url = litellmPricingUrl;
     hash = litellmPricingHash;
@@ -34,20 +34,20 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ccusage";
-  version = "20.0.48";
+  version = "20.0.50";
 
   src = fetchFromGitHub {
     owner = "ccusage";
     repo = "ccusage";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1Y8BoZqMvmBgRVYkT+faOivrSnvgqEu7Bx4KLrxilbY=";
+    hash = "sha256-iG8GD+cbW9oJ7LafE71Zl1IraV671y7urmyaE3DOKJ0=";
   };
 
   # The Cargo workspace lives in rust/, not at the repo root.
   cargoRoot = "rust";
   buildAndTestSubdir = "rust";
 
-  cargoHash = "sha256-B8dMFKe9lqXAlppHA7RldnzCh8vK/782MBZrLW7PPO4=";
+  cargoHash = "sha256-Up1GTEB76jb98wqbrwiQ2NJaKjGV2Smdm7QE8JTekVI=";
 
   __structuredAttrs = true;
 
