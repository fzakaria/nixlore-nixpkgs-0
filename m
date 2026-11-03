From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hwdata: 0.412 -> 0.413
Date: Tue, 03 Nov 2026 11:05:13 +0000
Message-ID: <582639.patch.06a337452b6b@nixpkgs.nixlore.dev>
In-Reply-To: <582639@nixpkgs.nixlore.dev>
References: <582639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582639/commits/06a337452b6bbeb4950bc926f09093bd7b1d843d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwdata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hw/hwdata/package.nix b/pkgs/by-name/hw/hwdata/package.nix
index 3438207bd7e4..84fe61a904ac 100644
--- a/pkgs/by-name/hw/hwdata/package.nix
+++ b/pkgs/by-name/hw/hwdata/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hwdata";
-  version = "0.412";
+  version = "0.413";
 
   src = fetchFromGitHub {
     owner = "vcrhonek";
     repo = "hwdata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-kEFxNMFLg6UEEp3l7LP60y6uJbqbti/Ustu4crvMZMU=";
+    hash = "sha256-dI+81k2aLuARqK32aWV/UYUuWQSq9UbJ9psNBdt2iUY=";
   };
 
   strictDeps = true;
