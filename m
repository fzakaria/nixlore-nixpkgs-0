From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ijq: unpin buildGoModule
Date: Mon, 05 Oct 2026 04:33:45 +0000
Message-ID: <570372.patch.7b4ef8431579@nixpkgs.nixlore.dev>
In-Reply-To: <570372@nixpkgs.nixlore.dev>
References: <570372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570372/commits/7b4ef84315798351f286eae25bce3eefb82f5a1a
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ij/ijq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ij/ijq/package.nix b/pkgs/by-name/ij/ijq/package.nix
index a089666fec7d..e7f6d1246068 100644
--- a/pkgs/by-name/ij/ijq/package.nix
+++ b/pkgs/by-name/ij/ijq/package.nix
@@ -1,5 +1,5 @@
 {
-  buildGo126Module,
+  buildGoModule,
   fetchFromCodeberg,
   lib,
   jq,
@@ -9,7 +9,7 @@
   nix-update-script,
 }:
 
-buildGo126Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "ijq";
   version = "1.4.0";
 
