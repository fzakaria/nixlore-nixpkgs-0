From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich: 3.3.1 -> 3.3.3
Date: Wed, 14 Oct 2026 18:56:55 +0000
Message-ID: <574099.patch.f9be1dc0df45@nixpkgs.nixlore.dev>
In-Reply-To: <574099@nixpkgs.nixlore.dev>
References: <574099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574099/commits/f9be1dc0df45e39c8e7ad79d9074a35f50d9b121
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/immich-app/immich/compare/v3.3.1...v3.3.3

Changelog: https://github.com/immich-app/immich/releases/tag/v3.3.3
---
 pkgs/by-name/im/immich/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/immich/package.nix b/pkgs/by-name/im/immich/package.nix
index c500997b1797..9d770a5c8b2f 100644
--- a/pkgs/by-name/im/immich/package.nix
+++ b/pkgs/by-name/im/immich/package.nix
@@ -112,7 +112,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "immich";
-  version = "3.3.1";
+  version = "3.3.3";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -121,7 +121,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "immich-app";
     repo = "immich";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-DvuOqejdqIKaNCViUUmvNK77WqyeG01ui68NykUiEN8=";
+    hash = "sha256-GVQgmXpTJ6Aj6LgR7NgsYAQgzY4RZTDZp4dafD4OG5A=";
   };
 
   pnpmDeps = fetchPnpmDeps {
