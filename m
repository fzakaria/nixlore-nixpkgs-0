From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: 3.4.1 -> 3.4.2
Date: Wed, 18 Nov 2026 20:40:07 +0000
Message-ID: <590063.patch.5f3a7dcd1231@nixpkgs.nixlore.dev>
In-Reply-To: <590063@nixpkgs.nixlore.dev>
References: <590063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590063/commits/5f3a7dcd123165de3141a4be486bfa8246886fc3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/immich-app/immich/compare/v3.4.1...v3.4.2

Changelog: https://github.com/immich-app/immich/releases/tag/v3.4.2
---
 pkgs/by-name/im/immich/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index 4dd8995bd3b1..4ec1ae5beac3 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -112,7 +112,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "immich";
-  version = "3.4.1";
+  version = "3.4.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -121,14 +121,14 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "immich-app";
     repo = "immich";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-G6GKWwmdPCq7+jpp1H/kZAHIcOOh+e5Y0k0L/xWvgA8=";
+    hash = "sha256-7/deC9JvYx9ZrILeVhUCwkyxpNhyhxvIWTGxV/2YW1c=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-tIpO5diN8bbyFFmJPwnIBjlDG5u7gIjrJnzG+xTYt58=";
+    hash = "sha256-dDGolfTZ8sa/MXsjcVEYxaBV5DRAdmMukAMDw9qvEj4=";
   };
 
   postPatch = ''
