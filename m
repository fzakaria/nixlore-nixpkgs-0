From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam-art-manager: 3.23.0 -> 3.23.2
Date: Fri, 23 Oct 2026 04:55:57 +0000
Message-ID: <577664.patch.6f2d755dabb5@nixpkgs.nixlore.dev>
In-Reply-To: <577664@nixpkgs.nixlore.dev>
References: <577664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577664/commits/6f2d755dabb589ee8eeed710f5f4941671557bcd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-art-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/steam-art-manager/package.nix b/pkgs/by-name/st/steam-art-manager/package.nix
index 7012b8aaa7d5..6cac1ddcde46 100644
--- a/pkgs/by-name/st/steam-art-manager/package.nix
+++ b/pkgs/by-name/st/steam-art-manager/package.nix
@@ -6,10 +6,10 @@
 
 let
   pname = "steam-art-manager";
-  version = "3.23.0";
+  version = "3.23.2";
   src = fetchurl {
     url = "https://github.com/Tormak9970/Steam-Art-Manager/releases/download/v${version}/steam-art-manager.AppImage";
-    hash = "sha256-03Y/vNeBZ+HaN1r3aolLUT+AN9dixqyLOAH08fcsvTs=";
+    hash = "sha256-pu++TG4GwniZYl2SOGjVzRmrQQfJRgwZkfznmX5j/Hg=";
   };
   appimageContents = appimageTools.extract { inherit pname version src; };
 in
