From: "liberodark" <liberodark@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/17] libresprite: drop unused lua input
Date: Mon, 05 Oct 2026 05:56:59 +0000
Message-ID: <570393.patch.287137afc3ae@nixpkgs.nixlore.dev>
In-Reply-To: <570393@nixpkgs.nixlore.dev>
References: <570393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570393/commits/287137afc3aed0d000542612c3195320ad31e8e0
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libresprite/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/li/libresprite/package.nix b/pkgs/by-name/li/libresprite/package.nix
index 5e9898612924..fd4d63a16e68 100644
--- a/pkgs/by-name/li/libresprite/package.nix
+++ b/pkgs/by-name/li/libresprite/package.nix
@@ -21,7 +21,6 @@
   zlib,
   SDL2,
   SDL2_image,
-  lua,
 
   nixosTests,
 }:
@@ -65,7 +64,6 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     SDL2
     SDL2_image
-    lua
     # no v8 due to missing libplatform and libbase
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
