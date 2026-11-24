From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium,chromedriver: 158.0.8127.36 -> 158.0.8127.88
Date: Tue, 24 Nov 2026 00:40:26 +0000
Message-ID: <592357.patch.147099bc8356@nixpkgs.nixlore.dev>
In-Reply-To: <592357@nixpkgs.nixlore.dev>
References: <592357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592357/commits/147099bc835685d6ef4833d404e7973842e8ddad
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/11/stable-channel-update-for-desktop_01734282054.html

This update includes 1 security fixes.

CVEs:
CVE-2026-134401

(cherry picked from commit d793cbbd45790f2ecd0aa844b78c868d2e676fda)
---
 .../networking/browsers/chromium/info.json           | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index a04fce176600..3513675371a0 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -1,10 +1,10 @@
 {
   "chromium": {
-    "version": "158.0.8127.36",
+    "version": "158.0.8127.88",
     "chromedriver": {
-      "version": "158.0.8127.37",
-      "hash_darwin": "sha256-LjPhWtPiTpgC0IuPmSN1a5/WHK3uq6LYEWbGPMwd7o8=",
-      "hash_darwin_aarch64": "sha256-14640NEdB2Sngs5e9/fyap8WH+z+O2EFfMeuFpU9bhs="
+      "version": "158.0.8127.89",
+      "hash_darwin": "sha256-4PrhSAVialrFd8+hPlipATxqoi9oMYKLrnP0MFfK5S8=",
+      "hash_darwin_aarch64": "sha256-ijZFvat94HuHiMydacBtB6kXPBbFusV3oAgRs+dF6s4="
     },
     "deps": {
       "depot_tools": {
@@ -21,8 +21,8 @@
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "14d6f648e8cd7ad750a4044200ce94d3321be260",
-        "hash": "sha256-b9NAaYO2KCx0OLOYsDEW2v83+axrq+mco5Bg/k5/ROg=",
+        "rev": "0cefb18236a23db1ebb6b2bc040fbbaf8cbe759e",
+        "hash": "sha256-5dnehm5RhW5A8GNDdK6cuLmdsKnyNHHOjtfOhh+3QPU=",
         "postFetch": "find $out/third_party/blink/{manual_tests,perf_tests,tools,web_tests} $out/{chrome,chrome/updater,media,components,content}/test/data $out/third_party/sqlite/fuzz $out/tools/perf/testdata -type f ! -regex '.*\\.\\(gn\\|gni\\|grd\\|grdp\\|pydeps\\)$' -delete"
       },
       "src/third_party/clang-format/script": {
