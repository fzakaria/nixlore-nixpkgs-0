From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] ungoogled-chromium: 158.0.8127.88-1 -> 158.0.8127.107-1
Date: Wed, 02 Dec 2026 18:47:51 +0000
Message-ID: <596754.patch.1b7027343f24@nixpkgs.nixlore.dev>
In-Reply-To: <596754@nixpkgs.nixlore.dev>
References: <596754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596754/commits/1b7027343f240958a706dfcce8e9538f32a7932e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/12/stable-channel-update-for-desktop.html

This update includes 229 security fixes.

(cherry picked from commit 923bbecd6bfe2f9e31162b000746f666e37a04fa)
---
 .../networking/browsers/chromium/info.json    | 50 +++++++++----------
 1 file changed, 25 insertions(+), 25 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 10f0c1a494aa..250692caadfa 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -868,7 +868,7 @@
     }
   },
   "ungoogled-chromium": {
-    "version": "158.0.8127.88",
+    "version": "158.0.8127.107",
     "deps": {
       "depot_tools": {
         "rev": "b86fc981b72ab966f8260f73b4eca600b3b12677",
@@ -880,16 +880,16 @@
         "hash": "sha256-KF8o+xqqQOeATs30Ln6+FXS800IQcGawP3XCXy7xfw8="
       },
       "ungoogled-patches": {
-        "rev": "158.0.8127.88-1",
-        "hash": "sha256-79yT+CWumuIOybnCLxV33Tuin5oyweNAH026W/ZP6v8="
+        "rev": "158.0.8127.107-1",
+        "hash": "sha256-G0QXscteScFIYrpAvVrgIPULjCcLfxRpLMa1JEwRG18="
       },
       "npmHash": "sha256-P7EOD/Tsur9/R6/lYSMxPjzwWaje10VepIZUUQo3dU0="
     },
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "0cefb18236a23db1ebb6b2bc040fbbaf8cbe759e",
-        "hash": "sha256-5dnehm5RhW5A8GNDdK6cuLmdsKnyNHHOjtfOhh+3QPU=",
+        "rev": "03768130ff041b65ae5b9ec12e4f1902756ffb44",
+        "hash": "sha256-TagUdNe1k4WfTs3lJpwUHsme1UHusH8EvgHJDQ6UUu4=",
         "postFetch": "find $out/third_party/blink/{manual_tests,perf_tests,tools,web_tests} $out/{chrome,chrome/updater,media,components,content}/test/data $out/third_party/sqlite/fuzz $out/tools/perf/testdata -type f ! -regex '.*\\.\\(gn\\|gni\\|grd\\|grdp\\|pydeps\\)$' -delete"
       },
       "src/third_party/clang-format/script": {
@@ -959,8 +959,8 @@
       },
       "src/third_party/angle": {
         "url": "https://chromium.googlesource.com/angle/angle.git",
-        "rev": "1f6526a566c27c7c33aa73a78517450a4a2a1714",
-        "hash": "sha256-weJiQqT6C1dSEu5zO7OEY17MKgadt5q8eAE6vm3DrP0="
+        "rev": "5325970247c108762b103c803fda46d81ce23c67",
+        "hash": "sha256-VYCtqGQf4AUK8yt9CpBkKuX3Pf+WzBMtUfGR6ls9kXs="
       },
       "src/third_party/angle/third_party/rapidjson/src": {
         "url": "https://chromium.googlesource.com/external/github.com/Tencent/rapidjson",
@@ -994,8 +994,8 @@
       },
       "src/third_party/dawn": {
         "url": "https://dawn.googlesource.com/dawn.git",
-        "rev": "6e24542436a3ef58d4a1110f01712da9afbff3e3",
-        "hash": "sha256-LSg+pyO0uIxzA1zpBgSE1/vs43zUhWbk30rpxNMIwQU="
+        "rev": "e522a029d42b98403ca6d1979e8c6607ed61b12a",
+        "hash": "sha256-0Q9H1YvEGWSt3QkL1ibSKchNgAEhkPaAWuQCEB7FjuI="
       },
       "src/third_party/dawn/third_party/glfw3/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glfw/glfw",
