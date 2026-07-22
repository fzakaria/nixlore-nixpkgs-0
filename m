From: "Arthur Gautier" <arthur.gautier@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-readme: transfer maintainership
Date: Wed, 22 Jul 2026 18:26:29 +0000
Message-ID: <544633.patch.4898a4107d78@nixpkgs.nixlore.dev>
In-Reply-To: <544633@nixpkgs.nixlore.dev>
References: <544633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544633/commits/4898a4107d78433826566e927dfc7fb18481ec50
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sshine is upstream maintainer of cargo-readme, I'm happy to pass the baton over.
---
 pkgs/by-name/ca/cargo-readme/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ca/cargo-readme/package.nix b/pkgs/by-name/ca/cargo-readme/package.nix
index afa1575584df..902158b60907 100644
--- a/pkgs/by-name/ca/cargo-readme/package.nix
+++ b/pkgs/by-name/ca/cargo-readme/package.nix
@@ -32,7 +32,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
     ];
     maintainers = with lib.maintainers; [
-      baloo
       matthiasbeyer
       sshine
     ];
