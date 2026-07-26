From: "Summer Tea" <zestypurple@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] freecad: add acuteaangle to maintainers
Date: Sun, 26 Jul 2026 09:55:48 +0000
Message-ID: <545893.patch.d9ec8ea40b42@nixpkgs.nixlore.dev>
In-Reply-To: <545893@nixpkgs.nixlore.dev>
References: <545893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545893/commits/d9ec8ea40b4242164756360fc7720a7e71e357b4
X-GitHub-Login: acuteaangle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I use this program and am subscribed to releases and security alerts
upstream; I'd be happy to assist in keeping this up to date and tested :)
---
 pkgs/by-name/fr/freecad/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fr/freecad/package.nix b/pkgs/by-name/fr/freecad/package.nix
index a5721ad5e37a..0a150cb57fe0 100644
--- a/pkgs/by-name/fr/freecad/package.nix
+++ b/pkgs/by-name/fr/freecad/package.nix
@@ -209,6 +209,7 @@ freecad-utils.makeCustomizable (
       maintainers = with lib.maintainers; [
         srounce
         grimmauld
+        acuteaangle
       ];
       platforms = lib.platforms.linux;
       mainProgram = "freecad";
