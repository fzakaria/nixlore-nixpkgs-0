From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] encode-sans: add pancaek as maintainer
Date: Sun, 26 Apr 2026 00:26:17 +0000
Message-ID: <513529.patch.34a829d08d90@nixpkgs.nixlore.dev>
In-Reply-To: <513529@nixpkgs.nixlore.dev>
References: <513529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513529/commits/34a829d08d90f4740bc9547f059aa9f1748a772f
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/encode-sans/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/en/encode-sans/package.nix b/pkgs/by-name/en/encode-sans/package.nix
index 840aa5e547f3..2d5dccfcdf42 100644
--- a/pkgs/by-name/en/encode-sans/package.nix
+++ b/pkgs/by-name/en/encode-sans/package.nix
@@ -32,7 +32,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     '';
     homepage = "https://github.com/impallari/Encode-Sans";
     license = lib.licenses.ofl;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ pancaek ];
     platforms = lib.platforms.all;
   };
 })
