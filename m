From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:35 +0000
Message-ID: <435551.patch.41688f28910d@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/41688f28910dd257bc80a83d3f503871cf04a528
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-make-gcc/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-make-gcc/package.nix b/pkgs/by-name/gn/gnustep-make-gcc/package.nix
index 82332affbcba..a0d43c0c0850 100644
--- a/pkgs/by-name/gn/gnustep-make-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-make-gcc/package.nix
@@ -12,12 +12,7 @@ gobjcStdenv.mkDerivation (finalAttrs: {
   pname = "gnustep-make-gcc";
 
   meta = {
-    inherit (gnustep-make.meta) changelog homepage license platforms;
+    inherit (gnustep-make.meta) changelog homepage license platforms maintainers;
     description = "Build manager for GNUstep (GCC environment)";
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      dblsaiko
-      matthewbauer
-    ];
   };
 })
