From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3: 3.14.8 -> 3.14.9
Date: Wed, 28 Oct 2026 17:55:37 +0000
Message-ID: <580160.patch.93e4b0f2ab71@nixpkgs.nixlore.dev>
In-Reply-To: <580160@nixpkgs.nixlore.dev>
References: <580160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580160/commits/93e4b0f2ab7123920c2877124025669918f5bbbb
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.python.org/release/3.14.9/whatsnew/changelog.html
---
 .../python/cpython/mimetypes.patch            | 34 ++++++++-----------
 .../interpreters/python/default.nix           |  4 +--
 2 files changed, 16 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/interpreters/python/cpython/mimetypes.patch b/pkgs/development/interpreters/python/cpython/mimetypes.patch
index 4ea700a1f2a7..183d9e71ca1d 100644
--- a/pkgs/development/interpreters/python/cpython/mimetypes.patch
+++ b/pkgs/development/interpreters/python/cpython/mimetypes.patch
@@ -1,23 +1,17 @@
-diff --git i/Lib/mimetypes.py w/Lib/mimetypes.py
-index f3343c8..ab5b886 100644
 --- i/Lib/mimetypes.py
 +++ w/Lib/mimetypes.py
-@@ -40,16 +40,8 @@
- ]
+@@ -49,13 +49,5 @@
+ else:
+     knownfiles = [
+-        "/etc/mime.types",
+-        "/etc/httpd/mime.types",                    # Mac OS X
+-        "/etc/httpd/conf/mime.types",               # Apache
+-        "/etc/apache/mime.types",                   # Apache 1
+-        "/etc/apache2/mime.types",                  # Apache 2
+-        "/usr/local/etc/httpd/conf/mime.types",
+-        "/usr/local/lib/netscape/mime.types",
+-        "/usr/local/etc/httpd/conf/mime.types",     # Apache 1.2
+-        "/usr/local/etc/mime.types",                # Apache 1.3
++        "@mime-types@/etc/mime.types",
+         ]
  
- knownfiles = [
--    "/etc/mime.types",
--    "/etc/httpd/mime.types",                    # Mac OS X
--    "/etc/httpd/conf/mime.types",               # Apache
--    "/etc/apache/mime.types",                   # Apache 1
--    "/etc/apache2/mime.types",                  # Apache 2
--    "/usr/local/etc/httpd/conf/mime.types",
--    "/usr/local/lib/netscape/mime.types",
--    "/usr/local/etc/httpd/conf/mime.types",     # Apache 1.2
--    "/usr/local/etc/mime.types",                # Apache 1.3
--    ]
-+    "@mime-types@/etc/mime.types",
-+]
- 
- inited = False
- _db = None
diff --git a/pkgs/development/interpreters/python/default.nix b/pkgs/development/interpreters/python/default.nix
index 96296c58a8b1..24349c418d99 100644
--- a/pkgs/development/interpreters/python/default.nix
+++ b/pkgs/development/interpreters/python/default.nix
@@ -20,10 +20,10 @@
         sourceVersion = {
           major = "3";
           minor = "14";
-          patch = "8";
+          patch = "9";
           suffix = "";
         };
-        hash = "sha256-wiFZBPArF1WW3Ek1FYUQT0vCA0HhxHN4smosJ0NgznM=";
+        hash = "sha256-4C2awhzr2m5GQ1NpdEqSxlzHzYZpaXaUEiz5f/rNHlM=";
       };
     };
 
