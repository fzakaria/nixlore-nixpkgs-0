From: "Marcel" <me@m4rc3l.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rustfs: 1.0.1 -> 1.0.2
Date: Fri, 16 Oct 2026 21:56:12 +0000
Message-ID: <575003.patch.b531954cf50a@nixpkgs.nixlore.dev>
In-Reply-To: <575003@nixpkgs.nixlore.dev>
References: <575003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575003/commits/b531954cf50abdd1fe7ad2847eb92fc6f62256d9
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rustfs/rustfs/compare/1.0.1...1.0.2

Changelog: https://github.com/rustfs/rustfs/releases/tag/1.0.2
---
 pkgs/by-name/ru/rustfs/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ru/rustfs/package.nix b/pkgs/by-name/ru/rustfs/package.nix
index 7ed043444173..9fba498eddcc 100644
--- a/pkgs/by-name/ru/rustfs/package.nix
+++ b/pkgs/by-name/ru/rustfs/package.nix
@@ -19,7 +19,7 @@ let
 
   console = stdenv.mkDerivation (finalAttrs: {
     pname = "rustfs-console";
-    version = "0.1.34";
+    version = "0.1.36";
     __structuredAttrs = true;
     __darwinAllowLocalNetworking = true;
 
@@ -27,14 +27,14 @@ let
       owner = "rustfs";
       repo = "console";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-YAgdW8X3ioChFuGvP0zwwy3oHacWEcK85URu4TMBznM=";
+      hash = "sha256-Xb29Rgz+WoD6bc1QgaRVs8x6/LYT4gaYftdnUuFbHVI=";
     };
 
     pnpmDeps = fetchPnpmDeps {
       inherit (finalAttrs) pname version src;
       inherit pnpm;
       fetcherVersion = 4;
-      hash = "sha256-wfaUMWTa8eFkzY/wCD5o7+G2OiSTWCqm+py3sgqDI04=";
+      hash = "sha256-tWeemxHBvWEWKECIAYzlw0MaKpkjXTTodj9Rgf8U28s=";
     };
 
     nativeBuildInputs = [
@@ -56,14 +56,14 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rustfs";
-  version = "1.0.1";
+  version = "1.0.2";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "rustfs";
     repo = "rustfs";
     tag = finalAttrs.version;
-    hash = "sha256-SwtNCAYW+SVUrwwQYxsl5/jMpqcuKZZ+5/qbwntTgjo=";
+    hash = "sha256-JXqC7Zuz7O8WSU6jstbucPo3qUUq9Srq3wBYOEWR/T0=";
   };
 
   postPatch = ''
@@ -71,7 +71,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     cp -rL ${finalAttrs.console} ./rustfs/static
   '';
 
-  cargoHash = "sha256-yWCc5UUbkKI6+HC1qu0rGdw8VLLfm4kwNY9lzOKnKMk=";
+  cargoHash = "sha256-bDpk2Noge2rXTOjBSDEZFFn6yFFmm8kBzmjrBC5qIeA=";
 
   nativeBuildInputs = [
     protobuf
