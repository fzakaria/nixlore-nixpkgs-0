From: "Nyan" <graphical.target@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] numworks-epsilon: remove unused input
Date: Sun, 06 Dec 2026 19:10:06 +0000
Message-ID: <598420.patch.b96f5e9636c6@nixpkgs.nixlore.dev>
In-Reply-To: <598420@nixpkgs.nixlore.dev>
References: <598420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598420/commits/b96f5e9636c665dd74664aeb3d201b4bf6dcba44
X-GitHub-Login: NyanCatForEver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numworks-epsilon/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/nu/numworks-epsilon/package.nix b/pkgs/by-name/nu/numworks-epsilon/package.nix
index 4a73d5affb6b..505e3298c63d 100644
--- a/pkgs/by-name/nu/numworks-epsilon/package.nix
+++ b/pkgs/by-name/nu/numworks-epsilon/package.nix
@@ -8,7 +8,6 @@
   libxext,
   python3,
   imagemagick,
-  gcc-arm-embedded,
   pkg-config,
   python3Packages,
   makeDesktopItem,
@@ -38,7 +37,6 @@ stdenv.mkDerivation rec {
     libxext
     python3
     imagemagick
-    gcc-arm-embedded
     python3Packages.lz4
   ];
 
