From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] adapta-gtk-theme: restrict platforms to unix instead of linux
Date: Sun, 02 Aug 2026 22:00:28 +0000
Message-ID: <548594.patch.1f60fb9e5a12@nixpkgs.nixlore.dev>
In-Reply-To: <548594@nixpkgs.nixlore.dev>
References: <548594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548594/commits/1f60fb9e5a1290aeb53e79ab984fbc4ffb304fbc
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gavin John <gavinnjohn@gmail.com>
---
 pkgs/by-name/ad/adapta-gtk-theme/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ad/adapta-gtk-theme/package.nix b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
index 090e15a94b74..83445c036dcd 100644
--- a/pkgs/by-name/ad/adapta-gtk-theme/package.nix
+++ b/pkgs/by-name/ad/adapta-gtk-theme/package.nix
@@ -75,7 +75,7 @@ stdenv.mkDerivation (finalAttrs: {
         gpl2
         cc-by-sa-40
       ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
     maintainers = with lib.maintainers; [
       romildo
       emilylange
