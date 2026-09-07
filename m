From: "Alex Hammi" <45588834+AH-Hammi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Update to wxwidgets_3_3
Date: Mon, 07 Sep 2026 08:28:53 +0000
Message-ID: <560801.patch.64a0baa43f82@nixpkgs.nixlore.dev>
In-Reply-To: <560801@nixpkgs.nixlore.dev>
References: <560801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560801/commits/64a0baa43f82ba1f6572c0eb487bba4692349267
X-GitHub-Login: AH-Hammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Discussed at KiCON Europe, wxwidgets 3.3 is used in the appimage
https://gitlab.com/kicad/packaging/kicad-appimage/-/blob/main/configs/nightly.json
---
 pkgs/by-name/ki/kicad/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ki/kicad/package.nix b/pkgs/by-name/ki/kicad/package.nix
index e9fe9c2ea104..f7f1a5ee8953 100644
--- a/pkgs/by-name/ki/kicad/package.nix
+++ b/pkgs/by-name/ki/kicad/package.nix
@@ -12,7 +12,7 @@
   adwaita-icon-theme,
   dconf,
   gtk3,
-  wxwidgets_3_2,
+  wxwidgets_3_3,
   librsvg,
   cups,
   gsettings-desktop-schemas,
