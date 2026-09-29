From: "Gavin John" <gavinnjohn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] shairport-sync: add __structuredAttrs
Date: Tue, 29 Sep 2026 03:02:43 +0000
Message-ID: <568092.patch.af6bd574d7e6@nixpkgs.nixlore.dev>
In-Reply-To: <568092@nixpkgs.nixlore.dev>
References: <568092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568092/commits/af6bd574d7e69804e4a8d0b5aa67b66ba4801a5d
X-GitHub-Login: Pandapip1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8573e6c914efb41de2cc223aecf99dcfbe2a5c9)
---
 pkgs/by-name/sh/shairport-sync/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/sh/shairport-sync/package.nix b/pkgs/by-name/sh/shairport-sync/package.nix
index 5ab0ef84481b..39b3272381b9 100644
--- a/pkgs/by-name/sh/shairport-sync/package.nix
+++ b/pkgs/by-name/sh/shairport-sync/package.nix
@@ -138,6 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
   ++ optional enableAirplay2 "--with-airplay-2";
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   passthru.updateScript = nix-update-script {
     # ignore -dev tagged releases
