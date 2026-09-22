From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wordpress_7_1: 7.1.1 -> 7.1.2
Date: Tue, 22 Sep 2026 14:56:23 +0000
Message-ID: <565881.patch.792fe716a673@nixpkgs.nixlore.dev>
In-Reply-To: <565881@nixpkgs.nixlore.dev>
References: <565881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565881/commits/792fe716a673cbc23109529fb9d735329c980dd2
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/09/wordpress-7-1-2-release/
Release notes: https://wordpress.org/documentation/wordpress-version/version-7-1-2/
Fixes: GHSA-7hp8-65ch-5whp / CVE-2026-87902

(cherry picked from commit c72f0cd411693c6b8a74a381bb57f5239afca6bd)
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index e3ea3ccd661f..fee5c20233d9 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -18,7 +18,7 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     hash = "sha256-W+/iSslL8f8YKSoaHzD9DHEbAJ+Rz9ytqo/rbgr6dc0=";
   };
   wordpress_7_1 = {
-    version = "7.1.1";
-    hash = "sha256-OZb+4TRI7xLgfp8Md9svZV/6G3zeccgKSWXTvx+5VrM=";
+    version = "7.1.2";
+    hash = "sha256-wMZmaJ1muHDYglUAu45ALtBN5SYCxhpvUWxiNrjJrGc=";
   };
 }
