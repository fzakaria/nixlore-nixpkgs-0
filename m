From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ungoogled-chromium: 158.0.8127.36-1 -> 158.0.8127.88-1
Date: Tue, 24 Nov 2026 17:19:10 +0000
Message-ID: <592651.patch.10e1436b6a0c@nixpkgs.nixlore.dev>
In-Reply-To: <592651@nixpkgs.nixlore.dev>
References: <592651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592651/commits/10e1436b6a0ce971d6d42becc172d79cc571e8bf
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/11/stable-channel-update-for-desktop_01734282054.html

This update includes 1 security fixes.

CVEs:
CVE-2026-134401

(cherry picked from commit c0222128f8bf4f9e01ad3fd9890b936764735ac6)
---
 .../networking/browsers/chromium/info.json             | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index a04fce176600..5eaadf2be8d3 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -868,7 +868,7 @@
     }
   },
   "ungoogled-chromium": {
-    "version": "158.0.8127.36",
+    "version": "158.0.8127.88",
     "deps": {
       "depot_tools": {
         "rev": "b86fc981b72ab966f8260f73b4eca600b3b12677",
@@ -880,16 +880,16 @@
         "hash": "sha256-KF8o+xqqQOeATs30Ln6+FXS800IQcGawP3XCXy7xfw8="
       },
       "ungoogled-patches": {
-        "rev": "158.0.8127.36-1",
-        "hash": "sha256-SZs07QfTiv0JLmK3jle0ORetQat7pAYXIinDu/oZBFE="
+        "rev": "158.0.8127.88-1",
+        "hash": "sha256-79yT+CWumuIOybnCLxV33Tuin5oyweNAH026W/ZP6v8="
       },
       "npmHash": "sha256-P7EOD/Tsur9/R6/lYSMxPjzwWaje10VepIZUUQo3dU0="
     },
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
