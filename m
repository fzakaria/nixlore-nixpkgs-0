From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wordpress_6_7: 6.7.10 -> 6.7.11
Date: Wed, 28 Oct 2026 18:19:09 +0000
Message-ID: <580178.patch.df74d0a845ee@nixpkgs.nixlore.dev>
In-Reply-To: <580178@nixpkgs.nixlore.dev>
References: <580178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580178/commits/df74d0a845eee5a2f04ca6f56fe59e8e5ed979ee
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/10/wordpress-7-1-4/
Release notes: https://wordpress.org/documentation/wordpress-version/version-7-1-4/
Not-cherry-picked-because: package not in stable anymore
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 726ef741b49f..3ab296a2903c 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -2,8 +2,8 @@
 builtins.mapAttrs (_: callPackage ./generic.nix) rec {
   wordpress = wordpress_6_9;
   wordpress_6_7 = {
-    version = "6.7.10";
-    hash = "sha256-+eHqMxMl9bwM+eQTdiPDH2AWgb1rNhvkqqzE/N9ZKJ8=";
+    version = "6.7.11";
+    hash = "sha256-r42LPAPO28vl3UFc8xb7JFX6rcJpL/gopU2CjxyESL4=";
   };
   wordpress_6_8 = {
     version = "6.8.12";
