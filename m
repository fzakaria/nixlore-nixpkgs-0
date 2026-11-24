From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc: update for 27.05
Date: Tue, 24 Nov 2026 18:38:13 +0000
Message-ID: <592671.patch.ec4fe7d98212@nixpkgs.nixlore.dev>
In-Reply-To: <592671@nixpkgs.nixlore.dev>
References: <592671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592671/commits/ec4fe7d98212a3f35943c759ab0505d6ab3083f1
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 .github/ISSUE_TEMPLATE/01_bug_report.yml      |  3 ++-
 .../ISSUE_TEMPLATE/02_bug_report_darwin.yml   |  3 ++-
 .../ISSUE_TEMPLATE/03_bug_report_nixos.yml    |  3 ++-
 .github/ISSUE_TEMPLATE/04_build_failure.yml   |  3 ++-
 .github/ISSUE_TEMPLATE/05_update_request.yml  |  3 ++-
 .github/ISSUE_TEMPLATE/06_module_request.yml  |  3 ++-
 doc/redirects.json                            | 24 +++++++++++++++++++
 doc/release-notes/release-notes.md            |  1 +
 doc/release-notes/rl-2705.section.md          |  2 +-
 nixos/doc/manual/redirects.json               | 15 ++++++++++++
 .../doc/manual/release-notes/release-notes.md |  1 +
 .../manual/release-notes/rl-2705.section.md   |  2 +-
 12 files changed, 55 insertions(+), 8 deletions(-)

diff --git a/.github/ISSUE_TEMPLATE/01_bug_report.yml b/.github/ISSUE_TEMPLATE/01_bug_report.yml
index 446c7a2d3f9a..0be982667c64 100644
--- a/.github/ISSUE_TEMPLATE/01_bug_report.yml
+++ b/.github/ISSUE_TEMPLATE/01_bug_report.yml
@@ -35,7 +35,8 @@ body:
         If you are using an older version, please update to the latest stable version and check if the issue persists before continuing this bug report.
       options:
         - "Please select a version."
-        - "- Unstable (26.11)"
+        - "- Unstable (27.05)"
+        - "- Beta (26.11)"
         - "- Stable (26.05)"
       default: 0
     validations:
diff --git a/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml b/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
index ad309af0b1ca..8b30d1e109e2 100644
--- a/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
+++ b/.github/ISSUE_TEMPLATE/02_bug_report_darwin.yml
@@ -35,7 +35,8 @@ body:
         If you are using an older version, please update to the latest stable version and check if the issue persists before continuing this bug report.
       options:
         - "Please select a version."
-        - "- Unstable (26.11)"
+        - "- Unstable (27.05)"
+        - "- Beta (26.11)"
         - "- Stable (26.05)"
       default: 0
     validations:
diff --git a/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml b/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
index 4e084dde3246..ab335a192326 100644
--- a/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
+++ b/.github/ISSUE_TEMPLATE/03_bug_report_nixos.yml
@@ -35,7 +35,8 @@ body:
         If you are using an older version, please update to the latest stable version and check if the issue persists before continuing this bug report.
       options:
         - "Please select a version."
-        - "- Unstable (26.11)"
+        - "- Unstable (27.05)"
+        - "- Beta (26.11)"
         - "- Stable (26.05)"
       default: 0
     validations:
