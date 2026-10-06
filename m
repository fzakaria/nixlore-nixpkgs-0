From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] wordpress_7_0: 7.0.6 -> 7.0.7
Date: Tue, 06 Oct 2026 20:28:45 +0000
Message-ID: <571035.patch.89b964490f4d@nixpkgs.nixlore.dev>
In-Reply-To: <571035@nixpkgs.nixlore.dev>
References: <571035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571035/commits/89b964490f4d3616447090322c5474a41562c462
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/10/wordpress-7-1-3-maintenance-and-security-release/
Release notes: https://wordpress.org/documentation/wordpress-version/version-7-1-3/
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 5217ea033add..6c251dedde41 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -6,8 +6,8 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     hash = "sha256-MiMbmsvnY6hhOOi7t7XE8/EjvsnWX8OJi8s7ZFBqc1g=";
   };
   wordpress_7_0 = {
-    version = "7.0.6";
-    hash = "sha256-W+/iSslL8f8YKSoaHzD9DHEbAJ+Rz9ytqo/rbgr6dc0=";
+    version = "7.0.7";
+    hash = "sha256-5PEraQhT5M9lqmdNAYU21cRqWGmDE8WZfKDF0sa4ug0=";
   };
   wordpress_7_1 = {
     version = "7.1.3";
