From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] athens: unpin buildGoModule
Date: Mon, 05 Oct 2026 04:25:18 +0000
Message-ID: <570370.patch.54012a02d6bf@nixpkgs.nixlore.dev>
In-Reply-To: <570370@nixpkgs.nixlore.dev>
References: <570370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570370/commits/54012a02d6bf4f7d9f09224df00589c04beb41bb
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/athens/package.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/athens/package.nix b/pkgs/by-name/at/athens/package.nix
index cd147b100d2d..ce27c7a7ee28 100644
--- a/pkgs/by-name/at/athens/package.nix
+++ b/pkgs/by-name/at/athens/package.nix
@@ -1,14 +1,13 @@
 {
   lib,
   fetchFromGitHub,
-  # Requires Go 1.26, drop when that's the default.
-  buildGo126Module,
+  buildGoModule,
   nix-update-script,
   versionCheckHook,
   applyPatches,
 }:
 
-buildGo126Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "athens";
   version = "0.18.1";
 
