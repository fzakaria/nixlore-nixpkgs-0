From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wayfirePlugins: add comments for some aliases
Date: Thu, 13 Nov 2025 11:40:13 +0000
Message-ID: <461212.patch.991dd4ae8c9a@nixpkgs.nixlore.dev>
In-Reply-To: <461212@nixpkgs.nixlore.dev>
References: <461212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461212/commits/991dd4ae8c9acc5b7ad69d5b392e4d1537a5d6f9
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/wayfire/plugins.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/window-managers/wayfire/plugins.nix b/pkgs/applications/window-managers/wayfire/plugins.nix
index 4835e498c388..0ea3bf7cd866 100644
--- a/pkgs/applications/window-managers/wayfire/plugins.nix
+++ b/pkgs/applications/window-managers/wayfire/plugins.nix
@@ -17,8 +17,8 @@ lib.makeScope pkgs.newScope (
 )
 // lib.optionalAttrs config.allowAliases {
   firedecor = throw "wayfirePlugins.firedecor has been removed as it is unmaintained and no longer used by mate-wayland-session."; # Added 2025-09-03
-  focus-request = throw "wayfirePlugins.focus-request is now included with wayfirePlugins.wayfire-plugins-extra";
-  wayfire-shadows = throw "wayfirePlugins.wayfire-shadows is now included with wayfirePlugins.wayfire-plugins-extra";
-  windecor = throw "wayfirePlugins.windecor has been removed as it is unmaintained";
-  wwp-switcher = throw "wayfirePlugins.wwp-switcher has been removed as it is unmaintained";
+  focus-request = throw "wayfirePlugins.focus-request is now included with wayfirePlugins.wayfire-plugins-extra"; # Added 2025-11-09
+  wayfire-shadows = throw "wayfirePlugins.wayfire-shadows is now included with wayfirePlugins.wayfire-plugins-extra"; # Added 2025-11-09
+  windecor = throw "wayfirePlugins.windecor has been removed as it is unmaintained"; # Added 2025-11-09
+  wwp-switcher = throw "wayfirePlugins.wwp-switcher has been removed as it is unmaintained"; # Added 2025-11-09
 }
