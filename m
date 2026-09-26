From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/21] marvin: fix homepage
Date: Sat, 26 Sep 2026 10:26:24 +0000
Message-ID: <567139.patch.ce80cae299c5@nixpkgs.nixlore.dev>
In-Reply-To: <567139@nixpkgs.nixlore.dev>
References: <567139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567139/commits/ce80cae299c57581437e9485b145b4bb24cb7851
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/marvin/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/marvin/package.nix b/pkgs/by-name/ma/marvin/package.nix
index bd952865e877..b28b0d12b8c9 100644
--- a/pkgs/by-name/ma/marvin/package.nix
+++ b/pkgs/by-name/ma/marvin/package.nix
@@ -88,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Chemical modelling, analysis and structure drawing program";
-    homepage = "https://chemaxon.com/products/marvin";
+    homepage = "https://www.certara.com/marvin/";
     maintainers = with lib.maintainers; [ fusion809 ];
     license = lib.licenses.unfree;
     platforms = lib.platforms.linux;
