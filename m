From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] wordpress_6_7: 6.7.5 -> 6.7.8
Date: Sun, 13 Sep 2026 22:56:40 +0000
Message-ID: <563030.patch.476a1e1eb022@nixpkgs.nixlore.dev>
In-Reply-To: <563030@nixpkgs.nixlore.dev>
References: <563030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563030/commits/476a1e1eb0226b717302277702688b54e053da97
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/09/wordpress-7-1-1-maintenance-and-security-release/
Release notes: https://wordpress.org/documentation/wordpress-version/version-7-1-1/
Not-cherry-picked-because: not in unstable anymore
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index f1fa8cf48e67..67c036a040e3 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -2,8 +2,8 @@
 builtins.mapAttrs (_: callPackage ./generic.nix) rec {
   wordpress = wordpress_6_9;
   wordpress_6_7 = {
-    version = "6.7.5";
-    hash = "sha256-IS9B6kwjWLYLybmWG2Ym5+JAgFExMqhcEQsJJF2puXg=";
+    version = "6.7.8";
+    hash = "sha256-DqiJFwT+zKyWCpOp9ypEigQB7saRXmj434WUnQBv3MA=";
   };
   wordpress_6_8 = {
     version = "6.8.9";
