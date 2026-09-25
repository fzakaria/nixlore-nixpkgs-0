From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] mm-common: fix homepage
Date: Fri, 25 Sep 2026 22:34:11 +0000
Message-ID: <566993.patch.61c8f8a820bf@nixpkgs.nixlore.dev>
In-Reply-To: <566993@nixpkgs.nixlore.dev>
References: <566993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566993/commits/61c8f8a820bfbe4b8470ce095572be702379415c
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mm/mm-common/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mm/mm-common/package.nix b/pkgs/by-name/mm/mm-common/package.nix
index b1f3765c829a..d2ed39dd3206 100644
--- a/pkgs/by-name/mm/mm-common/package.nix
+++ b/pkgs/by-name/mm/mm-common/package.nix
@@ -48,7 +48,7 @@ stdenv.mkDerivation rec {
       control repository. An installation of mm-common is not required for
       building tarball releases, unless configured to use maintainer-mode.
     '';
-    homepage = "https://www.gtkmm.org";
+    homepage = "https://gitlab.gnome.org/GNOME/mm-common";
     license = lib.licenses.gpl2Plus;
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.linux;
