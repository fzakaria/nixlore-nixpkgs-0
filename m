From: "Frozen Moon" <120668955+FrozenOverTheMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] Update package.nix Fixed URL with lib.splitString
Date: Fri, 24 Jul 2026 21:07:55 +0000
Message-ID: <545388.patch.e54e5e4297ab@nixpkgs.nixlore.dev>
In-Reply-To: <545388@nixpkgs.nixlore.dev>
References: <545388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545388/commits/e54e5e4297ab1309c4a7edd94f15e23bb925b7b5
X-GitHub-Login: FrozenOverTheMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chronicler/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chronicler/package.nix b/pkgs/by-name/ch/chronicler/package.nix
index e23f4420132c..e72223eef367 100644
--- a/pkgs/by-name/ch/chronicler/package.nix
+++ b/pkgs/by-name/ch/chronicler/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.56.3-alpha";
 
   src = fetchurl {
-    url = "https://github.com/mak-kirkland/chronicler/releases/download/v${finalAttrs.version}/Chronicler_${lib.versions.pad 3 finalAttrs.version}_amd64.deb";
+    url = "https://github.com/mak-kirkland/chronicler/releases/download/v${finalAttrs.version}/Chronicler_${lib.head (lib.splitString "-" finalAttrs.version)}_amd64.deb";
     hash = "sha256-0MEh1Zp2hmfBZI2WcpNh58AHOnmLexteIVSllmzefnM=";
   };
 
