From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libdeltachat: 2.66.0 -> 2.67.0
Date: Mon, 02 Nov 2026 22:15:55 +0000
Message-ID: <582434.patch.bd6f64bbb44f@nixpkgs.nixlore.dev>
In-Reply-To: <582434@nixpkgs.nixlore.dev>
References: <582434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582434/commits/bd6f64bbb44f5776011afdec122e234ddc97e561
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/chatmail/core/compare/v2.66.0...v2.67.0

Changelog: https://github.com/chatmail/core/blob/v2.67.0/CHANGELOG.md
---
 pkgs/by-name/li/libdeltachat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libdeltachat/package.nix b/pkgs/by-name/li/libdeltachat/package.nix
index e73379f7eb5a..93d471947c71 100644
--- a/pkgs/by-name/li/libdeltachat/package.nix
+++ b/pkgs/by-name/li/libdeltachat/package.nix
@@ -20,13 +20,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libdeltachat";
-  version = "2.66.0";
+  version = "2.67.0";
 
   src = fetchFromGitHub {
     owner = "chatmail";
     repo = "core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uBDG2PSEl0ZOgS25dc4sh/rrebc+IG3PtYnPxmdTyrI=";
+    hash = "sha256-VCdZE47kkq96y69CwMIm2JqmD1bzyWuyrKcpCZaVXZY=";
   };
 
   patches = [
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
   cargoDeps = rustPlatform.fetchCargoVendor {
     pname = "chatmail-core";
     inherit (finalAttrs) version src;
-    hash = "sha256-+K1y65bM2oDyJxsGI2mLihywy9YxJ1eGCJJtZTShY38=";
+    hash = "sha256-N4m1C9wDvQDXtbAyiVBNUdWVhBwsYBchigVa/yrgYng=";
   };
 
   nativeBuildInputs = [
