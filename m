From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nextcloud32Apps: add files_linkeditor
Date: Sun, 01 Mar 2026 13:20:17 +0000
Message-ID: <495516.patch.778af10a6210@nixpkgs.nixlore.dev>
In-Reply-To: <495516@nixpkgs.nixlore.dev>
References: <495516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495516/commits/778af10a6210d376df88aeb08e53c6fc778730e5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 69bfbe4b3f464778e9563caf1152105a453758d7)
---
 pkgs/servers/nextcloud/packages/32.json             | 10 ++++++++++
 pkgs/servers/nextcloud/packages/nextcloud-apps.json |  1 +
 2 files changed, 11 insertions(+)

diff --git a/pkgs/servers/nextcloud/packages/32.json b/pkgs/servers/nextcloud/packages/32.json
index d86a0d6f6b1d..6163a7e4a2f1 100644
--- a/pkgs/servers/nextcloud/packages/32.json
+++ b/pkgs/servers/nextcloud/packages/32.json
@@ -109,6 +109,16 @@
       "agpl"
     ]
   },
+  "files_linkeditor": {
+    "hash": "sha256-KCrCtciMc2CfTK2AbjWGgwK35/8H0MZmV8ay7BtOHYI=",
+    "url": "https://github.com/te-online/nextcloud-app-releases/raw/main/files_linkeditor/v1.1.23/files_linkeditor.tar.gz",
+    "version": "1.1.23",
+    "description": "### External web links in Nextcloud!\n* ✍️ **create and edit** .URL and .webloc links in the file view\n* 🌍 **open links** by clicking them and confirming you want to go to the external site\n* 📤 **works in public shares** so you can share links easily with others\n* 🔄 **sync your links** as .URL and .webloc are web links as created on most operating systems.\n\n_[View changelog](https://github.com/te-online/files_linkeditor/blob/main/CHANGELOG.md)_",
+    "homepage": "https://github.com/te-online/files_linkeditor",
+    "licenses": [
+      "agpl"
+    ]
+  },
   "files_retention": {
     "hash": "sha256-48fC7VDNZs2+qienMP5hBAWgRkm/i+Q2WXnrd8fz16Q=",
     "url": "https://github.com/nextcloud-releases/files_retention/releases/download/v3.0.0/files_retention-v3.0.0.tar.gz",
diff --git a/pkgs/servers/nextcloud/packages/nextcloud-apps.json b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
index b47def840713..14a277ef51b4 100644
--- a/pkgs/servers/nextcloud/packages/nextcloud-apps.json
+++ b/pkgs/servers/nextcloud/packages/nextcloud-apps.json
@@ -11,6 +11,7 @@
 , "deck": "agpl3Plus"
 , "end_to_end_encryption": "agpl3Plus"
 , "files_automatedtagging" : "agpl3Plus"
+, "files_linkeditor": "agpl3Plus"
 , "files_markdown": "agpl3Plus"
 , "files_mindmap": "agpl3Plus"
 , "files_retention": "agpl3Plus"
