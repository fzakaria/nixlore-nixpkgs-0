From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wordpress_6_7: 6.7.11 -> 6.7.12
Date: Wed, 18 Nov 2026 18:14:33 +0000
Message-ID: <590017.patch.2e7b1d38648d@nixpkgs.nixlore.dev>
In-Reply-To: <590017@nixpkgs.nixlore.dev>
References: <590017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590017/commits/2e7b1d38648da74a5648ae23a94218db72fecf41
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/11/wordpress-7-1-5-release/
Changelog: https://wordpress.org/documentation/wordpress-version/version-7-1-5/
Not-cherry-picked-because: package not in unstable anymore
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index acf2709922db..05b9a8305c8e 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -2,8 +2,8 @@
 builtins.mapAttrs (_: callPackage ./generic.nix) rec {
   wordpress = wordpress_6_9;
   wordpress_6_7 = {
-    version = "6.7.11";
-    hash = "sha256-r42LPAPO28vl3UFc8xb7JFX6rcJpL/gopU2CjxyESL4=";
+    version = "6.7.12";
+    hash = "sha256-agTS5/Y6AcNvStBCrLjXAGTV8p20Q8GPsQV3u9I8hbw=";
   };
   wordpress_6_8 = {
     version = "6.8.13";
