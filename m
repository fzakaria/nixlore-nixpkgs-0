From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] electron-source.electron_43: 43.8.3 -> 43.8.6
Date: Wed, 11 Nov 2026 09:15:23 +0000
Message-ID: <586630.patch.cc00288bfd1d@nixpkgs.nixlore.dev>
In-Reply-To: <586630@nixpkgs.nixlore.dev>
References: <586630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586630/commits/cc00288bfd1da2f70f34d90c65244cd422ea34d0
X-GitHub-Login: Peronia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v43.8.6
- Diff: https://github.com/electron/electron/compare/refs/tags/v43.8.3...v43.8.6

(cherry picked from commit 2399638ebbc476dc06ddf6e25adad3be7a05f1f6)
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 8c6c387eab15..5abfe02292e3 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -64,10 +64,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-adUyEUqbjAEfBYxBPaeRPDtoTkwuBGMHIR6YZJ5e6qE=",
+                    "hash": "sha256-tYRu9rtvRyUP+NtxneNQZA/VZPkM3KPP3QnNknJNnjw=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v43.8.3"
+                    "tag": "v43.8.6"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -409,10 +409,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-055FP6A2CjODxhrh2R4csRsiTNOIsxnuC9zWjTP9U34=",
+                    "hash": "sha256-I+ArwuoobibS6JxQ1tTP63B8e7yrv6xqp+R+GXs7NOE=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.22.0"
+                    "tag": "v24.22.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1443,8 +1443,8 @@
             }
         },
         "modules": "148",
-        "node": "24.22.0",
-        "version": "43.8.3"
+        "node": "24.22.1",
+        "version": "43.8.6"
     },
     "44": {
         "chrome": "152.0.7977.167",
