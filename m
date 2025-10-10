From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] emacs.pkgs.blue: 20251009.1324 -> 20251010.1137
Date: Fri, 10 Oct 2025 05:02:15 +0000
Message-ID: <450556.patch.14c1bba56e2d@nixpkgs.nixlore.dev>
In-Reply-To: <450556@nixpkgs.nixlore.dev>
References: <450556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450556/commits/14c1bba56e2dc305eb51e24b3d5bd46bd1890da1
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bump fixes build failure of missing dependencies.

https://codeberg.org/lapislazuli/blue.el/issues/3
---
 .../emacs/elisp-packages/recipes-archive-melpa.json   | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 97abd0d7b4a9..3ddeb003e70c 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -8926,11 +8926,14 @@
   "repo": "lapislazuli/blue.el",
   "unstable": {
    "version": [
-    20251009,
-    1324
+    20251010,
+    1137
+   ],
+   "deps": [
+    "magit-section"
    ],
-   "commit": "67b058ca787bb173e0ae8becdf217e611759d36d",
-   "sha256": "00jx7mc3hg4887xsq3zsphna32qsy4jlqxiyn2py6ar36i6ngs9a"
+   "commit": "6f2162a0a8a94f76c22beeffa8b10f36579cc0d0",
+   "sha256": "1viiqaij9dbkn3qnbnwvq660swgzhnf2cn0rc662zk4ldhb88vqx"
   }
  },
  {
