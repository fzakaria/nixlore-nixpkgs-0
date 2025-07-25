From: "Timucin Besken" <timucin@besken.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnomeExtensions: remove disable-unredirect alias
Date: Fri, 25 Jul 2025 20:32:00 +0000
Message-ID: <428444.patch.5d099282adce@nixpkgs.nixlore.dev>
In-Reply-To: <428444@nixpkgs.nixlore.dev>
References: <428444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428444/commits/5d099282adcea9667a07178b771f1a4f1d1ec8d7
X-GitHub-Login: TimP4w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/extensions/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/gnome/extensions/default.nix b/pkgs/desktops/gnome/extensions/default.nix
index da2a8b5d4c95..c952ca8d04d7 100644
--- a/pkgs/desktops/gnome/extensions/default.nix
+++ b/pkgs/desktops/gnome/extensions/default.nix
@@ -93,7 +93,6 @@ rec {
       // lib.optionalAttrs config.allowAliases {
         unite-shell = gnomeExtensions.unite; # added 2021-01-19
         arc-menu = gnomeExtensions.arcmenu; # added 2021-02-14
-        disable-unredirect = gnomeExtensions.disable-unredirect-fullscreen-windows; # added 2021-11-20
 
         icon-hider = throw "gnomeExtensions.icon-hider was removed on 2024-03-15. The extension has not received any updates since 2020/3.34.";
         nohotcorner = throw "gnomeExtensions.nohotcorner removed since 2019-10-09: Since 3.34, it is a part of GNOME Shell configurable through GNOME Tweaks.";
