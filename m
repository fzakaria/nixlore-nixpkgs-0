From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wordpress_6_9: 6.9.11 -> 6.9.12
Date: Wed, 18 Nov 2026 18:09:48 +0000
Message-ID: <590015.patch.67d3cc7d29e5@nixpkgs.nixlore.dev>
In-Reply-To: <590015@nixpkgs.nixlore.dev>
References: <590015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590015/commits/67d3cc7d29e53e5c5e707988327b8d1d6158fe39
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/11/wordpress-7-1-5-release/
Changelog: https://wordpress.org/documentation/wordpress-version/version-7-1-5/
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index cb11cea5b668..8a834d1b7c21 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -2,8 +2,8 @@
 builtins.mapAttrs (_: callPackage ./generic.nix) rec {
   wordpress = wordpress_7_1;
   wordpress_6_9 = {
-    version = "6.9.11";
-    hash = "sha256-uHDQc9FdRXM3O87pYbnuzsixBjqr8mM1vZZImLDXcQo=";
+    version = "6.9.12";
+    hash = "sha256-mjwLBMsFGG9rLK2VW9aw1wnqIZhUdsis5CX/0zb8tRM=";
   };
   wordpress_7_0 = {
     version = "7.0.9";
