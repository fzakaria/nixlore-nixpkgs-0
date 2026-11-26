From: "suorcd" <github@bobot.lol>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] angie: 1.12.5 -> 1.12.6
Date: Thu, 26 Nov 2026 22:04:12 +0000
Message-ID: <593881.patch.c426c07bf26f@nixpkgs.nixlore.dev>
In-Reply-To: <593881@nixpkgs.nixlore.dev>
References: <593881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593881/commits/c426c07bf26f7bcb44b4c14852c8e9445127e3ca
X-GitHub-Login: suorcd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Hermes Agent (deepseek-v4.1-flash)
---
 pkgs/servers/http/angie/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/http/angie/default.nix b/pkgs/servers/http/angie/default.nix
index f578ac17d3d6..861a6e6b3aaf 100644
--- a/pkgs/servers/http/angie/default.nix
+++ b/pkgs/servers/http/angie/default.nix
@@ -9,11 +9,11 @@
 
 callPackage ../nginx/generic.nix args rec {
   pname = "angie";
-  version = "1.12.5";
+  version = "1.12.6";
 
   src = fetchurl {
     url = "https://download.angie.software/files/angie-${version}.tar.gz";
-    hash = "sha256-CTDlaHGYRuyeY7DeBnO7kC5m+3Z55Kxt5JXCf158n5k=";
+    hash = "sha256-blh1qeQlEZ8mSZh27BARX9hNLmMvQh4pnbAULDHWsV4=";
   };
 
   configureFlags = lib.optionals withAcme [
