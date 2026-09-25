From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/19] gtkmm: fix homepage
Date: Fri, 25 Sep 2026 22:34:12 +0000
Message-ID: <566993.patch.69f3afd1cc17@nixpkgs.nixlore.dev>
In-Reply-To: <566993@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993/commits/69f3afd1cc17148da088bc5979a7ea4177917446
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gt/gtkmm4/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gt/gtkmm4/package.nix b/pkgs/by-name/gt/gtkmm4/package.nix
index 62c759f438c2..f68769073f25 100644
--- a/pkgs/by-name/gt/gtkmm4/package.nix
+++ b/pkgs/by-name/gt/gtkmm4/package.nix
@@ -89,7 +89,7 @@ stdenv.mkDerivation (finalAttrs: {
       There's extensive documentation, including API reference and a
       tutorial.
     '';
-    homepage = "https://gtkmm.org/";
+    homepage = "https://gitlab.gnome.org/GNOME/gtkmm";
     license = lib.licenses.lgpl2Plus;
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.unix;
