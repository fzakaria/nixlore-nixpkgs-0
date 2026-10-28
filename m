From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wordpress_6_9: 6.9.10 -> 6.9.11
Date: Wed, 28 Oct 2026 18:14:41 +0000
Message-ID: <580176.patch.104f5092b929@nixpkgs.nixlore.dev>
In-Reply-To: <580176@nixpkgs.nixlore.dev>
References: <580176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580176/commits/104f5092b92999255cd9d3aa082db45c24bbaab3
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/10/wordpress-7-1-4/
Release notes: https://wordpress.org/documentation/wordpress-version/version-7-1-4/
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index f95b908d82ce..8f74636e6544 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -2,8 +2,8 @@
 builtins.mapAttrs (_: callPackage ./generic.nix) rec {
   wordpress = wordpress_7_1;
   wordpress_6_9 = {
-    version = "6.9.10";
-    hash = "sha256-ocDcEuInHGr6q/Mp1a96l2+NLIxZJ3MXiluq6vwtT0o=";
+    version = "6.9.11";
+    hash = "sha256-uHDQc9FdRXM3O87pYbnuzsixBjqr8mM1vZZImLDXcQo=";
   };
   wordpress_7_0 = {
     version = "7.0.8";
