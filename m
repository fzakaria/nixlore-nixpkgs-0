From: "4evy" <git@evy.pink>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] brush: 0.4.0 -> 0.5.0
Date: Fri, 27 Nov 2026 11:37:47 +0000
Message-ID: <594067.patch.2094d03ab6b0@nixpkgs.nixlore.dev>
In-Reply-To: <594067@nixpkgs.nixlore.dev>
References: <594067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594067/commits/2094d03ab6b006c9302d91790502e4459cd48962
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/reubeno/brush/releases/tag/brush-shell-v0.5.0
Diff: https://github.com/reubeno/brush/compare/brush-shell-v0.4.0...brush-shell-v0.5.0
(cherry picked from commit 9494c7ba40ee23d721c15d754d150056424a403e)
---
 pkgs/by-name/br/brush/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/br/brush/package.nix b/pkgs/by-name/br/brush/package.nix
index ff9a4ccf2326..265cbd60d150 100644
--- a/pkgs/by-name/br/brush/package.nix
+++ b/pkgs/by-name/br/brush/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "brush";
-  version = "0.4.0";
+  version = "0.5.0";
 
   src = fetchFromGitHub {
     owner = "reubeno";
     repo = "brush";
     tag = "brush-shell-v${finalAttrs.version}";
-    hash = "sha256-zG6ho/QECzLC/evOUdo9mYXoh4xA2PF+BQvnCsLZiNg=";
+    hash = "sha256-Tse+X4b6rIDRtuOTszoZv4GbOJtK5VBNpRg2IBQtPq4=";
   };
 
-  cargoHash = "sha256-NSvlLiLp0kdnWNUSIateGkscL5as+b00d54CP3sEakI=";
+  cargoHash = "sha256-Alp3lXnUEteqYxq/8LXI6RPfpBiC8kfTeOufSFkAYF8=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
