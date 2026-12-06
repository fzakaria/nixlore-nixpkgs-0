From: "Yifei Sun" <ysun@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colmena: 0.5.0 -> 0.6.0
Date: Sun, 06 Dec 2026 20:44:33 +0000
Message-ID: <598452.patch.2ac6bc1459ea@nixpkgs.nixlore.dev>
In-Reply-To: <598452@nixpkgs.nixlore.dev>
References: <598452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598452/commits/2ac6bc1459eabef049e4907a53dadb9b62b1b0fe
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nix-community/colmena/compare/v0.5.0...v0.6.0

Changelog: https://github.com/nix-community/colmena/releases/tag/v0.6.0
(cherry picked from commit 24745c6387a0d8f629b8c868ed64d2633c591e50)
---
 pkgs/by-name/co/colmena/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/colmena/package.nix b/pkgs/by-name/co/colmena/package.nix
index 1644abc7ca8d..ffa660bbc2a1 100644
--- a/pkgs/by-name/co/colmena/package.nix
+++ b/pkgs/by-name/co/colmena/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "colmena";
-  version = "0.5.0";
+  version = "0.6.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "nix-community";
     repo = "colmena";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-YkaWZQV/OO4ZEmin+RHZ/6qFfBah/qSSXduTQMZTNR0=";
+    hash = "sha256-KT429hW5y2MFOGTh6+TmPDo1fDxviv6v0KyKI9KWT4g=";
   };
 
-  cargoHash = "sha256-4Pwql4jz8nP9jOcppSoCEXryT9gN/ZWXFtzvcrjZYVA=";
+  cargoHash = "sha256-olaUuQmFXc/Xy+kwcwvpiV1vTyL5WfU+GTrh3yP7gv8=";
 
   buildInputs = [ nix-eval-jobs ];
   env.NIX_EVAL_JOBS = lib.getExe nix-eval-jobs;
