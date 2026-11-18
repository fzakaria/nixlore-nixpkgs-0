From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] wordpress_6_8: 6.8.12 -> 6.8.13
Date: Wed, 18 Nov 2026 18:14:32 +0000
Message-ID: <590017.patch.4978a0e7014c@nixpkgs.nixlore.dev>
In-Reply-To: <590017@nixpkgs.nixlore.dev>
References: <590017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590017/commits/4978a0e7014c05d004b1bdac1d8a212ab0677e73
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/11/wordpress-7-1-5-release/
Changelog: https://wordpress.org/documentation/wordpress-version/version-7-1-5/
Not-cherry-picked-because: package not in unstable anymore
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 11dc8251d23b..acf2709922db 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -6,8 +6,8 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     hash = "sha256-r42LPAPO28vl3UFc8xb7JFX6rcJpL/gopU2CjxyESL4=";
   };
   wordpress_6_8 = {
-    version = "6.8.12";
-    hash = "sha256-S91r7zisRvgKzA079obZZwi1pE2ra7ZqDJfTw9dANx4=";
+    version = "6.8.13";
+    hash = "sha256-3XtFDmMQx3ADaGkn+sLXgvcdrfe6lM2mt3ao1cf+ERM=";
   };
   wordpress_6_9 = {
     version = "6.9.12";
