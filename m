From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages.elm-watch: 1.2.8 -> 1.2.9
Date: Sun, 18 Oct 2026 16:01:39 +0000
Message-ID: <575649.patch.4eeffbbecd18@nixpkgs.nixlore.dev>
In-Reply-To: <575649@nixpkgs.nixlore.dev>
References: <575649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575649/commits/4eeffbbecd189893f829373a63079c24209e3284
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/packages/elm-watch/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/elm/packages/elm-watch/default.nix b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
index 7ed7f0d6d4ae..059edd367b24 100644
--- a/pkgs/development/compilers/elm/packages/elm-watch/default.nix
+++ b/pkgs/development/compilers/elm/packages/elm-watch/default.nix
@@ -8,7 +8,7 @@
 }:
 buildNpmPackage (finalAttrs: {
   pname = "elm-watch";
-  version = "1.2.8";
+  version = "1.2.9";
 
   inherit nodejs;
 
@@ -16,7 +16,7 @@ buildNpmPackage (finalAttrs: {
     owner = "lydell";
     repo = "elm-watch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AosI/d9sFHI/vRXNE0xNwsewYeSntfgpgAEwyu0isns=";
+    hash = "sha256-XLnqXEXhikUPn/1OFNLW526QFIGT4rgbfl/2csl0pPs=";
     fetchSubmodules = true;
   };
 
