From: "Dan Xin" <davinci42.cn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/10] vors: unbreak on darwin
Date: Wed, 02 Dec 2026 06:49:17 +0000
Message-ID: <596451.patch.0c1e47492345@nixpkgs.nixlore.dev>
In-Reply-To: <596451@nixpkgs.nixlore.dev>
References: <596451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596451/commits/0c1e47492345a4dc1dcb0da55b776f5fed77a24c
X-GitHub-Login: DaVinci42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Crush:copilot/gemini-4-neon
---
 pkgs/by-name/vo/vors/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/vo/vors/package.nix b/pkgs/by-name/vo/vors/package.nix
index c5b8cbcb9774..b378cc9a0d79 100644
--- a/pkgs/by-name/vo/vors/package.nix
+++ b/pkgs/by-name/vo/vors/package.nix
@@ -1,6 +1,5 @@
 {
   lib,
-  stdenv,
   buildGoModule,
   fetchurl,
 
@@ -81,7 +80,6 @@ buildGoModule (finalAttrs: {
   };
 
   meta = {
-    broken = stdenv.hostPlatform.isDarwin;
     description = "Very simple and usable multi-user VoIP solution";
     downloadPage = "http://www.vors.stargrave.org/INSTALL.html";
     homepage = "http://www.vors.stargrave.org/";
