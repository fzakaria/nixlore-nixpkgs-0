From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xlsatoms: 1.1.4 -> 1.1.5
Date: Fri, 10 Jul 2026 04:44:17 +0000
Message-ID: <540207.patch.bdbd0eb062ba@nixpkgs.nixlore.dev>
In-Reply-To: <540207@nixpkgs.nixlore.dev>
References: <540207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540207/commits/bdbd0eb062bac58d5ad4046527f55197fc538a2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlsatoms/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xl/xlsatoms/package.nix b/pkgs/by-name/xl/xlsatoms/package.nix
index 708710b177cd..fcdf61a2bba6 100644
--- a/pkgs/by-name/xl/xlsatoms/package.nix
+++ b/pkgs/by-name/xl/xlsatoms/package.nix
@@ -8,11 +8,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xlsatoms";
-  version = "1.1.4";
+  version = "1.1.5";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/xlsatoms-${finalAttrs.version}.tar.xz";
-    hash = "sha256-9L+hX1bAZtMmpdWykmRnCPJbkkdQaEC5BHzSaH3Mcbc=";
+    hash = "sha256-mslAAyj77/4VydlKkN7bkNCdyqnVFILvq8VbM6c24xc=";
   };
 
   strictDeps = true;
