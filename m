From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] emacs.pkgs.nu-mode: 20250211.1243 -> 20260913.1919
Date: Sun, 13 Sep 2026 04:10:45 +0000
Message-ID: <562769.patch.2d56dc88b3ca@nixpkgs.nixlore.dev>
In-Reply-To: <562769@nixpkgs.nixlore.dev>
References: <562769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562769/commits/2d56dc88b3ca69cedc3e3f675138e65c542cb3a0
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes[1] build with Emacs 31.

[1]: https://github.com/pyluyten/emacs-nu/issues/40
---
 .../emacs/elisp-packages/recipes-archive-melpa.json    | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 2d524035f342..2e3ad15800d5 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -90859,9 +90859,9 @@
   "fetcher": "github",
   "repo": "pyluyten/emacs-nu",
   "unstable": {
-   "version": [
-    20250211,
-    1243
+  "version": [
+    20260913,
+    1919
    ],
    "deps": [
     "ace-window",
@@ -90871,8 +90871,8 @@
     "undo-tree",
     "which-key"
    ],
-   "commit": "6510bc3f22e921aeb8ef3190bca1f432acc2870e",
-   "sha256": "0i636xql6s9fg9ggs5a1j70bsn6qgabdhqdic8vmxy1sjggiv2g7"
+   "commit": "157c414bb451a84fc4add88c328da33ef76058fc",
+   "sha256": "0rlpazzkxa4jhq0a3gh314sfylc0n030a7m0miblj78hi6h7zw1r"
   }
  },
  {
