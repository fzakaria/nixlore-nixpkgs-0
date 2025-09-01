From: "kyehn" <kyehn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tun2proxy: 0.7.6 -> 0.7.14
Date: Mon, 01 Sep 2025 10:10:38 +0000
Message-ID: <439130.patch.c00d01a32d11@nixpkgs.nixlore.dev>
In-Reply-To: <439130@nixpkgs.nixlore.dev>
References: <439130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439130/commits/c00d01a32d115a25babbf312c3526c6c7b60ca0d
X-GitHub-Login: kyehn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://diff.rs/tun2proxy/0.7.6/0.7.14

Changelog: https://github.com/tun2proxy/tun2proxy/releases/tag/v0.7.14
---
 pkgs/by-name/tu/tun2proxy/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tun2proxy/package.nix b/pkgs/by-name/tu/tun2proxy/package.nix
index 01430fabc31f..c25542d97ec7 100644
--- a/pkgs/by-name/tu/tun2proxy/package.nix
+++ b/pkgs/by-name/tu/tun2proxy/package.nix
@@ -6,15 +6,17 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "tun2proxy";
-  version = "0.7.6";
+  version = "0.7.14";
 
   src = fetchCrate {
     pname = "tun2proxy";
     inherit version;
-    hash = "sha256-hAZZ9pSoIgAb4JYhi9mGHMD4CIjnxVJU00PDsQe6OLY=";
+    hash = "sha256-rrBlCtimcQJ8487X5wxsWVk20v9UK0+0B6HRdzV5Sj0=";
   };
 
-  cargoHash = "sha256-A/hBV/koIR7gLIZVCoaRk5DI11NZ5HI+xn6qkU+fxaI=";
+  cargoHash = "sha256-73SHsJUvPTvI3kxkpNI2Go11TWyQ8/SckuQBCkWjixA=";
+
+  env.GIT_HASH = "000000000000000000000000000000000000000000000000000";
 
   meta = {
     homepage = "https://github.com/tun2proxy/tun2proxy";
