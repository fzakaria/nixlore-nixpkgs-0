From: "Marien Zwart" <marienz@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.polymode: 20260302.1043 -> 20260505.1803
Date: Sun, 13 Sep 2026 04:52:06 +0000
Message-ID: <562773.patch.687328ca20cc@nixpkgs.nixlore.dev>
In-Reply-To: <562773@nixpkgs.nixlore.dev>
References: <562773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562773/commits/687328ca20cc9bc376339c350f661e307a2a2ae7
X-GitHub-Login: marienz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The version of polymode in the 26.05 release contains a change that
breaks poly-R (see https://github.com/polymode/polymode/pull/359): it
fails to build with "Uneven number of key/definition pairs". This change
was reverted upstream (https://github.com/polymode/polymode/pull/367).

Backport the polymode bump from nixpkgs master to 26.05 to pick up this
revert (there were no other changes to polymode).

This is a manual backport of the polymode change from commit
f5ec9fd507eb84f1c79b1421e57e1ea7b05ad601 on master.

Not-cherry-picked-because: not bumping the entire epkgs set
---
 .../emacs/elisp-packages/recipes-archive-melpa.json       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 4487c767c79c..869f42d2305c 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -106568,11 +106568,11 @@
   "repo": "polymode/polymode",
   "unstable": {
    "version": [
-    20260302,
-    1043
+    20260505,
+    1803
    ],
-   "commit": "4604f55cc020c75562526fb76b723e5e242c97c0",
-   "sha256": "1g36ss0ms12ah84dxdbdw0kim6wymrf2hmpsvd7lnszc19ip6zf9"
+   "commit": "8cb72fa5dcc0d98746c680043dc121edc7621e3a",
+   "sha256": "02vzq5v6kykw389lymgb5cri8h4p3rwjbwg67zkhbd1mrfa9525g"
   },
   "stable": {
    "version": [
