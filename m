From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nim-unwrapped: 2.2.10 -> 2.2.12
Date: Tue, 08 Sep 2026 13:05:35 +0000
Message-ID: <561255.patch.c211f85a8d20@nixpkgs.nixlore.dev>
In-Reply-To: <561255@nixpkgs.nixlore.dev>
References: <561255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561255/commits/c211f85a8d20f87df98c5c98fed92cfb336ca439
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nim-unwrapped/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ni/nim-unwrapped/package.nix b/pkgs/by-name/ni/nim-unwrapped/package.nix
index d22fa8a7e090..d91e13d26601 100644
--- a/pkgs/by-name/ni/nim-unwrapped/package.nix
+++ b/pkgs/by-name/ni/nim-unwrapped/package.nix
@@ -13,12 +13,12 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nim-unwrapped";
-  version = "2.2.10";
+  version = "2.2.12";
   strictDeps = true;
 
   src = fetchurl {
     url = "https://nim-lang.org/download/nim-${finalAttrs.version}.tar.xz";
-    hash = "sha256-eVe37QBCBrzxC8xPO0dEFTh45i8kMVUqmo6dP0Do1dU=";
+    hash = "sha256-Jjmgal6np/z1ffHn4e9NGyvuWMesm9ANvSqlvqHlpWo=";
   };
 
   buildInputs = [
