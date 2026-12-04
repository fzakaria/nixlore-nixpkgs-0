From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ty: 0.0.115 -> 1.1.0
Date: Fri, 04 Dec 2026 12:26:24 +0000
Message-ID: <597478.patch.4d092e75dcdd@nixpkgs.nixlore.dev>
In-Reply-To: <597478@nixpkgs.nixlore.dev>
References: <597478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597478/commits/4d092e75dcdd6992e921c0c8f25ab7f33c66b5a0
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
- https://github.com/astral-sh/ty/releases/tag/1.0.0
- https://github.com/astral-sh/ty/releases/tag/1.1.0

Diff: https://github.com/astral-sh/ty/compare/0.0.115...1.1.0
(cherry picked from commit 62cd32b79b19041bd8b070a3bcb65d0b7d176f23)
---
 pkgs/by-name/ty/ty/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/ty/package.nix b/pkgs/by-name/ty/ty/package.nix
index 9704e8d6575e..5f8ff401fd63 100644
--- a/pkgs/by-name/ty/ty/package.nix
+++ b/pkgs/by-name/ty/ty/package.nix
@@ -20,7 +20,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ty";
-  version = "0.0.115";
+  version = "1.1.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -28,7 +28,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     repo = "ty";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-j7gPCNWEhfZ2XS/CJ/WKuoePbEhXx1w40hIH4e+J2kQ=";
+    hash = "sha256-gbk9L2bvBK9/XxK3FObkxdYEMnkgEiHpekMAP/m+nkA=";
   };
 
   # For Darwin platforms, remove the integration test for file notifications,
@@ -42,7 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFlags = [ "--package=ty" ];
 
-  cargoHash = "sha256-wNzsB+XV2GZ5jeoCerDsA2Aa4zcxnPsiu6cFRJ45pyE=";
+  cargoHash = "sha256-gYEI9id7NhrMcPfYJgnGngM+U3cbpIqdiU6AiOgtgFg=";
 
   nativeBuildInputs = [
     installShellFiles
