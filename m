From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] wordpressPackages.plugins.enable-mastodon-apps: init
Date: Thu, 16 Apr 2026 06:24:23 +0000
Message-ID: <510492.patch.71defbe56b20@nixpkgs.nixlore.dev>
In-Reply-To: <510492@nixpkgs.nixlore.dev>
References: <510492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510492/commits/71defbe56b20560f71ff900f9386502c90196ccd
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
index 4c39dd55c4a7..f22e36dce9c6 100644
--- a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
@@ -10,6 +10,7 @@
 , "co-authors-plus": "gpl2Plus"
 , "disable-xml-rpc": "gpl2Plus"
 , "embed-extended": "gpl2Plus"
+, "enable-mastodon-app": "gpl2Only"
 , "friends": "gpl2Only"
 , "gutenberg": "gpl2Plus"
 , "hcaptcha-for-forms-and-more": "gpl2Only"
