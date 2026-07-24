From: "Frozen Moon" <120668955+FrozenOverTheMoon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/12] Update package.nix source URL
Date: Fri, 24 Jul 2026 21:07:54 +0000
Message-ID: <545388.patch.bcb29f415a89@nixpkgs.nixlore.dev>
In-Reply-To: <545388@nixpkgs.nixlore.dev>
References: <545388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545388/commits/bcb29f415a890274dedc173e16fe8c3f7f614174
X-GitHub-Login: FrozenOverTheMoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chronicler/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ch/chronicler/package.nix b/pkgs/by-name/ch/chronicler/package.nix
index 1f4e5cd7f161..e23f4420132c 100644
--- a/pkgs/by-name/ch/chronicler/package.nix
+++ b/pkgs/by-name/ch/chronicler/package.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   version = "0.56.3-alpha";
 
   src = fetchurl {
-    url = "https://github.com/mak-kirkland/chronicler/releases/download/v${finalAttrs.version}/Chronicler_${lib.versions.majorMinorPatch finalAttrs.version}_amd64.deb";
+    url = "https://github.com/mak-kirkland/chronicler/releases/download/v${finalAttrs.version}/Chronicler_${lib.versions.pad 3 finalAttrs.version}_amd64.deb";
     hash = "sha256-0MEh1Zp2hmfBZI2WcpNh58AHOnmLexteIVSllmzefnM=";
   };
 
