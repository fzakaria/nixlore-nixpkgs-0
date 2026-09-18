From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ungoogled-chromium: 153.0.8010.47-1 -> 153.0.8010.52-1
Date: Fri, 18 Sep 2026 19:27:00 +0000
Message-ID: <564694.patch.76a10e1391c3@nixpkgs.nixlore.dev>
In-Reply-To: <564694@nixpkgs.nixlore.dev>
References: <564694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564694/commits/76a10e1391c3cbc6ee6f70d43c2a92599fd0c6e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/09/stable-channel-update-for-desktop_0194356994.html

This update includes 16 security fixes.

CVEs:
CVE-2026-93374 CVE-2026-93372 CVE-2026-93375 CVE-2026-93382
CVE-2026-93387 CVE-2026-93373 CVE-2026-93381 CVE-2026-93379
CVE-2026-93377 CVE-2026-93380 CVE-2026-93384 CVE-2026-93383
CVE-2026-93376 CVE-2026-93378 CVE-2026-93385 CVE-2026-93386

(cherry picked from commit cb5f6d3e3b521b733e6ff9998d98c1df74a6b381)
---
 .../networking/browsers/chromium/info.json    | 22 +++++++++----------
 1 file changed, 11 insertions(+), 11 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index c0e0284d4a8c..f6f23c822bc1 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -853,7 +853,7 @@
     }
   },
   "ungoogled-chromium": {
-    "version": "153.0.8010.47",
+    "version": "153.0.8010.52",
     "deps": {
       "depot_tools": {
         "rev": "6411ed52842756261c66b6b8ece6b53ade2570f1",
@@ -865,16 +865,16 @@
         "hash": "sha256-qvQ13Ws2tb4i2Hdu34kBHivYPAn8w06zjLdQgK4BIJg="
       },
       "ungoogled-patches": {
-        "rev": "153.0.8010.47-1",
-        "hash": "sha256-J/IiNmqJzL35TfiGbsqrXnI8lUizCWuxzVBHgo7cG80="
+        "rev": "153.0.8010.52-1",
+        "hash": "sha256-Znc2H5KFzaLj3/pQjGJx4o8u4w/SLoIhrlElBv8jo+k="
       },
       "npmHash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg="
     },
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "73934a44f61e6b3878d1943064c141a5a820f5f7",
-        "hash": "sha256-D7Oqukze3CzYVWN9AQq9zN6HN2GcZ6b7ZSqhM5bjvUU=",
+        "rev": "78e5e45d4bb41035e17ea4da2cc257f496416ac9",
+        "hash": "sha256-xZ8/QM/ySPfTyxFQvKtget866Pj0xbA4u46RBK4MVbQ=",
         "recompress": true
       },
       "src/third_party/clang-format/script": {
@@ -1469,8 +1469,8 @@
       },
       "src/third_party/pdfium": {
         "url": "https://pdfium.googlesource.com/pdfium.git",
-        "rev": "ae277bf214480d77ac74852969146655bf728a11",
-        "hash": "sha256-23Bl4gnmj7AJ539nFehZuknvlD+CQFUFavQmzNUuRFk="
+        "rev": "98db81c619c859a496d29ac8515b66d6090bd145",
+        "hash": "sha256-jEGpc1Wg86LRnyY+BrchMqVt791c6RQFLZFKpvuvZx0="
       },
       "src/third_party/perfetto": {
         "url": "https://chromium.googlesource.com/external/github.com/google/perfetto.git",
@@ -1524,8 +1524,8 @@
       },
       "src/third_party/skia": {
         "url": "https://skia.googlesource.com/skia.git",
-        "rev": "fca11a08da7c1ed3777b40b31611961c85c63c43",
-        "hash": "sha256-iQNNgvRVUuyAcSVE+pNJWrWz0NJd/MZLxd9vbYztong="
+        "rev": "f8b66b7597c4cc859d3ed190e9c6872241e6721c",
+        "hash": "sha256-7IlaEAtSu86OUoWozu2C1ItBvanFO3enJ5No3EZDDYs="
       },
       "src/third_party/smhasher/src": {
         "url": "https://chromium.googlesource.com/external/smhasher.git",
@@ -1694,8 +1694,8 @@
       },
       "src/v8": {
         "url": "https://chromium.googlesource.com/v8/v8.git",
-        "rev": "6b96683d44174e78ff4e65cb274bad56dc108231",
-        "hash": "sha256-Oa1wzIbWVPX0x7adJVPUxQocK5gofG0vE56QTg0XKCs="
+        "rev": "d1fed5cd7e3b114dea70f18b20d26f816322833d",
+        "hash": "sha256-plk9HJHbve54eqfGDBi1gfUqTfFNBNUBHa2YEZQnPmw="
       },
       "src/agents/shared": {
         "url": "https://chromium.googlesource.com/chromium/agents.git",
