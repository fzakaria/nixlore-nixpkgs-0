From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yacas: fix license
Date: Thu, 08 Oct 2026 12:47:59 +0000
Message-ID: <571714.patch.2e64e36a295b@nixpkgs.nixlore.dev>
In-Reply-To: <571714@nixpkgs.nixlore.dev>
References: <571714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571714/commits/2e64e36a295bb6120c109dfe3ba5c67180d65485
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ya/yacas/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ya/yacas/package.nix b/pkgs/by-name/ya/yacas/package.nix
index 4be4eb5aee79..1e445bb9c282 100644
--- a/pkgs/by-name/ya/yacas/package.nix
+++ b/pkgs/by-name/ya/yacas/package.nix
@@ -80,7 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Easy to use, general purpose Computer Algebra System, optionally with GUI";
     homepage = "http://www.yacas.org/";
-    license = lib.licenses.gpl2Plus;
+    license = lib.licenses.lgpl21Plus;
     maintainers = [ ];
     platforms = with lib.platforms; linux;
   };
