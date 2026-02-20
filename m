From: "Matteo Pacini" <m+github@matteopacini.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wordpressPackages.plugins.hcaptcha-for-forms-and-more: CVE-2026-25315 fix
Date: Fri, 20 Feb 2026 15:26:59 +0000
Message-ID: <492496.patch.ed853c82816f@nixpkgs.nixlore.dev>
In-Reply-To: <492496@nixpkgs.nixlore.dev>
References: <492496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492496/commits/ed853c82816f47473024390f69b7b47d273eef34
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 6a52f49b9ef26ec1ea29710435eab67df0f6aa40)
---
 pkgs/servers/web-apps/wordpress/packages/plugins.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/web-apps/wordpress/packages/plugins.json b/pkgs/servers/web-apps/wordpress/packages/plugins.json
index a28e1d4d8561..25047385989d 100644
--- a/pkgs/servers/web-apps/wordpress/packages/plugins.json
+++ b/pkgs/servers/web-apps/wordpress/packages/plugins.json
@@ -66,10 +66,10 @@
     "version": "20.6.0"
   },
   "hcaptcha-for-forms-and-more": {
-    "path": "hcaptcha-for-forms-and-more/tags/4.12.0",
-    "rev": "3265103",
-    "sha256": "0b8blf03g8vaw1i22rl3swknyqwq28bv8fmk2fd6a64phrsbdpvj",
-    "version": "4.12.0"
+    "path": "hcaptcha-for-forms-and-more/tags/4.23.0",
+    "rev": "3456290",
+    "sha256": "222ae768d76ba2e447185619357e5adc0282f14451534b11dcd6a2358f0d212e",
+    "version": "4.23.0"
   },
   "hello-dolly": {
     "path": "hello-dolly/tags/1.7.2",
