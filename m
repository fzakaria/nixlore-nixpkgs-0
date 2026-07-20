From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] emacs.pkgs.uniline: 20260718.1006 -> 20260721.1504
Date: Mon, 20 Jul 2026 15:06:40 +0000
Message-ID: <543882.patch.8d5f70a07e4d@nixpkgs.nixlore.dev>
In-Reply-To: <543882@nixpkgs.nixlore.dev>
References: <543882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543882/commits/8d5f70a07e4dbbd0117e39d8e843b8c3696ad6fc
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes build.
---
 .../emacs/elisp-packages/recipes-archive-melpa.json       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 6d8c99b16c61..74789be8df6c 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -134907,14 +134907,14 @@
   "repo": "tbanel/uniline",
   "unstable": {
    "version": [
-    20260718,
-    1006
+    20260721,
+    1504
    ],
    "deps": [
     "hydra"
    ],
-   "commit": "35983966dc850cec03d37d3d98ff8fddd8f1d099",
-   "sha256": "0qmkr4a76hxxs8vm1fxrd2dahk7y6imympd8myd8m36rpx6110sn"
+   "commit": "dc31332675769a789da879608276ec7e5b964865",
+   "sha256": "1nb2slw8has9bs2xh78zdkhgadqslkgpvlc3iab89a50bpa2mdf1"
   }
  },
  {
