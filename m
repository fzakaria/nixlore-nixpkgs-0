From: "Tobias Frischmann" <tobias.frischmann@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] euro-office-desktopeditors: remove gtk2 dependency
Date: Mon, 02 Nov 2026 20:02:07 +0000
Message-ID: <582388.patch.e4c172672280@nixpkgs.nixlore.dev>
In-Reply-To: <582388@nixpkgs.nixlore.dev>
References: <582388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582388/commits/e4c1726722802cccf69c7f1d32d686754d36b659
X-GitHub-Login: ToBinio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eu/euro-office-desktopeditors/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
index 5ea0c3e559dc..0ef60445e2b1 100644
--- a/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
+++ b/pkgs/by-name/eu/euro-office-desktopeditors/package.nix
@@ -22,7 +22,6 @@
   glibc,
   gsettings-desktop-schemas,
   gst_all_1,
-  gtk2,
   gtk3,
   libGL,
   libdrm,
@@ -117,7 +116,6 @@ let
       gsettings-desktop-schemas
       gst_all_1.gst-plugins-base
       gst_all_1.gstreamer
-      gtk2
       gtk3
       libdrm
       libgbm
