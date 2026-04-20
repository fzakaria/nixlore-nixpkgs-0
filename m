From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/31] xarchiver: remove `p7zip`
Date: Mon, 20 Apr 2026 18:54:35 +0000
Message-ID: <511832.patch.3de26f8706c4@nixpkgs.nixlore.dev>
In-Reply-To: <511832@nixpkgs.nixlore.dev>
References: <511832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511832/commits/3de26f8706c40207bd810d99cbe2dc738c201ace
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is still able to open and extract `7z` files.
---
 pkgs/by-name/xa/xarchiver/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/xa/xarchiver/package.nix b/pkgs/by-name/xa/xarchiver/package.nix
index f7807e4c0ac2..71ac3fdb1d54 100644
--- a/pkgs/by-name/xa/xarchiver/package.nix
+++ b/pkgs/by-name/xa/xarchiver/package.nix
@@ -11,7 +11,6 @@
   coreutils,
   zip,
   unzip,
-  p7zip,
   unar,
   gnutar,
   bzip2,
@@ -54,7 +53,6 @@ stdenv.mkDerivation (finalAttrs: {
       lib.makeBinPath [
         zip
         unzip
-        p7zip
         unar
         gnutar
         bzip2
