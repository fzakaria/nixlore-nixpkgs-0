From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] atkmm: fix homepage
Date: Sun, 20 Sep 2026 03:08:14 +0000
Message-ID: <565116.patch.19b40a892d70@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/19b40a892d700006d0f176430f67f9f6e27a5b89
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/atkmm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/at/atkmm/package.nix b/pkgs/by-name/at/atkmm/package.nix
index 40929610a2ce..553fcc48580f 100644
--- a/pkgs/by-name/at/atkmm/package.nix
+++ b/pkgs/by-name/at/atkmm/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "C++ wrappers for ATK accessibility toolkit";
     license = lib.licenses.lgpl21Plus;
-    homepage = "https://gtkmm.org";
+    homepage = "https://gitlab.gnome.org/GNOME/atkmm";
     platforms = lib.platforms.unix;
   };
 })
