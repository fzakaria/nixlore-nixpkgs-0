From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:38 +0000
Message-ID: <435551.patch.276423723dc5@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/276423723dc554722251f1f4eba56816e9cf0a84
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-back-gcc/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-back-gcc/package.nix b/pkgs/by-name/gn/gnustep-back-gcc/package.nix
index b92a7e2d93be..aa4376fbe752 100644
--- a/pkgs/by-name/gn/gnustep-back-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-back-gcc/package.nix
@@ -13,11 +13,6 @@ gobjcStdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Generic backend for GNUstep (GCC environment)";
-    inherit (gnustep-back.meta) mainProgram homepage license platforms;
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      dblsaiko
-      matthewbauer
-    ];
+    inherit (gnustep-back.meta) mainProgram homepage license platforms maintainers;
   };
 })
