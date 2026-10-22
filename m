From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antu-icons: fix hash mismatch
Date: Thu, 22 Oct 2026 08:21:26 +0000
Message-ID: <577233.patch.8c7018094e98@nixpkgs.nixlore.dev>
In-Reply-To: <577233@nixpkgs.nixlore.dev>
References: <577233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577233/commits/8c7018094e987b1a9105c23561c8b8e2153c2025
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antu-icons/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/antu-icons/package.nix b/pkgs/by-name/an/antu-icons/package.nix
index acf835f6c84e..19b8322b5128 100644
--- a/pkgs/by-name/an/antu-icons/package.nix
+++ b/pkgs/by-name/an/antu-icons/package.nix
@@ -13,7 +13,7 @@ stdenvNoCC.mkDerivation {
     owner = "froodo_alexis";
     repo = "Antu-icons";
     rev = "a12a9e559b59c8ded47531e299a5516718ef9a28";
-    hash = "sha256-CLcr+X/b0moVEBV0O/dzCDq4w5G2+KRLUBdqKm0eAKA=";
+    hash = "sha256-8NPov4mBLXcrPWgImVgBhpNv9BstydA3uCvL+/0t81E=";
   };
 
   propagatedBuildInputs = [ hicolor-icon-theme ];
