From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xorg_sys_opengl: add license
Date: Fri, 11 Sep 2026 01:22:59 +0000
Message-ID: <562067.patch.989fb6e5f73f@nixpkgs.nixlore.dev>
In-Reply-To: <562067@nixpkgs.nixlore.dev>
References: <562067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562067/commits/989fb6e5f73f793fe6aab6ae90e1a2fa219de002
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xo/xorg_sys_opengl/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/xo/xorg_sys_opengl/package.nix b/pkgs/by-name/xo/xorg_sys_opengl/package.nix
index ddb1b4e7fe8b..c9e3d427dc6c 100644
--- a/pkgs/by-name/xo/xorg_sys_opengl/package.nix
+++ b/pkgs/by-name/xo/xorg_sys_opengl/package.nix
@@ -29,5 +29,6 @@ stdenv.mkDerivation {
 
   meta = {
     platforms = lib.platforms.linux;
+    license = lib.licenses.mit;
   };
 }
