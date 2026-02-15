From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpressPackages.plugins.merge-minify-refresh: 2.12 -> 2.15
Date: Sun, 15 Feb 2026 11:30:41 +0000
Message-ID: <490636.patch.f8642f2c37da@nixpkgs.nixlore.dev>
In-Reply-To: <490636@nixpkgs.nixlore.dev>
References: <490636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490636/commits/f8642f2c37da14f94df546365fd547fd70e3a295
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2026-24384

Closes #482975.

https://github.com/Launch-Interactive/Merge-Minify-Refresh/compare/2.13...2.15

Not-cherry-picked-because: upgrade on stable is bundled with other packages
---
 pkgs/servers/web-apps/wordpress/packages/plugins.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index a28e1d4d8561..fc8a57b4539b 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -114,10 +114,10 @@
     "version": "5.10.1"
   },
   "merge-minify-refresh": {
-    "path": "merge-minify-refresh/trunk",
-    "rev": "3126978",
-    "sha256": "1xrr7ddriagd8hh6f0n9bkfqsc32rvzb9prbrh1r1k6qr84z0pi6",
-    "version": "2.12"
+    "path": "merge-minify-refresh/tags/2.15",
+    "rev": "3432380",
+    "sha256": "13p324apg3rpb3ssr8d1kmbm51i2bmpn4z6xzardsl10nw79yy1f",
+    "version": "2.15"
   },
   "opengraph": {
     "path": "opengraph/tags/2.0.2",
