From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] wordpress_6_9: 6.9.7 -> 6.9.8
Date: Sun, 13 Sep 2026 22:56:38 +0000
Message-ID: <563030.patch.8492b04dd0ac@nixpkgs.nixlore.dev>
In-Reply-To: <563030@nixpkgs.nixlore.dev>
References: <563030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563030/commits/8492b04dd0ac3ca73cb8bab1e7c211c3f626e2ab
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/09/wordpress-7-1-1-maintenance-and-security-release/
Release notes: https://wordpress.org/documentation/wordpress-version/version-7-1-1/

(cherry picked from commit 43bd25a891a2ca8b1d149f2aae2a8131e1167e35)
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 7eae28a3388a..53d624e30ae3 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -10,8 +10,8 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     hash = "sha256-U4jnqPpGLDLkHOXKu3luIijNGHtrgNFdBpqNXm7NPgU=";
   };
   wordpress_6_9 = {
-    version = "6.9.7";
-    hash = "sha256-Ef1l7Mv03V3l7LNyS1X5LFbWweqWdJf+k3S83XpvvaY=";
+    version = "6.9.8";
+    hash = "sha256-QSJH6Jfg13yGmL5rKF+CMwRnhhDvulg6sWpBnUnVWvU=";
   };
   wordpress_7_0 = {
     version = "7.0.5";
