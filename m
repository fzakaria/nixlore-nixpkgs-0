From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] electron-source.electron_45: 45.3.4 -> 45.4.1
Date: Mon, 23 Nov 2026 10:52:11 +0000
Message-ID: <592075.patch.b34c22e42a09@nixpkgs.nixlore.dev>
In-Reply-To: <592075@nixpkgs.nixlore.dev>
References: <592075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592075/commits/b34c22e42a09406ab87f6f9d050eabb4527adb66
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v45.4.1
- Diff: https://github.com/electron/electron/compare/refs/tags/v45.3.4...v45.4.1

(cherry picked from commit fd224c265d1597dd687cbed7c5036e0a1347024b)
---
 pkgs/development/tools/electron/info.json | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index f75201631c80..ba49db35d656 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -2991,10 +2991,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-d4tlK8gW1zduVaP8jr1/kVgLgdh5tP5VeNJl6dRj3yc=",
+                    "hash": "sha256-YJ8ZzGHAxbxsObw/+J2D48/qQwiQRRCrot6z+Gx3F9s=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v45.3.4"
+                    "tag": "v45.4.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -4342,7 +4342,7 @@
             }
         },
         "electron_yarn_data": {
-            "hash": "sha256-Gtjd/IhN4+idrjsvaoRCdEJ0VLeNhFw/qFu6UYKBPBA=",
+            "hash": "sha256-5iPN4a4IdGVhebiW5Z33OlbNA9auRPTKVUB8OjEqfy8=",
             "missing_hashes": {
                 "@napi-rs/canvas-android-arm64@npm:0.1.100": "6f6f512ab503625ec24466fe12d71f621629a0fe905d0f5e7732a566305d08b34f1e8eee00a5f0da52782c9bafed8a791d79f4c486e9aba4e6c4d83525827681",
                 "@napi-rs/canvas-darwin-arm64@npm:0.1.100": "4e0b54bc7f01970de7f41063d219a9e72da96ab7974975e0e80a914593794417e85f83499cd0d3459ab417483df47931696274d5dafcd6299e3d1a569d2af192",
@@ -4458,6 +4458,6 @@
         },
         "modules": "150",
         "node": "24.22.3",
-        "version": "45.3.4"
+        "version": "45.4.1"
     }
 }
