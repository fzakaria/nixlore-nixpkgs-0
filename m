From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wordpress_7_0: 7.0.5 -> 7.0.6
Date: Tue, 22 Sep 2026 14:50:34 +0000
Message-ID: <565880.patch.f9d6b0dd2176@nixpkgs.nixlore.dev>
In-Reply-To: <565880@nixpkgs.nixlore.dev>
References: <565880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565880/commits/f9d6b0dd217650fd145869496994ec0dc4df688f
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/09/wordpress-7-1-2-release/
Release notes: https://wordpress.org/documentation/wordpress-version/version-7-1-2/
Fixes: GHSA-7hp8-65ch-5whp / CVE-2026-87902
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index f2967243454a..71c4e8df2b06 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -6,8 +6,8 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     hash = "sha256-MiMbmsvnY6hhOOi7t7XE8/EjvsnWX8OJi8s7ZFBqc1g=";
   };
   wordpress_7_0 = {
-    version = "7.0.5";
-    hash = "sha256-DnEkM7Bi78lg0gVlu5seFEKdCq2eUUYUvHLA3Yg717k=";
+    version = "7.0.6";
+    hash = "sha256-W+/iSslL8f8YKSoaHzD9DHEbAJ+Rz9ytqo/rbgr6dc0=";
   };
   wordpress_7_1 = {
     version = "7.1.1";
