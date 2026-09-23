From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] guacamole-server: 1.6.0-unstable-2025-06-29 -> 1.6.0-unstable-2026-08-16
Date: Wed, 23 Sep 2026 07:02:24 +0000
Message-ID: <566094.patch.ee3cffdbb7e3@nixpkgs.nixlore.dev>
In-Reply-To: <566094@nixpkgs.nixlore.dev>
References: <566094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566094/commits/ee3cffdbb7e3d4bad12c32a6b6ff94e8700ec23e
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build w/ glibc-2.44.

Failing Hydra build: https://hydra.nixos.org/build/344150990
---
 pkgs/by-name/gu/guacamole-server/package.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gu/guacamole-server/package.nix b/pkgs/by-name/gu/guacamole-server/package.nix
index c79a68bdc5f7..89634c3bc25a 100644
--- a/pkgs/by-name/gu/guacamole-server/package.nix
+++ b/pkgs/by-name/gu/guacamole-server/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch2,
   pkg-config,
   autoPatchelfHook,
   autoreconfHook,
@@ -28,13 +27,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "guacamole-server";
-  version = "1.6.0-unstable-2025-06-29";
+  version = "1.6.0-unstable-2026-08-16";
 
   src = fetchFromGitHub {
     owner = "apache";
     repo = "guacamole-server";
-    rev = "f3f5b9d76649ccc24f551cb166c81078f4b5e236";
-    hash = "sha256-OjTwAQzKUuXfwZXLsL9XjrJc/0be38CmAGG+CoCeNwk=";
+    rev = "d3b7828977c63a5b197158d6cbbdaf1846b579fb";
+    hash = "sha256-sxZLzF6m35EtfLRHb1+aqR3RF+piOuvPT9w9Hs3cor0=";
   };
 
   env.NIX_CFLAGS_COMPILE = toString [
