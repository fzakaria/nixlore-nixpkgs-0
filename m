From: "Verantor" <56546640+Verantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update pkgs/by-name/na/nautilus-admin-gtk4/package.nix
Date: Tue, 10 Feb 2026 13:50:08 +0000
Message-ID: <489094.patch.1261886c6606@nixpkgs.nixlore.dev>
In-Reply-To: <489094@nixpkgs.nixlore.dev>
References: <489094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489094/commits/1261886c660607f34af8711ee900de59198c643e
X-GitHub-Login: Verantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

now with verantor(me) as a maintainer

Co-authored-by: Felix Bühler <Stunkymonkey@users.noreply.github.com>
---
 pkgs/by-name/na/nautilus-admin-gtk4/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/nautilus-admin-gtk4/package.nix b/pkgs/by-name/na/nautilus-admin-gtk4/package.nix
index 413e7a5763f7..fafc0dcf76da 100644
--- a/pkgs/by-name/na/nautilus-admin-gtk4/package.nix
+++ b/pkgs/by-name/na/nautilus-admin-gtk4/package.nix
@@ -54,6 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/MacTavishAO/nautilus-admin-gtk4";
     license = licenses.gpl3;
     platforms = platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ verantor ];
   };
 })
