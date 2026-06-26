From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensrc: 0.7.2 -> 0.7.3
Date: Fri, 26 Jun 2026 00:24:31 +0000
Message-ID: <535436.patch.d9a63ad88541@nixpkgs.nixlore.dev>
In-Reply-To: <535436@nixpkgs.nixlore.dev>
References: <535436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535436/commits/d9a63ad885414245fd50ee1bf9a5ab3791804de0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opensrc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/opensrc/package.nix b/pkgs/by-name/op/opensrc/package.nix
index 88ce3218d763..25a598e5cccf 100644
--- a/pkgs/by-name/op/opensrc/package.nix
+++ b/pkgs/by-name/op/opensrc/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "opensrc";
-  version = "0.7.2";
+  version = "0.7.3";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -16,11 +16,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "vercel-labs";
     repo = "opensrc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-t7QVes9MN8JsJMGtKsTUnErZDRbzGXsIOBpKJxumvFg=";
+    hash = "sha256-qRKbb2CA5omhFrxtKiEHEX4eH2ayvY8VZ/hH5Uckm8A=";
   };
   sourceRoot = "${finalAttrs.src.name}/packages/opensrc/cli";
 
-  cargoHash = "sha256-ol4MoeOqKtmVhdljp/264/vNoRsPPJHY6rsmuaohT/E=";
+  cargoHash = "sha256-ewGecSgnMkZTNyJuVWZ/195BTVv2L2QIZ7jRUtnD8jY=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
