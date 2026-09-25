From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/19] atkmm: fix homepage
Date: Fri, 25 Sep 2026 22:34:13 +0000
Message-ID: <566993.patch.fb9e6aee139d@nixpkgs.nixlore.dev>
In-Reply-To: <566993@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993/commits/fb9e6aee139dca8eab11c2d33e03ec2355a7d96b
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
