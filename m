From: "Bernard Fortz" <bernard.fortz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update pkgs/by-name/bi/bitwig-studio-beta/package.nix
Date: Thu, 10 Dec 2026 17:36:02 +0000
Message-ID: <600436.patch.25b33a92b565@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/25b33a92b565e31b7fb7d5015e79f0c18f6541fe
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Eleina Mironia <ellie@eleina.dev>
---
 pkgs/by-name/bi/bitwig-studio-beta/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/bitwig-studio-beta/package.nix b/pkgs/by-name/bi/bitwig-studio-beta/package.nix
index 2edc72a580bf..e6d534d4d4e9 100644
--- a/pkgs/by-name/bi/bitwig-studio-beta/package.nix
+++ b/pkgs/by-name/bi/bitwig-studio-beta/package.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     name = "bitwig-studio-${finalAttrs.version}.deb";
-    url = "https://www.bitwig.com/dl/Bitwig%20Studio/${finalAttrs.version}/installer_linux";
+    url = "https://www.bitwig.com/dl/Bitwig%20Studio/${builtins.replaceStrings [ "-beta" ] [ "%20Beta%20" ] finalAttrs.version}/installer_linux";
     hash = "sha256-vwbQDVgh5+Lge2um2iLgli3CUok8sRA9ofmpeHkPl2E=";
   };
 
