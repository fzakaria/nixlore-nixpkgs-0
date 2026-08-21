From: "AhmedAmrNabil" <ahmedamr24680@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wordpressPackages.plugins.activitypub: init
Date: Fri, 21 Aug 2026 13:48:25 +0000
Message-ID: <555069.patch.9124e160ee71@nixpkgs.nixlore.dev>
In-Reply-To: <555069@nixpkgs.nixlore.dev>
References: <555069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555069/commits/9124e160ee710da42caa6ad3b85572a5d7d3771f
X-GitHub-Login: AhmedAmrNabil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/wordpress/packages/plugins.json       | 6 ++++++
 .../web-apps/wordpress/packages/wordpress-plugins.json      | 3 ++-
 2 files changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index 21ec26db92f5..aa8e14b3b081 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -1,4 +1,10 @@
 {
+  "activitypub": {
+    "path": "activitypub/tags/9.2.2",
+    "rev": "3642412",
+    "sha256": "1cq02p9fmz8mb0r7vrd7aak1xc4pxmnnmja1dw9471nbv9k68y51",
+    "version": "9.2.2"
+  },
   "add-widget-after-content": {
     "path": "add-widget-after-content/tags/2.5.4",
     "rev": "3548285",
diff --git a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
index 5c79cfe09fce..ef8baf567f96 100644
--- a/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/wordpress-plugins.json
@@ -1,5 +1,6 @@
 {
-  "add-widget-after-content": "gpl3Plus"
+  "activitypub": "mit"
+, "add-widget-after-content": "gpl3Plus"
 , "akismet": "gpl2Plus"
 , "antispam-bee": "gpl2Plus"
 , "async-javascript": "gpl2Plus"
