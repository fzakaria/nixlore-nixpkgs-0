From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:36 +0000
Message-ID: <435551.patch.144c329118d4@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/144c329118d486b75816ed4456511f981ad85ae5
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-gui-gcc/package.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-gui-gcc/package.nix b/pkgs/by-name/gn/gnustep-gui-gcc/package.nix
index 95e6d75d6d3f..54c61f17de0a 100644
--- a/pkgs/by-name/gn/gnustep-gui-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-gui-gcc/package.nix
@@ -14,12 +14,7 @@ gobjcStdenv.mkDerivation (finalAttrs: {
   propagatedBuildInputs = [ gnustep-base-gcc ];
 
   meta = {
-    inherit (gnustep-gui.meta) changelog homepage license platforms;
+    inherit (gnustep-gui.meta) changelog homepage license platforms maintainers;
     description = "GUI class library of GNUstep (GCC Environment)";
-    maintainers = with lib.maintainers; [
-      ashalkhakov
-      dblsaiko
-      matthewbauer
-    ];
   };
 })
