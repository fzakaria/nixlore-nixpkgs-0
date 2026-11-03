From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gnome-color-manager: enable structuredAttrs
Date: Tue, 03 Nov 2026 22:57:35 +0000
Message-ID: <582871.patch.5232f75de453@nixpkgs.nixlore.dev>
In-Reply-To: <582871@nixpkgs.nixlore.dev>
References: <582871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582871/commits/5232f75de45341276acd4235a5b87055ae5cfe07
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gn/gnome-color-manager/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gn/gnome-color-manager/package.nix b/pkgs/by-name/gn/gnome-color-manager/package.nix
index f19e36c3aa64..430d6a4b3a38 100644
--- a/pkgs/by-name/gn/gnome-color-manager/package.nix
+++ b/pkgs/by-name/gn/gnome-color-manager/package.nix
@@ -44,6 +44,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
 
   passthru = {
     updateScript = gnome.updateScript {
