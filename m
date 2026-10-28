From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wordpress_6_9: 6.9.10 -> 6.9.11
Date: Wed, 28 Oct 2026 18:19:07 +0000
Message-ID: <580178.patch.05422bcd8028@nixpkgs.nixlore.dev>
In-Reply-To: <580178@nixpkgs.nixlore.dev>
References: <580178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580178/commits/05422bcd80280beabbf95966c212829f876a8c66
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/10/wordpress-7-1-4/
Release notes: https://wordpress.org/documentation/wordpress-version/version-7-1-4/

(cherry picked from commit 104f5092b92999255cd9d3aa082db45c24bbaab3)
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index afc089d8c95a..470630233d16 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -10,8 +10,8 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     hash = "sha256-Bp5CyKey0hevB+uQrZqQVJ+8PWL799xdkVRA04c/kVk=";
   };
   wordpress_6_9 = {
-    version = "6.9.10";
-    hash = "sha256-ocDcEuInHGr6q/Mp1a96l2+NLIxZJ3MXiluq6vwtT0o=";
+    version = "6.9.11";
+    hash = "sha256-uHDQc9FdRXM3O87pYbnuzsixBjqr8mM1vZZImLDXcQo=";
   };
   wordpress_7_0 = {
     version = "7.0.8";
