From: "Verantor" <56546640+Verantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix maintainers syntax because I am stupid in nautilus-admin-gtk4
Date: Tue, 10 Feb 2026 13:50:10 +0000
Message-ID: <489094.patch.8e3d6c3308eb@nixpkgs.nixlore.dev>
In-Reply-To: <489094@nixpkgs.nixlore.dev>
References: <489094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489094/commits/8e3d6c3308ebd67dc37263c2b47098d1acc7e89a
X-GitHub-Login: Verantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nautilus-admin-gtk4/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/nautilus-admin-gtk4/package.nix b/pkgs/by-name/na/nautilus-admin-gtk4/package.nix
index 087406f95f55..fafc0dcf76da 100644
--- a/pkgs/by-name/na/nautilus-admin-gtk4/package.nix
+++ b/pkgs/by-name/na/nautilus-admin-gtk4/package.nix
@@ -54,6 +54,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/MacTavishAO/nautilus-admin-gtk4";
     license = licenses.gpl3;
     platforms = platforms.linux;
-    maintainers = with lib.maintainers; [ "verantor" ];
+    maintainers = with lib.maintainers; [ verantor ];
   };
 })
