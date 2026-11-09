From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tyrolienne: 1.2.4 -> 1.2.5
Date: Mon, 09 Nov 2026 22:29:17 +0000
Message-ID: <585739.patch.6c25088c7b5b@nixpkgs.nixlore.dev>
In-Reply-To: <585739@nixpkgs.nixlore.dev>
References: <585739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585739/commits/6c25088c7b5bea0c5fa7454d4acd1b9e6fcd9fcb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0d5ae489bf6f148d67c669765762126521ee89af)
---
 pkgs/by-name/ty/tyrolienne/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/tyrolienne/package.nix b/pkgs/by-name/ty/tyrolienne/package.nix
index 51833820ca66..ab6043bfbda5 100644
--- a/pkgs/by-name/ty/tyrolienne/package.nix
+++ b/pkgs/by-name/ty/tyrolienne/package.nix
@@ -15,17 +15,17 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tyrolienne";
-  version = "1.2.4";
+  version = "1.2.5";
 
   src = fetchFromGitea {
     domain = "git.uku3lig.net";
     owner = "uku";
     repo = "tyrolienne";
     tag = finalAttrs.version;
-    hash = "sha256-oos96EU172bmt9WBV84xbkw5zgEbzaB/s+BcjMsPH5U=";
+    hash = "sha256-/BmB8tpUEU7gfgplJuOWNrJ6DGMKpDo0M5p0T7FUcM4=";
   };
 
-  cargoHash = "sha256-/rY3QXrnnxLjowHzj1O78FP0KLTViDdLwzmPrec/zmA=";
+  cargoHash = "sha256-quy+c+STWopwTyun1LQWe+4CDHWYYYrvgLtKz4y7vr0=";
 
   nativeBuildInputs = [
     pkg-config
