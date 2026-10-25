From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] tests.pkg-config: remove all tests that depend on pcre1
Date: Sun, 25 Oct 2026 16:50:18 +0000
Message-ID: <578893.patch.9e5b30a5b942@nixpkgs.nixlore.dev>
In-Reply-To: <578893@nixpkgs.nixlore.dev>
References: <578893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578893/commits/9e5b30a5b942a7e0a16d4d8d5bd2c9999b3d087b
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 pkgs/top-level/pkg-config/pkg-config-data.json | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/pkgs/top-level/pkg-config/pkg-config-data.json b/pkgs/top-level/pkg-config/pkg-config-data.json
index 47f758a91ffe..70e39cce95fb 100644
--- a/pkgs/top-level/pkg-config/pkg-config-data.json
+++ b/pkgs/top-level/pkg-config/pkg-config-data.json
@@ -453,11 +453,6 @@
         "libpcap"
       ]
     },
-    "libpcre": {
-      "attrPath": [
-        "pcre"
-      ]
-    },
     "libpcre2-16": {
       "attrPath": [
         "pcre2"
