From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tests.pkg-config: remove all tests that depend on gtk2 libraries
Date: Mon, 24 Aug 2026 23:11:03 +0000
Message-ID: <556247.patch.2b545f888ce1@nixpkgs.nixlore.dev>
In-Reply-To: <556247@nixpkgs.nixlore.dev>
References: <556247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556247/commits/2b545f888ce1aa28acc88075c57e4cd98d5927d1
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../top-level/pkg-config/pkg-config-data.json | 22 +------------------
 1 file changed, 1 insertion(+), 21 deletions(-)

diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
index e51a5cb41449..9d15a30eba04 100644
--- a/pkgs/top-level/pkg-config/pkg-config-data.json
+++ b/pkgs/top-level/pkg-config/pkg-config-data.json
@@ -209,11 +209,6 @@
         "freetype"
       ]
     },
-    "gdk-2.0": {
-      "attrPath": [
-        "gtk2"
-      ]
-    },
     "gdk-3.0": {
       "attrPath": [
         "gtk3"
@@ -224,11 +219,6 @@
         "gdk-pixbuf"
       ]
     },
-    "gdk-x11-2.0": {
-      "attrPath": [
-        "gtk2-x11"
-      ]
-    },
     "gdk-x11-3.0": {
       "attrPath": [
         "gtk3-x11"
@@ -314,21 +304,11 @@
         "glib"
       ]
     },
-    "gtk+-2.0": {
-      "attrPath": [
-        "gtk2"
-      ]
-    },
     "gtk+-3.0": {
       "attrPath": [
         "gtk3"
       ]
     },
-    "gtk+-x11-2.0": {
-      "attrPath": [
-        "gtk2-x11"
-      ]
-    },
     "gtksourceview-3.0": {
       "attrPath": [
         "gtksourceview3"
@@ -891,4 +871,4 @@
       ]
     }
   }
-}
\ No newline at end of file
+}
