From: "Liam-Weitzel" <liam.weitzel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maplestory-cursor: 1.0.0 -> 1.0.0-unstable-2026-11-25
Date: Wed, 25 Nov 2026 11:09:16 +0000
Message-ID: <592990.patch.86ccb98a27e5@nixpkgs.nixlore.dev>
In-Reply-To: <592990@nixpkgs.nixlore.dev>
References: <592990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592990/commits/86ccb98a27e55700c8a4ed1e88e1c0579b016d81
X-GitHub-Login: Liam-Weitzel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maplestory-cursor/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ma/maplestory-cursor/package.nix b/pkgs/by-name/ma/maplestory-cursor/package.nix
index 256946615833..9e2d5471bdc4 100644
--- a/pkgs/by-name/ma/maplestory-cursor/package.nix
+++ b/pkgs/by-name/ma/maplestory-cursor/package.nix
@@ -8,15 +8,15 @@
   python3Packages,
 }:
 
-stdenvNoCC.mkDerivation (finalAttrs: {
+stdenvNoCC.mkDerivation {
   pname = "maplestory-cursor";
-  version = "1.0.0";
+  version = "1.0.0-unstable-2026-11-25";
 
   src = fetchFromGitHub {
     owner = "Liam-Weitzel";
     repo = "maplestory-cursor";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-doUnd0XyA7Nk078eDEIrRltj3zBODHpGn8Rqx2rl5/o=";
+    rev = "86bddac3b1dcd18fd2ad67609b6c6192aab5fea8";
+    hash = "sha256-NFkEwaeyD+vlp3sGz3Hq2R9adYZnv0huV4lyOOTEHuA=";
   };
 
   nativeBuildInputs = [
@@ -48,4 +48,4 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ liam-w ];
     platforms = lib.platforms.linux;
   };
-})
+}
