From: "Nyan" <graphical.target@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] numworks-epsilon: move python3, python3Packages.lz4, freetype, imagemagick to nativeBuildInputs
Date: Sun, 06 Dec 2026 19:10:07 +0000
Message-ID: <598420.patch.074df6573163@nixpkgs.nixlore.dev>
In-Reply-To: <598420@nixpkgs.nixlore.dev>
References: <598420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598420/commits/074df65731639c24cda6d94bc49bc055c45fc15b
X-GitHub-Login: NyanCatForEver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/numworks-epsilon/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/nu/numworks-epsilon/package.nix b/pkgs/by-name/nu/numworks-epsilon/package.nix
index 505e3298c63d..bebf15aac0b2 100644
--- a/pkgs/by-name/nu/numworks-epsilon/package.nix
+++ b/pkgs/by-name/nu/numworks-epsilon/package.nix
@@ -28,16 +28,16 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     pkg-config
     copyDesktopItems
+    python3
+    python3Packages.lz4
+    freetype
+    imagemagick
   ];
 
   buildInputs = [
     libpng
     libjpeg
-    freetype
     libxext
-    python3
-    imagemagick
-    python3Packages.lz4
   ];
 
   makeFlags = [
