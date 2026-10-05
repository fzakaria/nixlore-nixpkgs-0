From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghq: unpin buildGoModule
Date: Mon, 05 Oct 2026 05:42:23 +0000
Message-ID: <570390.patch.dad735614b0e@nixpkgs.nixlore.dev>
In-Reply-To: <570390@nixpkgs.nixlore.dev>
References: <570390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570390/commits/dad735614b0e6092d0b2bef3541a3d03248580b2
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghq/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gh/ghq/package.nix b/pkgs/by-name/gh/ghq/package.nix
index d311a178ddc6..1b7c532a80a5 100644
--- a/pkgs/by-name/gh/ghq/package.nix
+++ b/pkgs/by-name/gh/ghq/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenv,
-  buildGo126Module,
+  buildGoModule,
   fetchFromGitHub,
   gitMinimal,
   installShellFiles,
@@ -11,7 +11,7 @@
   ghq,
 }:
 
-buildGo126Module (finalAttrs: {
+buildGoModule (finalAttrs: {
   pname = "ghq";
   version = "1.10.1";
 
