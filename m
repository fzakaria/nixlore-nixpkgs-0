From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] wordpress_7_0: 7.0.8 -> 7.0.9
Date: Wed, 18 Nov 2026 18:14:30 +0000
Message-ID: <590017.patch.e7cf16e36485@nixpkgs.nixlore.dev>
In-Reply-To: <590017@nixpkgs.nixlore.dev>
References: <590017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590017/commits/e7cf16e36485f49c2d9ccc5842601e24d53fa2cb
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/11/wordpress-7-1-5-release/
Changelog: https://wordpress.org/documentation/wordpress-version/version-7-1-5/
(cherry picked from commit ef950f44b9b25cf3881880ebdb5fb56ef8b97b65)
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 5398cb0b89e3..c210b6456a0c 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -14,8 +14,8 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     hash = "sha256-uHDQc9FdRXM3O87pYbnuzsixBjqr8mM1vZZImLDXcQo=";
   };
   wordpress_7_0 = {
-    version = "7.0.8";
-    hash = "sha256-TTrtbRfddyq6iiciJuYRYnzmW1MMgI21tmvSlaVN2yk=";
+    version = "7.0.9";
+    hash = "sha256-eGvy/Hst+g4sxdeDOx42C/7DBNVrroQWJrW7mGPlrIw=";
   };
   wordpress_7_1 = {
     version = "7.1.5";
