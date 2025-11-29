From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] emacsPackages.nordic-night: 20251129.409 -> 20250624.1732
Date: Sat, 29 Nov 2025 21:42:49 +0000
Message-ID: <466392.patch.fff0a6c850e3@nixpkgs.nixlore.dev>
In-Reply-To: <466392@nixpkgs.nixlore.dev>
References: <466392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466392/commits/fff0a6c850e39f46ef06412eb0821544749bd9a8
X-GitHub-Login: stupidcomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This downgrade fixes build. Downgrade because the author deleted some
commits and force-pushed[1].

[1]: https://codeberg.org/ashton314/nordic-night/issues/7
---
 .../emacs/elisp-packages/recipes-archive-melpa.json       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index b7220e5c3a22..dac08861f790 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -86660,11 +86660,11 @@
   "repo": "ashton314/nordic-night",
   "unstable": {
    "version": [
-    20251129,
-    409
+    20250624,
+    1732
    ],
-   "commit": "5d35f9c9da0ab7138b0a4897daaf52d78f4a1a37",
-   "sha256": "1l2k4xd2bcnbsyj733ry2p8vqr39rrdypzapsrg8hcp86zcnvk1p"
+   "commit": "a500ccc22fab22b291dfbddc8c534e665ae144f9",
+   "sha256": "03h3q9kwq3ss89hbs8ahl8xxafnx1fx3cdfidz3hbh5nm7ycz08l"
   },
   "stable": {
    "version": [
