From: "FlashOnFire_" <flashonfire@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vips: fix cross compilation
Date: Sun, 06 Dec 2026 20:36:53 +0000
Message-ID: <598450.patch.f3b6ae161dcb@nixpkgs.nixlore.dev>
In-Reply-To: <598450@nixpkgs.nixlore.dev>
References: <598450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598450/commits/f3b6ae161dcbe74b405281282355f102faf12d4b
X-GitHub-Login: flashonfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vi/vips/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/vips/package.nix b/pkgs/by-name/vi/vips/package.nix
index 7d1513605993..43e091ef3a68 100644
--- a/pkgs/by-name/vi/vips/package.nix
+++ b/pkgs/by-name/vi/vips/package.nix
@@ -93,6 +93,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals withDevDoc [
     gi-docgen
+    python3
   ];
 
   buildInputs = [
