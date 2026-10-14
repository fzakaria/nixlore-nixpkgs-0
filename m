From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ungoogled-chromium: 155.0.8059.39-1 -> 155.0.8059.79-1
Date: Wed, 14 Oct 2026 22:06:46 +0000
Message-ID: <574174.patch.2e83694f95f2@nixpkgs.nixlore.dev>
In-Reply-To: <574174@nixpkgs.nixlore.dev>
References: <574174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574174/commits/2e83694f95f25ec52a31cba076a5149fdd948fb4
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

(cherry picked from commit c21ecfad0689f1fca5abc9f04ca1b383b2c0e787)
---
 .../networking/browsers/chromium/info.json    | 26 +++++++++----------
 1 file changed, 13 insertions(+), 13 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 2b05ed5c5c90..8a972dd1f9a6 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -863,7 +863,7 @@
     }
   },
   "ungoogled-chromium": {
-    "version": "155.0.8059.39",
+    "version": "155.0.8059.79",
     "deps": {
       "depot_tools": {
         "rev": "dca727ba1f8fa8f1e3b12a815d065818bb61d395",
@@ -875,16 +875,16 @@
         "hash": "sha256-HllmWYlbBMhSXVaOjB7+ncBUF8GUdKm8LfNjiV+EdL0="
       },
       "ungoogled-patches": {
-        "rev": "155.0.8059.39-1",
-        "hash": "sha256-esO3q4bemg+3y1PO/vLC71c4gf8F5bG2wkoemb/T8R8="
+        "rev": "155.0.8059.79-1",
+        "hash": "sha256-6wEdQByXlcx9b4XzXS/K+geZhbNLF2iucnpmdFvIE4s="
       },
       "npmHash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg="
     },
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
@@ -954,8 +954,8 @@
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
@@ -1294,8 +1294,8 @@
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
@@ -1489,8 +1489,8 @@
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
@@ -1714,8 +1714,8 @@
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
