From: "Liam-Weitzel" <liam.weitzel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] maplestory-cursor: use the 1.0.1 release tag
Date: Wed, 25 Nov 2026 11:09:17 +0000
Message-ID: <592990.patch.792d0396a84e@nixpkgs.nixlore.dev>
In-Reply-To: <592990@nixpkgs.nixlore.dev>
References: <592990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592990/commits/792d0396a84ec67247ab953b28843cf777ab30b3
X-GitHub-Login: Liam-Weitzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maplestory-cursor/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ma/maplestory-cursor/package.nix b/pkgs/by-name/ma/maplestory-cursor/package.nix
index 9e2d5471bdc4..e64b39f1797a 100644
--- a/pkgs/by-name/ma/maplestory-cursor/package.nix
+++ b/pkgs/by-name/ma/maplestory-cursor/package.nix
@@ -8,14 +8,14 @@
   python3Packages,
 }:
 
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "maplestory-cursor";
-  version = "1.0.0-unstable-2026-11-25";
+  version = "1.0.1";
 
   src = fetchFromGitHub {
     owner = "Liam-Weitzel";
     repo = "maplestory-cursor";
-    rev = "86bddac3b1dcd18fd2ad67609b6c6192aab5fea8";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-NFkEwaeyD+vlp3sGz3Hq2R9adYZnv0huV4lyOOTEHuA=";
   };
 
@@ -48,4 +48,4 @@ stdenvNoCC.mkDerivation {
     maintainers = with lib.maintainers; [ liam-w ];
     platforms = lib.platforms.linux;
   };
-}
+})
