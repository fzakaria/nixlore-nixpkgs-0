From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clash-rs: 0.10.11 -> 0.10.12
Date: Sat, 21 Nov 2026 18:09:28 +0000
Message-ID: <591397.patch.a11aaa4b1764@nixpkgs.nixlore.dev>
In-Reply-To: <591397@nixpkgs.nixlore.dev>
References: <591397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591397/commits/a11aaa4b176466b8c47bf8d1187f66d82ac7a953
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/clash-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cl/clash-rs/package.nix b/pkgs/by-name/cl/clash-rs/package.nix
index 9811825ea94f..09cd431459c7 100644
--- a/pkgs/by-name/cl/clash-rs/package.nix
+++ b/pkgs/by-name/cl/clash-rs/package.nix
@@ -16,13 +16,13 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "clash-rs";
-  version = "0.10.11";
+  version = "0.10.12";
 
   src = fetchFromGitHub {
     owner = "Watfaq-legacy";
     repo = "clash-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kGJ06U4Z7CETt0BI9JswEzYEPnSbt4oQH/n13anfvSc=";
+    hash = "sha256-P/4cQMeqqGm2uLsd2cCdXMBFR2OXb/DwESUc9yuGTJQ=";
   };
 
   patches = [
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ./skip-npm-ci.patch
   ];
 
-  cargoHash = "sha256-adYPPjMaA4RmcbKm3PyPn3mO7zgfiVx1w3E3tRzACs4=";
+  cargoHash = "sha256-gjrFMslfS6tNca/AADhArYnPIEam6vkcdBWKVdE5b6I=";
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
