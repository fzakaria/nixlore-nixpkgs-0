From: "b521f771d8991e6f1d8e65ae05a8d783" <177119872+b521f771d8991e6f1d8e65ae05a8d783@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/41] Update package.nix
Date: Thu, 21 Aug 2025 11:31:24 +0000
Message-ID: <435551.patch.6dfcbee4edc3@nixpkgs.nixlore.dev>
In-Reply-To: <435551@nixpkgs.nixlore.dev>
References: <435551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435551/commits/6dfcbee4edc321507d41cfe9fe8075420befac3f
X-GitHub-Login: 223740
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnustep-base-gcc/package.nix | 8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

diff --git a/pkgs/by-name/gn/gnustep-base-gcc/package.nix b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
index 7858357824f7..6bf5067d9453 100644
--- a/pkgs/by-name/gn/gnustep-base-gcc/package.nix
+++ b/pkgs/by-name/gn/gnustep-base-gcc/package.nix
@@ -29,13 +29,7 @@
 
 gobjcStdenv.mkDerivation (finalAttrs: {
   pname = "gnustep-base-gcc";
-  inherit (gnustep-base) version src;
-
-  outputs = [
-    "out"
-    "dev"
-    "lib"
-  ];
+  inherit (gnustep-base) version src outputs;
 
   nativeBuildInputs = [
     pkg-config
