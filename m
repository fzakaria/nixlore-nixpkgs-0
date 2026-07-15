From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wordpress_*: add bartoostveen as a maintainer
Date: Wed, 15 Jul 2026 20:53:57 +0000
Message-ID: <542360.patch.083bc21dff03@nixpkgs.nixlore.dev>
In-Reply-To: <542360@nixpkgs.nixlore.dev>
References: <542360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542360/commits/083bc21dff03bacd6ccbe59105d7ecf7c7256465
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 18efcbed8d98481ded121c6ac0f1d2bde06ef770)
---
 pkgs/servers/web-apps/wordpress/generic.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/wordpress/generic.nix b/pkgs/servers/web-apps/wordpress/generic.nix
index 1bb1076e760b..a3c16a3349ff 100644
--- a/pkgs/servers/web-apps/wordpress/generic.nix
+++ b/pkgs/servers/web-apps/wordpress/generic.nix
@@ -54,7 +54,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://wordpress.org";
     description = "Open source software you can use to create a beautiful website, blog, or app";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ basvandijk ];
+    maintainers = with lib.maintainers; [
+      bartoostveen
+      basvandijk
+    ];
     platforms = lib.platforms.all;
   };
 })
