From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kchat: 3.5.1 -> 3.5.2
Date: Fri, 16 Oct 2026 01:19:22 +0000
Message-ID: <574665.patch.15fa2ba7a91a@nixpkgs.nixlore.dev>
In-Reply-To: <574665@nixpkgs.nixlore.dev>
References: <574665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574665/commits/15fa2ba7a91a76f481dd4f38424bd5090520d14e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kchat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kc/kchat/package.nix b/pkgs/by-name/kc/kchat/package.nix
index 66f1b5bc3c10..d612fccc3c2a 100644
--- a/pkgs/by-name/kc/kchat/package.nix
+++ b/pkgs/by-name/kc/kchat/package.nix
@@ -6,12 +6,12 @@
 
 appimageTools.wrapType2 rec {
   pname = "kchat";
-  version = "3.5.1";
+  version = "3.5.2";
 
   src = fetchurl {
     url = "https://download.storage5.infomaniak.com/kchat/kchat-desktop-${version}-linux-x86_64.AppImage";
     name = "kchat-${version}.AppImage";
-    hash = "sha256-3vF2a0Ej/io+045SywTKCQSfteTNhxSgoVbb5oAJN1Q=";
+    hash = "sha256-AYkE2kpF/Qb2X49o5KA/BQhAA2Pw3Re3eBeAL7jeqPU=";
   };
 
   extraInstallCommands =
