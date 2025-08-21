From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:30 +0000
Message-ID: <435551.patch.2d3a4e354428@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/2d3a4e3544283427239e39456586b01e7ab4891a
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-base-gcc/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gn/gnustep-base-gcc/package.nix b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
index be5b142efb9e..7a07f21aeafd 100644
--- a/pkgs/by-name/gn/gnustep-base-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
@@ -57,7 +57,7 @@ gobjcStdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    inherit (gnustep-base-meta) changelog homepage license platforms;
+    inherit (gnustep-base.meta) changelog homepage license platforms;
     description = "Implementation of AppKit and Foundation libraries of OPENSTEP and Cocoa";
     maintainers = with lib.maintainers; [
       ashalkhakov
