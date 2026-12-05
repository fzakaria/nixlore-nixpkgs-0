From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] browser-sync: unpin nodejs version
Date: Sat, 05 Dec 2026 16:37:16 +0000
Message-ID: <598010.patch.083a48d8f0e6@nixpkgs.nixlore.dev>
In-Reply-To: <598010@nixpkgs.nixlore.dev>
References: <598010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598010/commits/083a48d8f0e6a6f84e60633428226bd6c2cf0c75
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/browser-sync/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/br/browser-sync/package.nix b/pkgs/by-name/br/browser-sync/package.nix
index 084c771d4eec..f5b6e2c84076 100644
--- a/pkgs/by-name/br/browser-sync/package.nix
+++ b/pkgs/by-name/br/browser-sync/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  nodejs_22,
   buildNpmPackage,
   fetchFromGitHub,
 }:
@@ -22,8 +21,6 @@ buildNpmPackage (finalAttrs: {
 
   sourceRoot = "source/packages/browser-sync";
 
-  nodejs = nodejs_22;
-
   npmDepsHash = "sha256-32IgL7kXCW1KwQhrb402Rqse5+ggo9K/fhxcp8pbwRc=";
 
   meta = {
