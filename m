From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] wordpress_6_8: 6.8.9 -> 6.8.10
Date: Tue, 22 Sep 2026 14:56:20 +0000
Message-ID: <565881.patch.1134ca6a45a9@nixpkgs.nixlore.dev>
In-Reply-To: <565881@nixpkgs.nixlore.dev>
References: <565881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565881/commits/1134ca6a45a9340c1f49645943ffdc92a4fc65d5
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/09/wordpress-7-1-2-release/
Release notes: https://wordpress.org/documentation/wordpress-version/version-7-1-2/
Fixes: GHSA-7hp8-65ch-5whp / CVE-2026-87902
Not-cherry-picked-because: not in unstable anymore
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 61cf21a81ab0..56def3d45eb3 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -6,8 +6,8 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     hash = "sha256-bvpXbX2A27vMqv6ES7qg5VZVRdWybipncJRURTHsc/0=";
   };
   wordpress_6_8 = {
-    version = "6.8.9";
-    hash = "sha256-+L2Cm6/Jvw1O64LcshYIvNgKuHtGT2eeSJQOSRkxW5g=";
+    version = "6.8.10";
+    hash = "sha256-B6Rh8L0foiV4cSUFS71KkMjEgXO9XT3chrZUeyuK+bQ=";
   };
   wordpress_6_9 = {
     version = "6.9.8";
