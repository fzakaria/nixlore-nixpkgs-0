From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium,chromedriver: 155.0.8059.79 -> 155.0.8059.84
Date: Fri, 16 Oct 2026 16:54:17 +0000
Message-ID: <574907.patch.19e2cee08787@nixpkgs.nixlore.dev>
In-Reply-To: <574907@nixpkgs.nixlore.dev>
References: <574907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574907/commits/19e2cee08787f16c5316d813c238912c1241d999
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/10/stable-channel-update-for-desktop_01886704284.html

This update includes 10 security fixes.

CVEs:
CVE-2026-110922 CVE-2026-110913 CVE-2026-110919 CVE-2026-110918
CVE-2026-110917 CVE-2026-110921 CVE-2026-110920 CVE-2026-110916
CVE-2026-110915 CVE-2026-110914

(cherry picked from commit eb72c68a3d5853b92c1262a41298669e8a092a1e)
---
 .../networking/browsers/chromium/info.json    | 20 +++++++++----------
 1 file changed, 10 insertions(+), 10 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 8a972dd1f9a6..b4a88da0dc4b 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -1,10 +1,10 @@
 {
   "chromium": {
-    "version": "155.0.8059.79",
+    "version": "155.0.8059.84",
     "chromedriver": {
-      "version": "155.0.8059.80",
-      "hash_darwin": "sha256-85PrE47g9hsjzMnPxqYTmzIqSsvLV4P9B548Ad7sD3k=",
-      "hash_darwin_aarch64": "sha256-mWLY8TTam1wqDds/31So8B4utycx+blnOr8Wcry3yP4="
+      "version": "155.0.8059.85",
+      "hash_darwin": "sha256-4yNhOajSBufsqa2jylH+585oeQAxyVaug2MymTIrjuc=",
+      "hash_darwin_aarch64": "sha256-WxqkrJ5RuuGN/L3CxYkU5TMzAqLNEkVsqG0MKSWk4/Y="
     },
     "deps": {
       "depot_tools": {
@@ -21,8 +21,8 @@
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "a49e2e3d4addfd84e765b52afe230bedb81096db",
-        "hash": "sha256-3iqVSNJNhGaKk3IfObX0lSKOnbmu+FLPqDb5X0+j4es=",
+        "rev": "5869fe313571d75152b77813cf0a4ee26a4e6df0",
+        "hash": "sha256-UpPOs4ZYYek7hb/qWxT8pvxNvI4cISC1PWP9umv9KWA=",
         "recompress": true
       },
       "src/third_party/clang-format/script": {
@@ -267,8 +267,8 @@
       },
       "src/third_party/devtools-frontend/src": {
         "url": "https://chromium.googlesource.com/devtools/devtools-frontend",
-        "rev": "cd7bfad9bba968ac23ba67e538f9e1d499991d25",
-        "hash": "sha256-DX4nNP5r3ZudpoMUDZcBopDHlVgqjR1HRn7V1cWDDf4="
+        "rev": "a7b389bcb341f6e5e1bfa107992d3c327db75736",
+        "hash": "sha256-Ekrm6/VYCbQOCkHZbURvRtvAJNqEFS9LLQlFepfzsHU="
       },
       "src/third_party/dom_distiller_js/dist": {
         "url": "https://chromium.googlesource.com/chromium/dom-distiller/dist.git",
@@ -852,8 +852,8 @@
       },
       "src/v8": {
         "url": "https://chromium.googlesource.com/v8/v8.git",
-        "rev": "d89479ac5446a374c55a35be19b5a23437558d99",
-        "hash": "sha256-8oKNEubGq8HkF8CPJIfybeZMi214EEkx8TM3sbf+VVQ="
+        "rev": "712e1808de2d7416f1276d0deb1ee4ac978132b8",
+        "hash": "sha256-1r3J/X5zIEBcLwqVF8sA/I7ULI/N2waub2gcSITqwkw="
       },
       "src/agents/shared": {
         "url": "https://chromium.googlesource.com/chromium/agents.git",
