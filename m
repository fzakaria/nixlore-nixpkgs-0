From: "yaya" <github@uwu.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/31] electron-source.electron_42: 42.7.1 -> 42.9.3
Date: Fri, 21 Aug 2026 14:45:29 +0000
Message-ID: <555084.patch.197911fc4984@nixpkgs.nixlore.dev>
In-Reply-To: <555084@nixpkgs.nixlore.dev>
References: <555084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555084/commits/197911fc4984906369a54cb78b28939274e83b44
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Changelog: https://github.com/electron/electron/releases/tag/v42.9.3
- Diff: https://github.com/electron/electron/compare/refs/tags/v42.7.1...v42.9.3

(cherry picked from commit 4a9d9b4cd29831e59b9af199a67d20a7a8e8409c)
---
 pkgs/development/tools/electron/info.json | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/tools/electron/info.json b/pkgs/development/tools/electron/info.json
index 2dee37e9cecf..951f46479a6a 100644
--- a/pkgs/development/tools/electron/info.json
+++ b/pkgs/development/tools/electron/info.json
@@ -56,10 +56,10 @@
             },
             "src/electron": {
                 "args": {
-                    "hash": "sha256-1EUoEiND6qF+Lj+SEXvJe5zP5uLnvGEU7GRATk4h1J4=",
+                    "hash": "sha256-RGgR1Gi8EtRfuNQ86Q3y0a+ys0Um3ilmuykKtq6BHVI=",
                     "owner": "electron",
                     "repo": "electron",
-                    "tag": "v42.7.1"
+                    "tag": "v42.9.3"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -409,10 +409,10 @@
             },
             "src/third_party/electron_node": {
                 "args": {
-                    "hash": "sha256-jlyRCBNU4YV5NKwsibJFcp7dRerfDlNFoCjWU1H1aqE=",
+                    "hash": "sha256-Pecc7wFTAcQmeCsXN6RGTuO1Wqyei+ChbpsJ7yBRHJI=",
                     "owner": "nodejs",
                     "repo": "node",
-                    "tag": "v24.18.0"
+                    "tag": "v24.18.1"
                 },
                 "fetcher": "fetchFromGitHub"
             },
@@ -1410,8 +1410,8 @@
             }
         },
         "modules": "146",
-        "node": "24.18.0",
-        "version": "42.7.1"
+        "node": "24.18.1",
+        "version": "42.9.3"
     },
     "43": {
         "chrome": "150.0.7871.129",
