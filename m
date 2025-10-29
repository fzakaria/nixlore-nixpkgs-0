From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coc-{diagnostic,spell-checker}: Remove update script
Date: Wed, 29 Oct 2025 16:25:50 +0000
Message-ID: <456769.patch.fd200bdc9076@nixpkgs.nixlore.dev>
In-Reply-To: <456769@nixpkgs.nixlore.dev>
References: <456769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456769/commits/fd200bdc9076a5150243d67e343f7f8fec3d5e3a
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Need to be bumped manually, but also haven't gotten updates in years, so
not worried about these.
---
 pkgs/by-name/co/coc-diagnostic/package.nix    | 3 ---
 pkgs/by-name/co/coc-spell-checker/package.nix | 3 ---
 2 files changed, 6 deletions(-)

diff --git a/pkgs/by-name/co/coc-diagnostic/package.nix b/pkgs/by-name/co/coc-diagnostic/package.nix
index f34b3287e046..8a8c8d1bc30a 100644
--- a/pkgs/by-name/co/coc-diagnostic/package.nix
+++ b/pkgs/by-name/co/coc-diagnostic/package.nix
@@ -7,7 +7,6 @@
   yarnBuildHook,
   nodejs,
   npmHooks,
-  nix-update-script,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "coc-diagnostic";
@@ -38,8 +37,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     unlink $out/lib/node_modules/coc-diagnostic/node_modules/.bin/node-which
   '';
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Diagnostic-languageserver extension for coc.nvim";
     homepage = "https://github.com/iamcco/coc-diagnostic";
diff --git a/pkgs/by-name/co/coc-spell-checker/package.nix b/pkgs/by-name/co/coc-spell-checker/package.nix
index 9ef1edc43bae..afb716ce7d1c 100644
--- a/pkgs/by-name/co/coc-spell-checker/package.nix
+++ b/pkgs/by-name/co/coc-spell-checker/package.nix
@@ -7,7 +7,6 @@
   yarnBuildHook,
   yarnInstallHook,
   nodejs,
-  nix-update-script,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "coc-spell-checker";
@@ -35,8 +34,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   NODE_OPTIONS = "--openssl-legacy-provider";
 
-  passthru.updateScript = nix-update-script { };
-
   meta = {
     description = "Basic spell checker that works well with camelCase code for (Neo)vim";
     homepage = "https://github.com/iamcco/coc-spell-checker";
