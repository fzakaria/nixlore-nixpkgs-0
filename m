From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium,chromedriver: 155.0.8059.39 -> 155.0.8059.79
Date: Wed, 14 Oct 2026 00:29:05 +0000
Message-ID: <573832.patch.dfa08cad8789@nixpkgs.nixlore.dev>
In-Reply-To: <573832@nixpkgs.nixlore.dev>
References: <573832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573832/commits/dfa08cad8789bb8417ce8bd1cac801c7c66f3f1b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/10/stable-channel-update-for-desktop_01668083673.html

This update includes 37 security fixes.

CVEs:
CVE-2026-110152 CVE-2026-110149 CVE-2026-110136 CVE-2026-110161
CVE-2026-110165 CVE-2026-110148 CVE-2026-110151 CVE-2026-110162
CVE-2026-110170 CVE-2026-110160 CVE-2026-110143 CVE-2026-110146
CVE-2026-110150 CVE-2026-110156 CVE-2026-110137 CVE-2026-110140
CVE-2026-110158 CVE-2026-110145 CVE-2026-110159 CVE-2026-110144
CVE-2026-110153 CVE-2026-110166 CVE-2026-110169 CVE-2026-110168
CVE-2026-110139 CVE-2026-110172 CVE-2026-110164 CVE-2026-110163
CVE-2026-110141 CVE-2026-110138 CVE-2026-110157 CVE-2026-110147
CVE-2026-110154 CVE-2026-110155 CVE-2026-110167 CVE-2026-110171
CVE-2026-110142

(cherry picked from commit a3fd85e95837ce5d2e879357445c6eb5cd02d280)
---
 .../networking/browsers/chromium/info.json    | 28 +++++++++----------
 1 file changed, 14 insertions(+), 14 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 26423e9238df..2b05ed5c5c90 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -1,10 +1,10 @@
 {
   "chromium": {
-    "version": "155.0.8059.39",
+    "version": "155.0.8059.79",
     "chromedriver": {
-      "version": "155.0.8059.40",
-      "hash_darwin": "sha256-jfX8ve0hx1+FJx4mBDcUSix0R5sgAhHDRvtUbtUdZgc=",
-      "hash_darwin_aarch64": "sha256-Z5wOTOthma3piHk/Q4158wgofu0WHhFTh9pN8oegg6A="
+      "version": "155.0.8059.80",
+      "hash_darwin": "sha256-85PrE47g9hsjzMnPxqYTmzIqSsvLV4P9B548Ad7sD3k=",
+      "hash_darwin_aarch64": "sha256-mWLY8TTam1wqDds/31So8B4utycx+blnOr8Wcry3yP4="
     },
     "deps": {
       "depot_tools": {
@@ -21,8 +21,8 @@
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "3ff7ac5a9224be9156d7f8703a06e22890aafd34",
-        "hash": "sha256-G8I4DeA17uNidommQpCj9HcezEirS0gBoEq5wWFV9Dk=",
+        "rev": "a49e2e3d4addfd84e765b52afe230bedb81096db",
+        "hash": "sha256-3iqVSNJNhGaKk3IfObX0lSKOnbmu+FLPqDb5X0+j4es=",
         "recompress": true
       },
       "src/third_party/clang-format/script": {
@@ -92,8 +92,8 @@
       },
       "src/third_party/angle": {
         "url": "https://chromium.googlesource.com/angle/angle.git",
-        "rev": "170484eea03a4255a388072add4232e1fadfbee4",
-        "hash": "sha256-6bR/INO0WmuqSnu2eeE2EY6Ms3lV/trpZVyweg5GA18="
+        "rev": "cccf60cde32c911b017a315b82235df61da5057b",
+        "hash": "sha256-tL63N8GeRSzJzArRqGAUhc+MwuDKPGdWGL2PkdLE1TI="
       },
       "src/third_party/angle/third_party/glmark2/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glmark2/glmark2",
@@ -432,8 +432,8 @@
       },
       "src/third_party/crabbyavif/src": {
         "url": "https://chromium.googlesource.com/external/github.com/webmproject/CrabbyAvif.git",
-        "rev": "ad8f13ec73e03247bd7f8026bdc134190cdab36c",
-        "hash": "sha256-Yu+ilL+Y4U2B38HCyOGXZ4gPQqEDiHZrh/QC+siYxKM="
+        "rev": "3da6b895e3ed2084ad9d16c45cb6b4485d680ecb",
+        "hash": "sha256-YEg3e6r2RYMMe/CsxAjtjSUCAFjzZ8CLv45TSPu+oow="
       },
       "src/third_party/nearby/src": {
         "url": "https://chromium.googlesource.com/external/github.com/google/nearby-connections.git",
@@ -627,8 +627,8 @@
       },
       "src/third_party/pdfium": {
         "url": "https://pdfium.googlesource.com/pdfium.git",
-        "rev": "bc8e654f49c980f64e08067329ff35539db80610",
-        "hash": "sha256-+KsC7f5OGs9Qo2HlaVbR9T3X6RJc7qXVaxn5K2syrA0="
+        "rev": "39f0ed4a657e53ed743a16d10d77dec086a08e03",
+        "hash": "sha256-nhyXgsf+vrrQvXj+xfqMg99IkiK9Y+KFp3HuL/LFbdM="
       },
       "src/third_party/perfetto": {
         "url": "https://chromium.googlesource.com/external/github.com/google/perfetto.git",
@@ -852,8 +852,8 @@
       },
       "src/v8": {
         "url": "https://chromium.googlesource.com/v8/v8.git",
-        "rev": "56832c166a78bd1eb61068ac69876d6880eaabdf",
-        "hash": "sha256-rclBwCSmK35xXsxbcm+A7IgY5BIb0A2QV3NOz0Yi3Cc="
+        "rev": "d89479ac5446a374c55a35be19b5a23437558d99",
+        "hash": "sha256-8oKNEubGq8HkF8CPJIfybeZMi214EEkx8TM3sbf+VVQ="
       },
       "src/agents/shared": {
         "url": "https://chromium.googlesource.com/chromium/agents.git",
