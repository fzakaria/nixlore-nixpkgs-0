From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] wordpressPackages.plugins.polls-for-activitypub: init
Date: Fri, 21 Aug 2026 13:48:26 +0000
Message-ID: <555069.patch.360897378d56@nixpkgs.nixlore.dev>
In-Reply-To: <555069@nixpkgs.nixlore.dev>
References: <555069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555069/commits/360897378d56bfa70bfde6681a1728f1d107bf17
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/wordpress/packages/plugins.json       | 6 ++++++
 .../web-apps/wordpress/packages/wordpress-plugins.json      | 1 +
 2 files changed, 7 insertions(+)

diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index aa8e14b3b081..9cec4f6334d7 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -131,6 +131,12 @@
     "sha256": "0g98qgl1svf6jcybbqih466hp2w0ckjgbgwz6cl6ljr6fghk68k8",
     "version": "2.0.2"
   },
+  "polls-for-activitypub": {
+    "path": "polls-for-activitypub/tags/1.0.11",
+    "rev": "3631874",
+    "sha256": "0s45a8zj94jrgvingw6k4sdmsdkqqq9xvl2x1hcbhi4qik5syfjw",
+    "version": "1.0.11"
+  },
   "simple-login-captcha": {
     "path": "simple-login-captcha/tags/1.3.6",
     "rev": "3549724",
diff --git a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
index ef8baf567f96..da0408d110af 100644
--- a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
@@ -21,6 +21,7 @@
 , "mailpoet": "gpl3Only"
 , "merge-minify-refresh": "gpl2Plus"
 , "opengraph": "asl20"
+, "polls-for-activitypub": "agpl3Only"
 , "simple-login-captcha": "gpl2Plus"
 , "simple-mastodon-verification": "gpl2Plus"
 , "sqlite-database-integration": "gpl2Plus"
