From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam-art-manager: 3.19.2 -> 3.23.0
Date: Sun, 11 Oct 2026 14:55:59 +0000
Message-ID: <572844.patch.8ff677382890@nixpkgs.nixlore.dev>
In-Reply-To: <572844@nixpkgs.nixlore.dev>
References: <572844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572844/commits/8ff6773828902ca3dcede20bac0b3f34f1a09a82
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/steam-art-manager/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/steam-art-manager/package.nix b/pkgs/by-name/st/steam-art-manager/package.nix
index 5736ca0b8ab1..7012b8aaa7d5 100644
--- a/pkgs/by-name/st/steam-art-manager/package.nix
+++ b/pkgs/by-name/st/steam-art-manager/package.nix
@@ -6,10 +6,10 @@
 
 let
   pname = "steam-art-manager";
-  version = "3.19.2";
+  version = "3.23.0";
   src = fetchurl {
     url = "https://github.com/Tormak9970/Steam-Art-Manager/releases/download/v${version}/steam-art-manager.AppImage";
-    hash = "sha256-b5zUx16FSUNPfZxOGoGzd5mUSc6RbK7hLcfewsPx/vQ=";
+    hash = "sha256-03Y/vNeBZ+HaN1r3aolLUT+AN9dixqyLOAH08fcsvTs=";
   };
   appimageContents = appimageTools.extract { inherit pname version src; };
 in
