From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] immich: 3.3.5 -> 3.3.6
Date: Thu, 05 Nov 2026 08:13:09 +0000
Message-ID: <583510.patch.c5075aa5b6f6@nixpkgs.nixlore.dev>
In-Reply-To: <583510@nixpkgs.nixlore.dev>
References: <583510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583510/commits/c5075aa5b6f6c5e02cf4ab76db542a0b65a39fb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/immich-app/immich/compare/v3.3.5...v3.3.6

Changelog: https://github.com/immich-app/immich/releases/tag/v3.3.6
---
 pkgs/by-name/im/immich/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 9e311cd6fa72..698f0dc28898 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -112,7 +112,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "immich";
-  version = "3.3.5";
+  version = "3.3.6";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "immich-app";
     repo = "immich";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QIp6i+6Hz4ZfXkbdBzK63cNp2OkkOdeWDwkrSiVHUcc=";
+    hash = "sha256-SI2iucNKHU19db62KLYn8+JRf8DaqO7BDMapDv0cXwg=";
   };
 
   pnpmDeps = fetchPnpmDeps {
