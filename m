From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/33] electron-source.electron_44: 44.7.0 -> 44.7.2
Date: Fri, 09 Oct 2026 08:28:30 +0000
Message-ID: <572052.patch.0e4953adbc95@nixpkgs.nixlore.dev>
In-Reply-To: <572052@nixpkgs.nixlore.dev>
References: <572052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572052/commits/0e4953adbc957c9640902233b972450fe0f3fbd6
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v44.7.2
- Diff: https://github.com/electron/electron/compare/refs/tags/v44.7.0...v44.7.2

(cherry picked from commit 797ba9a07427d00c887071a66e432e385ba3f217)
---
 pkgs/development/tools/electron/info.json | 26 +++++++++++------------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index dbc9286307e4..7e9c808241e7 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2896,7 +2896,7 @@
         "version": "43.7.11"
     },
     "44": {
-        "chrome": "152.0.7977.130",
+        "chrome": "152.0.7977.149",
         "chromium": {
             "deps": {
                 "gn": {
@@ -2905,15 +2905,15 @@
                     "version": "0-unstable-2026-07-23"
                 }
             },
-            "version": "152.0.7977.130"
+            "version": "152.0.7977.149"
         },
         "chromium_npm_hash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg=",
         "deps": {
             "src": {
                 "args": {
-                    "hash": "sha256-I0LvCx4iUpbruXGa8kbyOEgQq4sInyyF+ozfDbAp5UQ=",
+                    "hash": "sha256-hGjd8i2ESBREWG5lekdtEK5CVFjxT3Po7NRG1PvD3xM=",
                     "postFetch": "rm -rf $(find $out/third_party/blink/web_tests ! -name BUILD.gn -mindepth 1 -maxdepth 1); rm -r $out/content/test/data; rm -rf $out/courgette/testdata; rm -r $out/extensions/test/data; rm -r $out/media/test/data; ",
-                    "tag": "152.0.7977.130",
+                    "tag": "152.0.7977.149",
                     "url": "https://chromium.googlesource.com/chromium/src.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -2960,10 +2960,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-rSRqH31akFsn2zrFoLM2RMf9SIaWa+ePWwzkWGSAzH4=",
+                    "hash": "sha256-HkV7zfjl6BbMVowgNBtHl8DZVVSgSMjQFOn37qPxA60=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v44.7.0"
+                    "tag": "v44.7.2"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -2993,8 +2993,8 @@
             },
             "src/third_party/angle": {
                 "args": {
-                    "hash": "sha256-rEp5z7bjis6rBrS4vWJgjZj1+/sKu8ver/1BzaZy7eA=",
-                    "rev": "616f6f041eac83bc09e107dc9af7230e0c10cf52",
+                    "hash": "sha256-YRPVefAR1xcqWJApIYb9ynGfwTtoRhhj6a6GpSIVykM=",
+                    "rev": "6c47c4b6dae794245a23a16b3826efc09ebdefd0",
                     "url": "https://chromium.googlesource.com/angle/angle.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -3972,8 +3972,8 @@
             },
             "src/third_party/skia": {
                 "args": {
-                    "hash": "sha256-n++JuZJUJgALhCXjYNXcqHIKjDnHz+m5t3y8ghU9P4U=",
-                    "rev": "e8efd15f214a4d59b427f55f7769b6dbbb09bbcc",
+                    "hash": "sha256-eXQ9FXOKVzVpXjDUFdkO4e3YRcgSHDszbM2nsZDHTXw=",
+                    "rev": "f593e0fb883333745ab2c8568c1449a60904b244",
                     "url": "https://skia.googlesource.com/skia.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4304,8 +4304,8 @@
             },
             "src/v8": {
                 "args": {
-                    "hash": "sha256-HtR74oqywVwpqDAw6U6wLj0Q8t8WlRhcuEeEwoiPfX4=",
-                    "rev": "fedd021b538607860f9c56e5c193ad8dcd4f2bb1",
+                    "hash": "sha256-Oohc8euPVyridd0SMjRd8vdsIJgrzfSYfN9LM/dtT3Y=",
+                    "rev": "55f2189ccf587e664e289e900d8ed99dfff2acfa",
                     "url": "https://chromium.googlesource.com/v8/v8.git"
                 },
                 "fetcher": "fetchFromGitiles"
@@ -4382,6 +4382,6 @@
         },
         "modules": "149",
         "node": "24.21.0",
-        "version": "44.7.0"
+        "version": "44.7.2"
     }
 }