@@ -1004,8 +1004,8 @@
       },
       "src/third_party/dawn/third_party/directx-shader-compiler/src": {
         "url": "https://chromium.googlesource.com/external/github.com/microsoft/DirectXShaderCompiler",
-        "rev": "1527671533a955c40a7e43a68f767fde734c4cb5",
-        "hash": "sha256-/7SoEOg7fHRzE4SZQhwXjY+EhSAiO/zFevPHvzI4+n0="
+        "rev": "08994f26f78a49a5a293027c5a07bedd9b6f0ea6",
+        "hash": "sha256-dA56bitDmrnnmRSQvwILBq4T2UMJ8Ntvfh1pSnj3o2I="
       },
       "src/third_party/dawn/third_party/directx-headers/src": {
         "url": "https://chromium.googlesource.com/external/github.com/microsoft/DirectX-Headers",
@@ -1129,8 +1129,8 @@
       },
       "src/third_party/devtools-frontend/src": {
         "url": "https://chromium.googlesource.com/devtools/devtools-frontend",
-        "rev": "047c90eca37c7170d826d72245d5df9281989cf3",
-        "hash": "sha256-8WtHA2ClpxuYmZ207cn3/DGEkjr2/iLml7pOhA51fwQ="
+        "rev": "42cb92fdc3b3ef7af0b2f07ad232c9439f2fa7bf",
+        "hash": "sha256-pLAmq1kIbZnQWjFmyHQ49f/lQUEZuO3e3jrLR6+/qzo="
       },
       "src/third_party/dom_distiller_js/dist": {
         "url": "https://chromium.googlesource.com/chromium/dom-distiller/dist.git",
@@ -1249,8 +1249,8 @@
       },
       "src/third_party/icu": {
         "url": "https://chromium.googlesource.com/chromium/deps/icu.git",
-        "rev": "c670d124c9b6aa92c0b492cf543808300e0e6103",
-        "hash": "sha256-NyI7WHTxiynOyYkkQAnaXsBsJDNlCtKiJNLpSGKwPxU="
+        "rev": "c66ba5d8cda8b645d16778c92c902a871c0fd45c",
+        "hash": "sha256-+gYKnnz3YTyWnX9xekotR5KIc05vEm8xFIpvPDKvTHw="
       },
       "src/third_party/nlohmann_json/src": {
         "url": "https://chromium.googlesource.com/external/github.com/nlohmann/json.git",
@@ -1264,8 +1264,8 @@
       },
       "src/third_party/leveldatabase/src": {
         "url": "https://chromium.googlesource.com/external/leveldb.git",
-        "rev": "bb74ef739973a70ca9f0d90788a1da89b788c0ad",
-        "hash": "sha256-We8k4jQ/PlU4Lfd0B3vh3ridXThVDVsAYYCM8+FKGBU="
+        "rev": "29465588d3dfdc80fba5e198037582b8fdb5dd60",
+        "hash": "sha256-4khmHYBmkcjd9PdX7LyG5y62b8PEa9eNHFTvefqfa/c="
       },
       "src/third_party/libFuzzer/src": {
         "url": "https://chromium.googlesource.com/external/github.com/llvm/llvm-project/compiler-rt/lib/fuzzer.git",
@@ -1404,8 +1404,8 @@
       },
       "src/third_party/libvpx/source/libvpx": {
         "url": "https://chromium.googlesource.com/webm/libvpx.git",
-        "rev": "fb1279dcc6db0cbfb0b6015d0ba7587759c5625a",
-        "hash": "sha256-FEBRqEHXy967w0OSYa34i/RquITSlS6d/oJQO6g8hpw="
+        "rev": "2d4d88aa0ca3c57e57c40bf311ba4b3dec2a53e4",
+        "hash": "sha256-9cn3SIXeb9B030LAfoymJ5hN1DBjpLs1e19dABAq6jA="
       },
       "src/third_party/libwebm/source": {
         "url": "https://chromium.googlesource.com/webm/libwebm.git",
@@ -1494,8 +1494,8 @@
       },
       "src/third_party/pdfium": {
         "url": "https://pdfium.googlesource.com/pdfium.git",
-        "rev": "b23fee3ac22360878efaa8aa533dac892fe777ab",
-        "hash": "sha256-WPYclN/oNbCarRdanbkoHvil1psK7A9qmz2bf4aeB38="
+        "rev": "65a1784fbce7c80d4e3e226f69d56e28de06425b",
+        "hash": "sha256-4GcbylaKFucSZh5eH7MV75L2CjXT/Sz5pMiG/6K+HUI="
       },
       "src/third_party/perfetto": {
         "url": "https://chromium.googlesource.com/external/github.com/google/perfetto.git",
@@ -1549,8 +1549,8 @@
       },
       "src/third_party/skia": {
         "url": "https://skia.googlesource.com/skia.git",
-        "rev": "3279352fdf1fbbd01a6dd024a52d3f178a6d5f07",
-        "hash": "sha256-Zz16WFwy6dECEvy0LsLMYXM+wrSp3c+HDXkZ7W7ZIro="
+        "rev": "398bc27b7debbe2a494698fd090be72a86f4eaa2",
+        "hash": "sha256-y2nqnkqqKbly+V3ifvJAcKZuuvcC4jAZwawWJvbOmyE="
       },
       "src/third_party/smhasher/src": {
         "url": "https://chromium.googlesource.com/external/smhasher.git",
@@ -1724,8 +1724,8 @@
       },
       "src/v8": {
         "url": "https://chromium.googlesource.com/v8/v8.git",
-        "rev": "b601a2347f005e8bfadd32f285df97ffba5cf1bd",
-        "hash": "sha256-bnL42sqe3F69zZJ+Qz7BAf3IcT2PlyjyLBtOwRDW80w="
+        "rev": "87d7094b57ea42ac78cc43b88db46808eca9829f",
+        "hash": "sha256-cDnMIHkFIUBJbxAkbJO398Hjci2//zXiya37TY61414="
       },
       "src/agents/shared": {
         "url": "https://chromium.googlesource.com/chromium/agents.git",