diff --git a/.github/ISSUE_TEMPLATE/04_build_failure.yml b/.github/ISSUE_TEMPLATE/04_build_failure.yml
index fca7254928ad..b9db28fca685 100644
--- a/.github/ISSUE_TEMPLATE/04_build_failure.yml
+++ b/.github/ISSUE_TEMPLATE/04_build_failure.yml
@@ -37,7 +37,8 @@ body:
         If you are purposefully trying to build an ancient version of a package in an older Nixpkgs, please coordinate with the [NixOS Archivists](https://matrix.to/#/#archivists:nixos.org).
       options:
         - "Please select a version."
-        - "- Unstable (26.11)"
+        - "- Unstable (27.05)"
+        - "- Beta (26.11)"
         - "- Stable (26.05)"
       default: 0
     validations:
diff --git a/.github/ISSUE_TEMPLATE/05_update_request.yml b/.github/ISSUE_TEMPLATE/05_update_request.yml
index eb1df4997de5..54d3c729263c 100644
--- a/.github/ISSUE_TEMPLATE/05_update_request.yml
+++ b/.github/ISSUE_TEMPLATE/05_update_request.yml
@@ -37,7 +37,8 @@ body:
         If the package has been updated in unstable, but you believe the update should be backported to the stable release of Nixpkgs, please file the '**Request: backport to stable**' form instead.
       options:
         - "Please select a version."
-        - "- Unstable (26.11)"
+        - "- Unstable (27.05)"
+        - "- Beta (26.11)"
         - "- Stable (26.05)"
       default: 0
     validations:
diff --git a/.github/ISSUE_TEMPLATE/06_module_request.yml b/.github/ISSUE_TEMPLATE/06_module_request.yml
index 08fa364f751a..67b3dbcd6932 100644
--- a/.github/ISSUE_TEMPLATE/06_module_request.yml
+++ b/.github/ISSUE_TEMPLATE/06_module_request.yml
@@ -35,7 +35,8 @@ body:
         If you are using an older or stable version, please update to the latest **unstable** version and check if the module still does not exist before continuing this request.
       options:
         - "Please select a version."
-        - "- Unstable (26.11)"
+        - "- Unstable (27.05)"
+        - "- Beta (26.11)"
         - "- Stable (26.05)"
       default: 0
     validations:
diff --git a/doc/redirects.json b/doc/redirects.json
index ae323013a2f7..c9a894bffd84 100644
--- a/doc/redirects.json
+++ b/doc/redirects.json
@@ -509,6 +509,30 @@
   "chap-overlays": [
     "index.html#chap-overlays"
   ],
+  "sec-nixpkgs-release-27.05": [
+    "release-notes.html#sec-nixpkgs-release-27.05"
+  ],
+  "sec-nixpkgs-release-27.05-highlights": [
+    "release-notes.html#sec-nixpkgs-release-27.05-highlights"
+  ],
+  "sec-nixpkgs-release-27.05-incompatibilities": [
+    "release-notes.html#sec-nixpkgs-release-27.05-incompatibilities"
+  ],
+  "sec-nixpkgs-release-27.05-lib": [
+    "release-notes.html#sec-nixpkgs-release-27.05-lib"
+  ],
+  "sec-nixpkgs-release-27.05-lib-breaking": [
+    "release-notes.html#sec-nixpkgs-release-27.05-lib-breaking"
+  ],
+  "sec-nixpkgs-release-27.05-lib-deprecations": [
+    "release-notes.html#sec-nixpkgs-release-27.05-lib-deprecations"
+  ],
+  "sec-nixpkgs-release-27.05-lib-additions-improvements": [
+    "release-notes.html#sec-nixpkgs-release-27.05-lib-additions-improvements"
+  ],
+  "sec-nixpkgs-release-27.05-notable-changes": [
+    "release-notes.html#sec-nixpkgs-release-27.05-notable-changes"
+  ],
   "sec-nixpkgs-release-26.11": [
     "release-notes.html#sec-nixpkgs-release-26.11"
   ],
diff --git a/doc/release-notes/release-notes.md b/doc/release-notes/release-notes.md
index bda2b806078c..0d03827afaa9 100644
--- a/doc/release-notes/release-notes.md
+++ b/doc/release-notes/release-notes.md
@@ -3,6 +3,7 @@
 This section lists the release notes for each stable version of Nixpkgs and the current unstable revision.
 
 ```{=include=} sections
+rl-2705.section.md
 rl-2611.section.md
 rl-2605.section.md
 rl-2511.section.md
diff --git a/doc/release-notes/rl-2705.section.md b/doc/release-notes/rl-2705.section.md
index b79171f41fac..726bae1b482c 100644
--- a/doc/release-notes/rl-2705.section.md
+++ b/doc/release-notes/rl-2705.section.md
@@ -1,4 +1,4 @@
-# Nixpkgs 27.05 (2027.05/??) {#sec-nixpkgs-release-27.05}
+# Nixpkgs 27.05 ("Axolotl", 2027.05/??) {#sec-nixpkgs-release-27.05}
 
 ## Highlights {#sec-nixpkgs-release-27.05-highlights}
 <!-- To avoid merge conflicts, consider adding your item at an arbitrary place in the list instead. -->
diff --git a/nixos/doc/manual/redirects.json b/nixos/doc/manual/redirects.json
index 48bb89262e87..18e838bc3b12 100644
--- a/nixos/doc/manual/redirects.json
+++ b/nixos/doc/manual/redirects.json
@@ -2599,6 +2599,21 @@
   "ch-release-notes": [
     "release-notes.html#ch-release-notes"
   ],
+  "sec-release-27.05": [
+    "release-notes.html#sec-release-27.05"
+  ],
+  "sec-release-27.05-highlights": [
+    "release-notes.html#sec-release-27.05-highlights"
+  ],
+  "sec-release-27.05-new-modules": [
+    "release-notes.html#sec-release-27.05-new-modules"
+  ],
+  "sec-release-27.05-incompatibilities": [
+    "release-notes.html#sec-release-27.05-incompatibilities"
+  ],
+  "sec-release-27.05-notable-changes": [
+    "release-notes.html#sec-release-27.05-notable-changes"
+  ],
   "sec-release-26.11": [
     "release-notes.html#sec-release-26.11"
   ],
diff --git a/nixos/doc/manual/release-notes/release-notes.md b/nixos/doc/manual/release-notes/release-notes.md
index 7dec36a86930..ed923dfc00d0 100644
--- a/nixos/doc/manual/release-notes/release-notes.md
+++ b/nixos/doc/manual/release-notes/release-notes.md
@@ -3,6 +3,7 @@
 This section lists the release notes for each stable version of NixOS and current unstable revision.
 
 ```{=include=} sections
+rl-2705.section.md
 rl-2611.section.md
 rl-2605.section.md
 rl-2511.section.md
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index 3b7a3b31f544..76f1668290f3 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -1,4 +1,4 @@
-# Release 27.05 (2027.05/??) {#sec-release-27.05}
+# Release 27.05 ("Axolotl", 2027.05/??) {#sec-release-27.05}
 
 ## Highlights {#sec-release-27.05-highlights}
 
