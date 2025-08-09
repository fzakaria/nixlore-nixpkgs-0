From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] electron-source.electron_37: 37.2.5 -> 37.2.6
Date: Sat, 09 Aug 2025 23:28:17 +0000
Message-ID: <432382.patch.d0f4243c265a@nixpkgs.nixlore.dev>
In-Reply-To: <432382@nixpkgs.nixlore.dev>
References: <432382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432382/commits/d0f4243c265a50320759333e70d0c3fb4b4fc71d
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v37.2.6
- Diff: https://github.com/electron/electron/compare/refs/tags/v37.2.5...v37.2.6

(cherry picked from commit 9289eb7d42b4ee79bc389dbe24cc477a6c1591fc)
---
 pkgs/development/tools/electron/info.json | 22 +++++++++++-----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 55c54f08c4fc..13aa8d2762f8 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2634,7 +2634,7 @@
         "version": "36.7.3"
     },
     "37": {
-        "chrome": "138.0.7204.168",
+        "chrome": "138.0.7204.185",
         "chromium": {
             "deps": {
                 "gn": {
@@ -2644,15 +2644,15 @@
                     "version": "2025-05-21"
                 }
             },
-            "version": "138.0.7204.168"
+            "version": "138.0.7204.185"
         },
         "chromium_npm_hash": "sha256-8d5VTHutv51libabhxv7SqPRcHfhVmGDSOvTSv013rE=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-mQvwY05iCLfwJxIQAL20PZ0k67Z7prxyIedQujtdHxw=",
+                    "hash": "sha256-ak77DywFKuMOKy+N73rTBFBMdv1wRJ8kSQCmB4lH+Nk=",
                     "postFetch": "rm -r $out/third_party/blink/web_tests; rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "138.0.7204.168",
+                    "tag": "138.0.7204.185",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2691,10 +2691,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-GPUQz5Ni1FovBcHEWl1ONx2ZKFsLDweMgMxo/CjZ+zs=",
+                    "hash": "sha256-goJ68k58a4XFoXuWAqFhSLoVooK/n3IGOzyVgGlyrfM=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v37.2.5"
+                    "tag": "v37.2.6"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2988,8 +2988,8 @@
             },
             "src/third_party/devtools-frontend/src": {
                 "args": {
-                    "hash": "sha256-50KQk54JwwRS3ENUjB0QedQYFuwmkv9oxytfuNDTVPo=",
-                    "rev": "a718e86b3dc6f1ba3c8cc8092cd79b401d428cfc",
+                    "hash": "sha256-DwkvDbYKdHfpfKXYaszcK/54Zi2Q52dd9QAUR+Ex+b4=",
+                    "rev": "634ef4ab735f8fc717eb17935d5a0f1b9831d852",
                     "url": "https://chromium.googlesource.com/devtools/devtools-frontend"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3954,8 +3954,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-n4/Lf5ZawqUY0QHF2jYl3JPPx9Br/wzVmtqnMvq3Vzk=",
-                    "rev": "f5036f509b5e147cccb298a069c40827f3d5edd6",
+                    "hash": "sha256-/2cw/iZ9zbCMMiANUfsWpxYUzA3FDfUIrjoJh/jc0XI=",
+                    "rev": "54f355e9ad22c93162d7d9d94c849c729d64bee7",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3964,6 +3964,6 @@
         "electron_yarn_hash": "1lzjbq2r81hlzrhr7rxdfjq6z4h3k1106azn7mraj00d91cyp0af",
         "modules": "136",
         "node": "22.17.1",
-        "version": "37.2.5"
+        "version": "37.2.6"
     }
 }
