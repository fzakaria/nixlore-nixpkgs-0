From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libheif: 1.23.2 -> 1.23.3
Date: Sun, 06 Sep 2026 05:53:59 +0000
Message-ID: <560430.patch.aeb57d9ef27d@nixpkgs.nixlore.dev>
In-Reply-To: <560430@nixpkgs.nixlore.dev>
References: <560430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560430/commits/aeb57d9ef27dcb25067a7a330a9c768ccb3bea43
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/strukturag/libheif/releases/tag/v1.23.3
diff: https://github.com/strukturag/libheif/compare/v1.23.2...v1.23.3

Fixes: GHSA-x8r2-mggj-j6wr, GHSA-8fmq-r4pf-7m57, GHSA-w7mc-p8jc-p853,
GHSA-4jqm-2x34-6f6r, GHSA-hh47-fhqr-cj2r, GHSA-4h82-g446-83fm,
GHSA-9rj8-5mp5-26c9, GHSA-gh5q-69gg-c964, GHSA-mw6f-29j3-76f4,
GHSA-8857-r8x5-7499

(cherry picked from commit e31c68e773e3a212af244942c81c26408a572bf5)
---
 pkgs/by-name/li/libheif/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libheif/package.nix b/pkgs/by-name/li/libheif/package.nix
index d2ad22f93e1c..edee50ffcab4 100644
--- a/pkgs/by-name/li/libheif/package.nix
+++ b/pkgs/by-name/li/libheif/package.nix
@@ -24,7 +24,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libheif";
-  version = "1.23.2";
+  version = "1.23.3";
 
   outputs = [
     "bin"
@@ -38,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "strukturag";
     repo = "libheif";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-fqz2BfdcnnR5tylKcxM1xESoTRh5WgqvgdsBLJcnySU=";
+    hash = "sha256-cFEEauwgMekd4/xUpyPGqpJh82W4LRyl6PdMvOFWoLA=";
   };
 
   nativeBuildInputs = [
