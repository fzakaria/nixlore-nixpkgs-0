From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tyrolienne: 1.2.4 -> 1.2.5
Date: Mon, 09 Nov 2026 13:04:06 +0000
Message-ID: <585440.patch.0d5ae489bf6f@nixpkgs.nixlore.dev>
In-Reply-To: <585440@nixpkgs.nixlore.dev>
References: <585440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585440/commits/0d5ae489bf6f148d67c669765762126521ee89af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/tyrolienne/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/tyrolienne/package.nix b/pkgs/by-name/ty/tyrolienne/package.nix
index 6aebf4e9141d..611241cc2158 100644
--- a/pkgs/by-name/ty/tyrolienne/package.nix
+++ b/pkgs/by-name/ty/tyrolienne/package.nix
@@ -16,17 +16,17 @@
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
