From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xvinfo: 1.1.5 -> 1.1.6
Date: Tue, 14 Jul 2026 19:41:15 +0000
Message-ID: <541920.patch.6b0300dacf63@nixpkgs.nixlore.dev>
In-Reply-To: <541920@nixpkgs.nixlore.dev>
References: <541920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541920/commits/6b0300dacf637d2baf8ff7a7e2f1da838ee700ca
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xv/xvinfo/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xv/xvinfo/package.nix b/pkgs/by-name/xv/xvinfo/package.nix
index d9b021699aaa..321fb9f992d9 100644
--- a/pkgs/by-name/xv/xvinfo/package.nix
+++ b/pkgs/by-name/xv/xvinfo/package.nix
@@ -11,11 +11,11 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "xvinfo";
-  version = "1.1.5";
+  version = "1.1.6";
 
   src = fetchurl {
     url = "mirror://xorg/individual/app/xvinfo-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Pt5x7LJtlhTMvGkWcgKF6VosfgxeGbhXDqr3KtfFxAQ=";
+    hash = "sha256-pDaUXmpKtwWQNY7sK4XSaXD33kgNJ+iiWvj+hCHoiuI=";
   };
 
   strictDeps = true;
