From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/83] imagemagick: 7.1.2-27 -> 7.1.2-28
Date: Sun, 02 Aug 2026 06:07:33 +0000
Message-ID: <548333.patch.be63548ec462@nixpkgs.nixlore.dev>
In-Reply-To: <548333@nixpkgs.nixlore.dev>
References: <548333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548333/commits/be63548ec46229e8292a20738f754227c8c5ddbc
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ImageMagick/ImageMagick/compare/7.1.2-27...7.1.2-28

Changelog: https://github.com/ImageMagick/Website/blob/main/docs/changelog/index.md
(cherry picked from commit 465aa74425d28f11bcc285a0c45d078c38331639)
---
 pkgs/by-name/im/imagemagick/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imagemagick/package.nix b/pkgs/by-name/im/imagemagick/package.nix
index 5f41fb32d203..20f5b0681ba1 100644
--- a/pkgs/by-name/im/imagemagick/package.nix
+++ b/pkgs/by-name/im/imagemagick/package.nix
@@ -88,13 +88,13 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "imagemagick";
-  version = "7.1.2-27";
+  version = "7.1.2-28";
 
   src = fetchFromGitHub {
     owner = "ImageMagick";
     repo = "ImageMagick";
     tag = finalAttrs.version;
-    hash = "sha256-QCC2CO2zkhwlEWymwF739uSNuS7QCqqGIJnF/LtYzVc=";
+    hash = "sha256-CO1FZJy3rAoyw8WSmXIzmTIjC3iHJc5JxmSNCVZ3TPo=";
   };
 
   outputs = [
