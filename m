From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] wordpress_6_8: 6.8.8 -> 6.8.9
Date: Sun, 13 Sep 2026 22:56:39 +0000
Message-ID: <563030.patch.22868ff51ca4@nixpkgs.nixlore.dev>
In-Reply-To: <563030@nixpkgs.nixlore.dev>
References: <563030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563030/commits/22868ff51ca4ea4c9412830ce203650c1b1ff992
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
index 53d624e30ae3..f1fa8cf48e67 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -6,8 +6,8 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     hash = "sha256-IS9B6kwjWLYLybmWG2Ym5+JAgFExMqhcEQsJJF2puXg=";
   };
   wordpress_6_8 = {
-    version = "6.8.8";
-    hash = "sha256-U4jnqPpGLDLkHOXKu3luIijNGHtrgNFdBpqNXm7NPgU=";
+    version = "6.8.9";
+    hash = "sha256-+L2Cm6/Jvw1O64LcshYIvNgKuHtGT2eeSJQOSRkxW5g=";
   };
   wordpress_6_9 = {
     version = "6.9.8";
