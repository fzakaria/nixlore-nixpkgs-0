From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hwdata: 0.411 -> 0.412
Date: Fri, 02 Oct 2026 11:26:55 +0000
Message-ID: <569411.patch.f1a9cbe0b1cb@nixpkgs.nixlore.dev>
In-Reply-To: <569411@nixpkgs.nixlore.dev>
References: <569411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569411/commits/f1a9cbe0b1cb401ebae9fdf1563b0af71e61d75a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hw/hwdata/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hw/hwdata/package.nix b/pkgs/by-name/hw/hwdata/package.nix
index 1753fd6ea968..3438207bd7e4 100644
--- a/pkgs/by-name/hw/hwdata/package.nix
+++ b/pkgs/by-name/hw/hwdata/package.nix
@@ -6,13 +6,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hwdata";
-  version = "0.411";
+  version = "0.412";
 
   src = fetchFromGitHub {
     owner = "vcrhonek";
     repo = "hwdata";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y2iBWSOYPCliGsy1rMBBsCT9imzGpgEWJgJHebN/jUA=";
+    hash = "sha256-kEFxNMFLg6UEEp3l7LP60y6uJbqbti/Ustu4crvMZMU=";
   };
 
   strictDeps = true;
