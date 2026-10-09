From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lxmenu-data: fix license
Date: Fri, 09 Oct 2026 16:46:54 +0000
Message-ID: <572181.patch.2813d91fcba0@nixpkgs.nixlore.dev>
In-Reply-To: <572181@nixpkgs.nixlore.dev>
References: <572181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572181/commits/2813d91fcba07d9d75eca0541f1744062e02e7af
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/lx/lxmenu-data/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/lx/lxmenu-data/package.nix b/pkgs/by-name/lx/lxmenu-data/package.nix
index 1a490cbab651..9bfa51994332 100644
--- a/pkgs/by-name/lx/lxmenu-data/package.nix
+++ b/pkgs/by-name/lx/lxmenu-data/package.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     homepage = "https://lxde.org/";
-    license = lib.licenses.gpl2;
+    license = lib.licenses.lgpl21Only;
     description = "Freedesktop.org desktop menus for LXDE";
     platforms = lib.platforms.linux;
   };
