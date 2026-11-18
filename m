From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wordpress_6_9: 6.9.11 -> 6.9.12
Date: Wed, 18 Nov 2026 18:14:31 +0000
Message-ID: <590017.patch.9414ed3f8feb@nixpkgs.nixlore.dev>
In-Reply-To: <590017@nixpkgs.nixlore.dev>
References: <590017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590017/commits/9414ed3f8feb1441c22f913238b9f10f501ebd81
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/11/wordpress-7-1-5-release/
Changelog: https://wordpress.org/documentation/wordpress-version/version-7-1-5/
(cherry picked from commit 67d3cc7d29e53e5c5e707988327b8d1d6158fe39)
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index c210b6456a0c..11dc8251d23b 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -10,8 +10,8 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     hash = "sha256-S91r7zisRvgKzA079obZZwi1pE2ra7ZqDJfTw9dANx4=";
   };
   wordpress_6_9 = {
-    version = "6.9.11";
-    hash = "sha256-uHDQc9FdRXM3O87pYbnuzsixBjqr8mM1vZZImLDXcQo=";
+    version = "6.9.12";
+    hash = "sha256-mjwLBMsFGG9rLK2VW9aw1wnqIZhUdsis5CX/0zb8tRM=";
   };
   wordpress_7_0 = {
     version = "7.0.9";
