From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] wordpress_7_1: 7.1.4 -> 7.1.5
Date: Wed, 18 Nov 2026 18:14:29 +0000
Message-ID: <590017.patch.f0da59df8e6a@nixpkgs.nixlore.dev>
In-Reply-To: <590017@nixpkgs.nixlore.dev>
References: <590017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590017/commits/f0da59df8e6a3795c28adc2f9486a56a43b54611
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/11/wordpress-7-1-5-release/
Changelog: https://wordpress.org/documentation/wordpress-version/version-7-1-5/
(cherry picked from commit fc6a84ca2a5b249fb24305597a7092c555e2819e)
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 3ab296a2903c..5398cb0b89e3 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -18,7 +18,7 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     hash = "sha256-TTrtbRfddyq6iiciJuYRYnzmW1MMgI21tmvSlaVN2yk=";
   };
   wordpress_7_1 = {
-    version = "7.1.4";
-    hash = "sha256-iB5TpGgf8s2RFlGxHMze3lrkd93wdlr11qGoshmh2DU=";
+    version = "7.1.5";
+    hash = "sha256-BThX2YDq7ocCxhfGhZSL7Lm+JSO6DcvJjk27IwA2fHk=";
   };
 }
