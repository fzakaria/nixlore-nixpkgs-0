From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnomeExtensions: remove unused `xdg-user-dirs` input for overrides
Date: Mon, 26 Oct 2026 00:17:25 +0000
Message-ID: <579029.patch.6a9647a806a7@nixpkgs.nixlore.dev>
In-Reply-To: <579029@nixpkgs.nixlore.dev>
References: <579029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579029/commits/6a9647a806a76eea76471d2b03d951b8d1042bc6
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/extensionOverrides.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/extensionOverrides.nix b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
index c6cef048d93a..16478b058711 100644
--- a/pkgs/desktops/gnome/extensions/extensionOverrides.nix
+++ b/pkgs/desktops/gnome/extensions/extensionOverrides.nix
@@ -30,7 +30,6 @@
   xdg-utils,
   gtk4,
   desktop-file-utils,
-  xdg-user-dirs,
   libglycin,
   libglycin-gtk4,
 }:
