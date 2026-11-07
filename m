From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kchat: 3.5.2 -> 3.5.3
Date: Sat, 07 Nov 2026 01:02:34 +0000
Message-ID: <584229.patch.1de15b7e8bcb@nixpkgs.nixlore.dev>
In-Reply-To: <584229@nixpkgs.nixlore.dev>
References: <584229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584229/commits/1de15b7e8bcb11b40ccf6a44918115442a734124
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kc/kchat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/kc/kchat/package.nix b/pkgs/by-name/kc/kchat/package.nix
index d612fccc3c2a..e7d087534a7f 100644
--- a/pkgs/by-name/kc/kchat/package.nix
+++ b/pkgs/by-name/kc/kchat/package.nix
@@ -6,12 +6,12 @@
 
 appimageTools.wrapType2 rec {
   pname = "kchat";
-  version = "3.5.2";
+  version = "3.5.3";
 
   src = fetchurl {
     url = "https://download.storage5.infomaniak.com/kchat/kchat-desktop-${version}-linux-x86_64.AppImage";
     name = "kchat-${version}.AppImage";
-    hash = "sha256-AYkE2kpF/Qb2X49o5KA/BQhAA2Pw3Re3eBeAL7jeqPU=";
+    hash = "sha256-1WlOKVjazzmPuAbJR5woP0sE9EkSxmcsJnZrmTotFYg=";
   };
 
   extraInstallCommands =
