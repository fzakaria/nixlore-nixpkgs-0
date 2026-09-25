From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcomet: 2.21.2 -> 2.23.1
Date: Fri, 25 Sep 2026 10:17:03 +0000
Message-ID: <566798.patch.292a7aa60b0b@nixpkgs.nixlore.dev>
In-Reply-To: <566798@nixpkgs.nixlore.dev>
References: <566798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566798/commits/292a7aa60b0b77403e79b15884e649c2627686bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bitcomet/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bi/bitcomet/package.nix b/pkgs/by-name/bi/bitcomet/package.nix
index bbcd2a03bc74..2160dd34bce6 100644
--- a/pkgs/by-name/bi/bitcomet/package.nix
+++ b/pkgs/by-name/bi/bitcomet/package.nix
@@ -13,7 +13,7 @@
 
 let
   pname = "bitcomet";
-  version = "2.21.2";
+  version = "2.23.1";
 
   meta = {
     homepage = "https://www.bitcomet.com";
@@ -45,8 +45,8 @@ let
       fetchurl {
         url = "https://download.bitcomet.com/linux/${arch}/BitComet-${version}-${arch}.deb";
         hash = selectSystem {
-          x86_64-linux = "sha256-qHPr4G921W1Pl7n0Wv98yLRbsAkJBrOcyg9kHHjtBGc=";
-          aarch64-linux = "sha256-VC/dvAGmhqlmZT5XB41x/fTGvMZjYCuz/tSp9MYFUHo=";
+          x86_64-linux = "sha256-dPU4CQKopdJKUBkK8Zx9dAdD3ZtJVdrZc3dj2x2pCEc=";
+          aarch64-linux = "sha256-uhLMLpCahSovHmkY7mMOaog/3uy/NapJlAl5uw9P5bE=";
         };
       };
 
