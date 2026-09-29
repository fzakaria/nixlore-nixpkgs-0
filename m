From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] ttf-bitstream-vera: enable `strictDeps`
Date: Tue, 29 Sep 2026 09:36:28 +0000
Message-ID: <568192.patch.0a2976b77f0a@nixpkgs.nixlore.dev>
In-Reply-To: <568192@nixpkgs.nixlore.dev>
References: <568192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568192/commits/0a2976b77f0a30567b93b7d457b1347deb4884a5
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tt/ttf-bitstream-vera/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/tt/ttf-bitstream-vera/package.nix b/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
index 8c64314facd1..b7f70337735d 100644
--- a/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
+++ b/pkgs/by-name/tt/ttf-bitstream-vera/package.nix
@@ -11,6 +11,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   version = "1.10";
 
   __structuredAttrs = true;
+  strictDeps = true;
 
   src = fetchurl {
     url = "mirror://gnome/sources/ttf-bitstream-vera/${lib.versions.majorMinor finalAttrs.version}/ttf-bitstream-vera-${finalAttrs.version}.tar.bz2";
