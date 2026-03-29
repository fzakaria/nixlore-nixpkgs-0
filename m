From: "Nitin Bhat" <80189191+nitinbhat972@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cwal: use makeBinaryWrapper instead of makeWrapper
Date: Sun, 29 Mar 2026 05:55:00 +0000
Message-ID: <504615.patch.ef36169f1721@nixpkgs.nixlore.dev>
In-Reply-To: <504615@nixpkgs.nixlore.dev>
References: <504615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504615/commits/ef36169f1721b485af8c651964c9f401e0ccc2e3
X-GitHub-Login: nitinbhat972
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Yiyu Zhou <yiyuzhou19@gmail.com>
---
 pkgs/by-name/cw/cwal/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cw/cwal/package.nix b/pkgs/by-name/cw/cwal/package.nix
index 87e6ebfd2b89..75fc2f7b1692 100644
--- a/pkgs/by-name/cw/cwal/package.nix
+++ b/pkgs/by-name/cw/cwal/package.nix
@@ -7,7 +7,7 @@
   imagemagick,
   libimagequant,
   lua,
-  makeWrapper,
+  makeBinaryWrapper,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     pkg-config
-    makeWrapper
+    makeBinaryWrapper
   ];
 
   buildInputs = [
