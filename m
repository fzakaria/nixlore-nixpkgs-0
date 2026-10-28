From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ungoogled-chromium: 156.0.8078.47-1 -> 156.0.8078.73-1
Date: Wed, 28 Oct 2026 02:22:37 +0000
Message-ID: <579896.patch.29e0176f8d16@nixpkgs.nixlore.dev>
In-Reply-To: <579896@nixpkgs.nixlore.dev>
References: <579896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579896/commits/29e0176f8d165e95227702a5c4b0ca3b49d99c0b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/10/stable-channel-update-for-desktop_0562499947.html

This update includes 52 security fixes.

Co-authored-by: networkException <git@nwex.de>
(cherry picked from commit 5c4db4b60fecf30eb8a1f6af11eb0f1c68548c54)
---
 .../networking/browsers/chromium/info.json    | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index fbf9b91ca761..c35f0dd370a5 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -863,7 +863,7 @@
     }
   },
   "ungoogled-chromium": {
-    "version": "156.0.8078.47",
+    "version": "156.0.8078.73",
     "deps": {
       "depot_tools": {
         "rev": "a07c06fe67a1a9d64ac4728df3a11c1ceb0cf73e",
@@ -875,16 +875,16 @@
         "hash": "sha256-hmbaR9MfMh5Wn9dARc+QeHmEdkG6WDtvT11IFD5vzJo="
       },
       "ungoogled-patches": {
-        "rev": "156.0.8078.47-1",
-        "hash": "sha256-Q6+hU3BxDu/koKNWMkc6AkRGS1VzmusFPw8h5i7cOcY="
+        "rev": "156.0.8078.73-1",
+        "hash": "sha256-hCXgamgbmCBJSfO94tgUSeQCq23Yvf2u4dhhgZkI41Y="
       },
       "npmHash": "sha256-pF0JtwFpPC4/fodbhSJnQKkczA9WlDg4VqEAy9aDVLg="
     },
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "1d17a2e2ee147bb7d6ae2ab6abdb3a2510c17775",
-        "hash": "sha256-QHzPnbTLJMUMnaGkUlu+QODqmqk/+bMRJNS8aeY/PqA=",
+        "rev": "2f9a11097447f226133bc1a31c787291a5eeab98",
+        "hash": "sha256-thSoz/4ZXmx/R6E8d771aeTkumcsS1J9AmlA5aktmdw=",
         "recompress": true
       },
       "src/third_party/clang-format/script": {
@@ -954,8 +954,8 @@
       },
       "src/third_party/angle": {
         "url": "https://chromium.googlesource.com/angle/angle.git",
-        "rev": "3b89d84e9d59f75675ac4e2bef58fc068a9f0577",
-        "hash": "sha256-wIgm5Mhctjal/HrGuJmL5yBl1n0dr9Hy45wwnSDF5PU="
+        "rev": "127e783de33425c27a70a3f48da9d9202d6a0745",
+        "hash": "sha256-KYCjI3BrREBHvwtCgioPz+38GXWOffEez9sZqpZDmS0="
       },
       "src/third_party/angle/third_party/glmark2/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glmark2/glmark2",
@@ -994,8 +994,8 @@
       },
       "src/third_party/dawn": {
         "url": "https://dawn.googlesource.com/dawn.git",
-        "rev": "1da41e55bb915dd03f61028fad64a99ee1786d48",
-        "hash": "sha256-9MKTNcUUQErJFVSyTkqnEutezsr45WJoXkPY5LVEftY="
+        "rev": "0caf3649477f7c3ffbd4b1ca4764a81b469b1582",
+        "hash": "sha256-tGTlSLvoPswtjxoUp+ZOUdxnFsselUp1JhTxNYbWYz4="
       },
       "src/third_party/dawn/third_party/glfw3/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glfw/glfw",
