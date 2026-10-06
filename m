From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wordpress_6_7: 6.7.9 -> 6.7.10
Date: Tue, 06 Oct 2026 20:34:17 +0000
Message-ID: <571037.patch.7a074c0d069a@nixpkgs.nixlore.dev>
In-Reply-To: <571037@nixpkgs.nixlore.dev>
References: <571037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571037/commits/7a074c0d069ada7ca90ca014d13476bfe3d7c5dc
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/10/wordpress-7-1-3-maintenance-and-security-release/
Release notes: https://wordpress.org/documentation/wordpress-version/version-7-1-3/
Not-cherry-picked-because: package not in stable anymore
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index 3842a1d32661..d09cbd9cfdf7 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -2,8 +2,8 @@
 builtins.mapAttrs (_: callPackage ./generic.nix) rec {
   wordpress = wordpress_6_9;
   wordpress_6_7 = {
-    version = "6.7.9";
-    hash = "sha256-bvpXbX2A27vMqv6ES7qg5VZVRdWybipncJRURTHsc/0=";
+    version = "6.7.10";
+    hash = "sha256-+eHqMxMl9bwM+eQTdiPDH2AWgb1rNhvkqqzE/N9ZKJ8=";
   };
   wordpress_6_8 = {
     version = "6.8.11";
