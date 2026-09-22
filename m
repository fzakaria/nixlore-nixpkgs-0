From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] wordpress_6_9: 6.9.8 -> 6.9.9
Date: Tue, 22 Sep 2026 14:56:21 +0000
Message-ID: <565881.patch.71312df3859e@nixpkgs.nixlore.dev>
In-Reply-To: <565881@nixpkgs.nixlore.dev>
References: <565881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565881/commits/71312df3859e10645550e942ae9fc266b2f19a3a
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/09/wordpress-7-1-2-release/
Release notes: https://wordpress.org/documentation/wordpress-version/version-7-1-2/
Fixes: GHSA-7hp8-65ch-5whp / CVE-2026-87902

(cherry picked from commit 7ad3ada80d4b569b6f106d326cc28f9dd5b107e6)
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 56def3d45eb3..e462fbaca5ff 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -10,8 +10,8 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     hash = "sha256-B6Rh8L0foiV4cSUFS71KkMjEgXO9XT3chrZUeyuK+bQ=";
   };
   wordpress_6_9 = {
-    version = "6.9.8";
-    hash = "sha256-QSJH6Jfg13yGmL5rKF+CMwRnhhDvulg6sWpBnUnVWvU=";
+    version = "6.9.9";
+    hash = "sha256-MiMbmsvnY6hhOOi7t7XE8/EjvsnWX8OJi8s7ZFBqc1g=";
   };
   wordpress_7_0 = {
     version = "7.0.5";
