From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] emacs.pkgs.consult-gh: 20260623.1820 -> 20260625.257
Date: Wed, 24 Jun 2026 18:03:26 +0000
Message-ID: <535032.patch.925344930a9f@nixpkgs.nixlore.dev>
In-Reply-To: <535032@nixpkgs.nixlore.dev>
References: <535032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535032/commits/925344930a9f797e80078c6cc165ff6d0609a9d9
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes an elisp error in consult-gh and fixes the build of
consult-gh-nerd-icons.
---
 .../emacs/elisp-packages/recipes-archive-melpa.json       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index c519bfd62a0a..b88d499f82a9 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -19702,8 +19702,8 @@
   "repo": "armindarvish/consult-gh",
   "unstable": {
    "version": [
-    20260623,
-    1820
+    20260625,
+    257
    ],
    "deps": [
     "consult",
@@ -19711,8 +19711,8 @@
     "ox-gfm",
     "yaml"
    ],
-   "commit": "7b0fba0dc81a446c95cd39fa2a6adcd39501df9d",
-   "sha256": "18bmk52z2fx23mnbg8c8cv78fp68l958j2zkhk7wxcip7zzjnr7q"
+   "commit": "7042619362cd47314d3d0f706fa9cac5bf07950c",
+   "sha256": "0xa7z2zhz44i2fhgiag3a96jkhz71z294qfnphqjxw96cqcq3mb7"
   },
   "stable": {
    "version": [
