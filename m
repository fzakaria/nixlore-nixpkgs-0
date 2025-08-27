From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] sope: switch license to lgpl2Plus
Date: Wed, 27 Aug 2025 21:37:14 +0000
Message-ID: <437682.patch.290a166e06ed@nixpkgs.nixlore.dev>
In-Reply-To: <437682@nixpkgs.nixlore.dev>
References: <437682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437682/commits/290a166e06ed2462fc193aa9a5b331c373d70b29
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Alinto/sope/blob/master/sope-core/COPYING
---
 pkgs/by-name/so/sope/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
index 2643c33b600e..98824e29040d 100644
--- a/pkgs/by-name/so/sope/package.nix
+++ b/pkgs/by-name/so/sope/package.nix
@@ -80,7 +80,7 @@ clangStdenv.mkDerivation rec {
 
   meta = {
     description = "Extensive set of frameworks which form a complete Web application server environment";
-    license = lib.licenses.publicDomain;
+    license = lib.licenses.lgpl2Plus;
     homepage = "https://github.com/Alinto/sope";
     platforms = lib.platforms.linux;
     maintainers = with lib.maintainers; [ jceb ];
