From: "Henry" <cootshk@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lux-lua: add perl to nativeBuildInputs
Date: Fri, 29 Aug 2025 03:31:00 +0000
Message-ID: <438110.patch.74c23cd4f2a0@nixpkgs.nixlore.dev>
In-Reply-To: <438110@nixpkgs.nixlore.dev>
References: <438110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438110/commits/74c23cd4f2a0a00ebd36ada4540e2fcc76e2186a
X-GitHub-Login: cootshk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream commit: https://github.com/nvim-neorocks/lux/commit/32603c7b7488c61e0682be906bdfefdba359706b#diff-0f31c68216d617b465827b69d5b5cd4c2c0c4489008cd14ee0e88b9887d15295R44
---
 pkgs/development/lua-modules/lux-lua.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/lua-modules/lux-lua.nix b/pkgs/development/lua-modules/lux-lua.nix
index ec9b6a49f518..1759e6672597 100644
--- a/pkgs/development/lua-modules/lux-lua.nix
+++ b/pkgs/development/lua-modules/lux-lua.nix
@@ -9,6 +9,7 @@
   lux-cli,
   nix,
   openssl,
+  perl,
   pkg-config,
   rustPlatform,
 }:
@@ -31,6 +32,7 @@ rustPlatform.buildRustPackage rec {
   cargoHash = lux-cli.cargoHash;
 
   nativeBuildInputs = [
+    perl
     pkg-config
   ];
 
