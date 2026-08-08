From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] emacs.pkgs.slack: 20260807.1358 -> 20260808.1935
Date: Sat, 08 Aug 2026 14:36:06 +0000
Message-ID: <550502.patch.673b83fbd458@nixpkgs.nixlore.dev>
In-Reply-To: <550502@nixpkgs.nixlore.dev>
References: <550502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550502/commits/673b83fbd458d5f22322ef95ca960b2d807e3b9b
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes https://github.com/emacs-slack/emacs-slack/issues/655.
---
 .../emacs/elisp-packages/recipes-archive-melpa.json       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index c841ddfd320f..5e36d08ececd 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -122078,8 +122078,8 @@
   "repo": "emacs-slack/emacs-slack",
   "unstable": {
    "version": [
-    20260807,
-    1358
+    20260808,
+    1935
    ],
    "deps": [
     "alert",
@@ -122091,8 +122091,8 @@
     "ts",
     "websocket"
    ],
-   "commit": "8cd7d72bcc82bbb433e3ba5865e0dcb931c82738",
-   "sha256": "1yc3qcpjj4gkdx3j5k9lwgh5s8f2q9xvp4ls78rp2j93wb5zl2zj"
+   "commit": "90dc2b9e9aae1c6be47b16ca2948dced265eb7c2",
+   "sha256": "06qcxw553vdx5vr8ag8rc5c2a3ianpxaz7gav6apk5nwljwsjw9j"
   }
  },
  {
