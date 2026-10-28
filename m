From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] wordpress_7_1: 7.1.3 -> 7.1.4
Date: Wed, 28 Oct 2026 18:19:05 +0000
Message-ID: <580178.patch.5215034a90c7@nixpkgs.nixlore.dev>
In-Reply-To: <580178@nixpkgs.nixlore.dev>
References: <580178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580178/commits/5215034a90c7b9e15d70e89df60f711063d1340f
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Announcement: https://wordpress.org/news/2026/10/wordpress-7-1-4/
Release notes: https://wordpress.org/documentation/wordpress-version/version-7-1-4/

(cherry picked from commit fb11717b714a2dd0e78b2359569ada5dabb6483c)
---
 pkgs/servers/web-apps/wordpress/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
index d09cbd9cfdf7..ad7a3f3d1250 100644
--- a/pkgs/servers/web-apps/wordpress/default.nix
+++ b/pkgs/servers/web-apps/wordpress/default.nix
@@ -18,7 +18,7 @@ builtins.mapAttrs (_: callPackage ./generic.nix) rec {
     hash = "sha256-5PEraQhT5M9lqmdNAYU21cRqWGmDE8WZfKDF0sa4ug0=";
   };
   wordpress_7_1 = {
-    version = "7.1.3";
-    hash = "sha256-0qCay2oV47nEcdclV3U8Jm1vQaee0Zv+BMv+SeKDsqU=";
+    version = "7.1.4";
+    hash = "sha256-iB5TpGgf8s2RFlGxHMze3lrkd93wdlr11qGoshmh2DU=";
   };
 }
