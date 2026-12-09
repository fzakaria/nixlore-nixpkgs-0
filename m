From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lightdm-slick-greeter: 2.2.12 -> 2.2.13
Date: Wed, 09 Dec 2026 14:39:13 +0000
Message-ID: <599863.patch.08115caf00ae@nixpkgs.nixlore.dev>
In-Reply-To: <599863@nixpkgs.nixlore.dev>
References: <599863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599863/commits/08115caf00ae9b2e86408011e68a326386da60b5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/lightdm-slick-greeter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/lightdm-slick-greeter/package.nix b/pkgs/by-name/li/lightdm-slick-greeter/package.nix
index 89eeac79c8d6..d0aeec0dd37a 100644
--- a/pkgs/by-name/li/lightdm-slick-greeter/package.nix
+++ b/pkgs/by-name/li/lightdm-slick-greeter/package.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lightdm-slick-greeter";
-  version = "2.2.12";
+  version = "2.2.13";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "slick-greeter";
     rev = finalAttrs.version;
-    hash = "sha256-jcfTgXYt/Sok7NUVbxNiXjetoSTN3bFKgOLRBv3vU6Y=";
+    hash = "sha256-/7ubmVHSCBJ2Ti0RUDg8R2u6Yne1iFaHaVnb1Zm/hVE=";
   };
 
   nativeBuildInputs = [
