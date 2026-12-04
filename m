From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] ty: 0.0.110 -> 0.0.115
Date: Fri, 04 Dec 2026 12:26:23 +0000
Message-ID: <597478.patch.4f38b56c8426@nixpkgs.nixlore.dev>
In-Reply-To: <597478@nixpkgs.nixlore.dev>
References: <597478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597478/commits/4f38b56c84264ae7936f0c2fb4d65e83af60cbab
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- https://github.com/astral-sh/ty/releases/tag/0.0.111
- https://github.com/astral-sh/ty/releases/tag/0.0.112
- https://github.com/astral-sh/ty/releases/tag/0.0.113
- https://github.com/astral-sh/ty/releases/tag/0.0.114
- https://github.com/astral-sh/ty/releases/tag/0.0.115

Diff: https://github.com/astral-sh/ty/compare/0.0.110...0.0.115
(cherry picked from commit b8d038f212db41e4f16da4f2073418a6972b48fb)
---
 pkgs/by-name/ty/ty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
index 86c14e81d3a1..9704e8d6575e 100644
--- a/pkgs/by-name/ty/ty/package.nix
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -20,7 +20,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ty";
-  version = "0.0.110";
+  version = "0.0.115";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "ty";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-c/9FGrglGNHy4LbargEtiF1LtSFAxvHtxNmlIu1mMnY=";
+    hash = "sha256-j7gPCNWEhfZ2XS/CJ/WKuoePbEhXx1w40hIH4e+J2kQ=";
   };
 
   # For Darwin platforms, remove the integration test for file notifications,
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [ "--package=ty" ];
 
-  cargoHash = "sha256-JkbKbhBcXH+39Z9vNJT6FWDLgZ/xFLEWXPMP9pWOmEo=";
+  cargoHash = "sha256-wNzsB+XV2GZ5jeoCerDsA2Aa4zcxnPsiu6cFRJ45pyE=";
 
   nativeBuildInputs = [
     installShellFiles
