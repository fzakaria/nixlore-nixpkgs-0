From: "Bart Oostveen" <bart@bartoostveen.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] wordpress_*: add bartoostveen as a maintainer
Date: Fri, 22 May 2026 19:22:34 +0000
Message-ID: <523127.patch.18efcbed8d98@nixpkgs.nixlore.dev>
In-Reply-To: <523127@nixpkgs.nixlore.dev>
References: <523127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523127/commits/18efcbed8d98481ded121c6ac0f1d2bde06ef770
X-GitHub-Login: bartoostveen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
