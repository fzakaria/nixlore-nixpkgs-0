From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] glibmm: fix homepage
Date: Sun, 20 Sep 2026 03:08:15 +0000
Message-ID: <565116.patch.be4b1f2a02e3@nixpkgs.nixlore.dev>
In-Reply-To: <565116@nixpkgs.nixlore.dev>
References: <565116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565116/commits/be4b1f2a02e394cad98d479134ee48fc3b723a0a
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glibmm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/glibmm/package.nix b/pkgs/by-name/gl/glibmm/package.nix
index d5c50259eddb..58d4780028cc 100644
--- a/pkgs/by-name/gl/glibmm/package.nix
+++ b/pkgs/by-name/gl/glibmm/package.nix
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "C++ interface to the GLib library";
 
-    homepage = "https://gtkmm.org/";
+    homepage = "https://gitlab.gnome.org/GNOME/glibmm";
 
     license = lib.licenses.lgpl2Plus;
 
