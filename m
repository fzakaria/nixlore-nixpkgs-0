From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ungoogled-chromium: 155.0.8059.79-1 -> 155.0.8059.84-1
Date: Fri, 16 Oct 2026 20:31:30 +0000
Message-ID: <574971.patch.1d5b0f892b7a@nixpkgs.nixlore.dev>
In-Reply-To: <574971@nixpkgs.nixlore.dev>
References: <574971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574971/commits/1d5b0f892b7a2c473f86b7d423550b64b8c32de0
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

(cherry picked from commit c52da8f66dd182d613b0db550f6d626e015166f5)
---
 .../networking/browsers/chromium/info.json     | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index b4a88da0dc4b..ed8f48a3a214 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -863,7 +863,7 @@
     }
   },
   "ungoogled-chromium": {
-    "version": "155.0.8059.79",
+    "version": "155.0.8059.84",
     "deps": {
       "depot_tools": {
         "rev": "dca727ba1f8fa8f1e3b12a815d065818bb61d395",
@@ -875,16 +875,16 @@
         "hash": "sha256-HllmWYlbBMhSXVaOjB7+ncBUF8GUdKm8LfNjiV+EdL0="
       },
       "ungoogled-patches": {
-        "rev": "155.0.8059.79-1",
-        "hash": "sha256-6wEdQByXlcx9b4XzXS/K+geZhbNLF2iucnpmdFvIE4s="
+        "rev": "155.0.8059.84-1",
+        "hash": "sha256-BY8EPFr7+pVlCETIhrI+Rq01q5PiDbcqR1iMewY5yCU="
       },
       "npmHash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg="
     },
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
@@ -1129,8 +1129,8 @@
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
@@ -1714,8 +1714,8 @@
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