@@ -1129,8 +1129,8 @@
       },
       "src/third_party/devtools-frontend/src": {
         "url": "https://chromium.googlesource.com/devtools/devtools-frontend",
-        "rev": "bf69d041b0ad1f74730204a73bff29f3ef1d4ead",
-        "hash": "sha256-KO6X9RR9GLVJOWtbLB82wBvDafxJ+qzHaWbUgNzfrFQ="
+        "rev": "8c62f844ad8e0664ff41a633bfc17c472f1c5fd6",
+        "hash": "sha256-fICLXlsXpQz1/AIAau3hdFwGBm/6WCZmHxuPmxs2ThI="
       },
       "src/third_party/dom_distiller_js/dist": {
         "url": "https://chromium.googlesource.com/chromium/dom-distiller/dist.git",
@@ -1249,8 +1249,8 @@
       },
       "src/third_party/icu": {
         "url": "https://chromium.googlesource.com/chromium/deps/icu.git",
-        "rev": "19dfb44a62ae60ce6b0060de8c0cef5d5c527177",
-        "hash": "sha256-UMjFhJMAZzC/LQwpSPHkADt0cFObnVRrk2wqyCK+JNQ="
+        "rev": "2a51536dfb3b448bdf3dae70c782ea2879c90904",
+        "hash": "sha256-jMH5pspG5VdIjZDBtE4cVgsta4vWKIdzS3O0iTnPTyU="
       },
       "src/third_party/nlohmann_json/src": {
         "url": "https://chromium.googlesource.com/external/github.com/nlohmann/json.git",
@@ -1289,8 +1289,8 @@
       },
       "src/third_party/libaom/source/libaom": {
         "url": "https://aomedia.googlesource.com/aom.git",
-        "rev": "7b6197cb8fdc1ce555a03d23a9d25242c61d38e6",
-        "hash": "sha256-jXOhbe565KA1PMycsN48GP4QzBuvnGtlu7uonGbZUzE="
+        "rev": "016144ea8b8b84b9cfa1c3fba56227b2d3471229",
+        "hash": "sha256-EmBofb9iGIimvJ5ruHAWJzLweB5aAs54/gh+tjsrLWU="
       },
       "src/third_party/crabbyavif/src": {
         "url": "https://chromium.googlesource.com/external/github.com/webmproject/CrabbyAvif.git",
@@ -1409,8 +1409,8 @@
       },
       "src/third_party/libvpx/source/libvpx": {
         "url": "https://chromium.googlesource.com/webm/libvpx.git",
-        "rev": "5e680f30801d03c21078f8c4b772464752516211",
-        "hash": "sha256-KlA3F06KBVkf+KUQlb7/q2FQ4mgRphZKSH4nR+JodMY="
+        "rev": "de61454cf81594d5927899da122fc53dcc4a846e",
+        "hash": "sha256-L9Wjsr67RgZ1bj686Y7N5nweg2fmUzuR6IkezoMGHiU="
       },
       "src/third_party/libwebm/source": {
         "url": "https://chromium.googlesource.com/webm/libwebm.git",
@@ -1489,8 +1489,8 @@
       },
       "src/third_party/pdfium": {
         "url": "https://pdfium.googlesource.com/pdfium.git",
-        "rev": "2f22dfe030ded6a7666aeea4899d400bd2e338a4",
-        "hash": "sha256-ml8IuU1VmrQ8QeEIupn8JCfFvnwYm25nt/KaX0VRpxA="
+        "rev": "fa4d5f8fbd89ea07273529daf9fd24fe1c7f6b9a",
+        "hash": "sha256-dpAHjIkcg1fa0sgiopvNuEDgYrh4Z00sQu66nnFk+m0="
       },
       "src/third_party/perfetto": {
         "url": "https://chromium.googlesource.com/external/github.com/google/perfetto.git",
@@ -1544,8 +1544,8 @@
       },
       "src/third_party/skia": {
         "url": "https://skia.googlesource.com/skia.git",
-        "rev": "886e42fda11610a56dd1b22e8697e27f9d1e34f2",
-        "hash": "sha256-DxiY+I/KT48A0b9L0bd6SsGoKDfoNeaqe3n+6yjxrVQ="
+        "rev": "a65b5cc03a5131808aec172085b7074fc66625b9",
+        "hash": "sha256-f7p89qrPgd3/OxxbIfR9TuUn4Zr8q+U1j2XOxRj1RVE="
       },
       "src/third_party/smhasher/src": {
         "url": "https://chromium.googlesource.com/external/smhasher.git",
@@ -1684,8 +1684,8 @@
       },
       "src/third_party/webrtc": {
         "url": "https://webrtc.googlesource.com/src.git",
-        "rev": "ce13eaa8e5750b09c46b088a35d74bdadbac25dc",
-        "hash": "sha256-4CGVEkwY8tqnQ9f9vmvZ7Lk0GkxxoN/j/e7PG6V8Kro="
+        "rev": "19576e37870bfe5a0a910a32f98ff411f722f43a",
+        "hash": "sha256-Pp3s7YVf7FUVEjjEcIwjnAAS3R5G8Id7uhLDGOqest8="
       },
       "src/third_party/wuffs/src": {
         "url": "https://skia.googlesource.com/external/github.com/google/wuffs-mirror-release-c.git",
@@ -1714,8 +1714,8 @@
       },
       "src/v8": {
         "url": "https://chromium.googlesource.com/v8/v8.git",
-        "rev": "392e44423f46d75904da712fadea4c7d5d97967f",
-        "hash": "sha256-1sP1YRGIBDunaLGDD33K7FRhYz82tTeICEBB6XLwGig="
+        "rev": "235050a0df6db2c9d92a419af2b72fbf3b2dd73b",
+        "hash": "sha256-84BgjMG6ZOFk4YBa6sKQ/4kqR7zjA2W8A3ZnD+k40Es="
       },
       "src/agents/shared": {
         "url": "https://chromium.googlesource.com/chromium/agents.git",
