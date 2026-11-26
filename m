From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] bore: switch from rev to tag
Date: Thu, 26 Nov 2026 15:27:18 +0000
Message-ID: <593689.patch.3cb7c24c3c21@nixpkgs.nixlore.dev>
In-Reply-To: <593689@nixpkgs.nixlore.dev>
References: <593689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593689/commits/3cb7c24c3c210b4cccfeb0e650b4c99875c49e98
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bore/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bo/bore/package.nix b/pkgs/by-name/bo/bore/package.nix
index 3e8068594260..cf54debe09cf 100644
--- a/pkgs/by-name/bo/bore/package.nix
+++ b/pkgs/by-name/bo/bore/package.nix
@@ -13,7 +13,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromBitbucket {
     owner = "delan";
     repo = "nonymous";
-    rev = "bore-${finalAttrs.version}";
+    tag = "bore-${finalAttrs.version}";
     hash = "sha256-qYFRUWSMy6xkBjHp+Y2hS+GWzsCGtbBnJvKh0E63trk=";
   };
 
