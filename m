From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] wordpress_6_9: 6.9.7 -> 6.9.8
Date: Thu, 17 Sep 2026 20:57:55 +0000
Message-ID: <564339.patch.43bd25a891a2@nixpkgs.nixlore.dev>
In-Reply-To: <564339@nixpkgs.nixlore.dev>
References: <564339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564339/commits/43bd25a891a2ca8b1d149f2aae2a8131e1167e35
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/09/wordpress-7-1-1-maintenance-and-security-release/
Release notes: https://wordpress.org/documentation/wordpress-version/version-7-1-1/
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 047523a6f9e2..be128bd05d6d 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -2,8 +2,8 @@
 builtins.mapAttrs (_: callPackage ./generic.nix) rec {
   wordpress = wordpress_7_1;
   wordpress_6_9 = {
-    version = "6.9.7";
-    hash = "sha256-Ef1l7Mv03V3l7LNyS1X5LFbWweqWdJf+k3S83XpvvaY=";
+    version = "6.9.8";
+    hash = "sha256-QSJH6Jfg13yGmL5rKF+CMwRnhhDvulg6sWpBnUnVWvU=";
   };
   wordpress_7_0 = {
     version = "7.0.5";
