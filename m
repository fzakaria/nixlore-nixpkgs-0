From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] goaway: unpin buildGoModule
Date: Mon, 05 Oct 2026 05:09:24 +0000
Message-ID: <570382.patch.fe07d5680108@nixpkgs.nixlore.dev>
In-Reply-To: <570382@nixpkgs.nixlore.dev>
References: <570382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570382/commits/fe07d56801083a63179aefd878db47e7a64e2a6b
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goaway/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/goaway/package.nix b/pkgs/by-name/go/goaway/package.nix
index 6cb1b3f215fd..d8811859e31c 100644
--- a/pkgs/by-name/go/goaway/package.nix
+++ b/pkgs/by-name/go/goaway/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  buildGo126Module,
+  buildGoModule,
   fetchFromGitHub,
   fetchPnpmDeps,
   makeWrapper,
@@ -61,7 +61,7 @@ let
 
   });
 in
-buildGo126Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "goaway";
   inherit
     version
