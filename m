From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emacs.pkgs.swift-mode: 20260801.1244 -> 20260827.1241
Date: Sat, 29 Aug 2026 05:32:36 +0000
Message-ID: <557610.patch.41a80a3182d6@nixpkgs.nixlore.dev>
In-Reply-To: <557610@nixpkgs.nixlore.dev>
References: <557610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557610/commits/41a80a3182d6d54f60a8a560f8e38319e76b3349
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This includes a workaround[1] for Emacs bug#81717[2] which sometimes
crashes Emacs 31.

[1]: https://github.com/swift-emacs/swift-mode/pull/204
[2]: https://debbugs.gnu.org/cgi/bugreport.cgi?bug=81717
---
 .../emacs/elisp-packages/recipes-archive-melpa.json       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
index 5e36d08ececd..1ba19f2da796 100644
--- a/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
+++ b/pkgs/applications/editors/emacs/elisp-packages/recipes-archive-melpa.json
@@ -127462,11 +127462,11 @@
   "repo": "swift-emacs/swift-mode",
   "unstable": {
    "version": [
-    20260801,
-    1244
+    20260827,
+    1241
    ],
-   "commit": "610b2c24433c11c30a39a6799af69b10cd3bec97",
-   "sha256": "1qjkka6fx9sw14gzjqmyiny0z1mvcyyzmr74a96vndfbx576i9xp"
+   "commit": "bb4ef3a344a04ec97c8707ad8c5aadc2f446ad02",
+   "sha256": "1kv2m8lbdv71p7b6nqwfi5cbmda29faf24lx9hn472lkil95x5sx"
   },
   "stable": {
    "version": [
