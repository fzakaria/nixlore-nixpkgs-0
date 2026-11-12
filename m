From: "emilylange" <git@emilylange.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromium,chromedriver: 157.0.8103.50 -> 157.0.8103.78
Date: Thu, 12 Nov 2026 20:39:55 +0000
Message-ID: <587365.patch.3e04f801401a@nixpkgs.nixlore.dev>
In-Reply-To: <587365@nixpkgs.nixlore.dev>
References: <587365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587365/commits/3e04f801401aeb8f6a1c0deac9522531d2c1b023
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/11/stable-channel-update-for-desktop_01744469280.html

This update includes 83 security fixes.

(cherry picked from commit d9da0c26ac22e30ce194310bac9a39bbbba8b638)
---
 .../networking/browsers/chromium/info.json    | 36 +++++++++----------
 1 file changed, 18 insertions(+), 18 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index c3ab66da5044..3498938aa343 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -1,10 +1,10 @@
 {
   "chromium": {
-    "version": "157.0.8103.50",
+    "version": "157.0.8103.78",
     "chromedriver": {
-      "version": "157.0.8103.51",
-      "hash_darwin": "sha256-HHNi4pTrJKKYWVQfHPUFVygdgKFVG4K3u36WqTu9O/8=",
-      "hash_darwin_aarch64": "sha256-a5/73pGV4HGjfmIIOc25+1Wt9VUFR9lhTJODgNf3y+s="
+      "version": "157.0.8103.79",
+      "hash_darwin": "sha256-AOuwIGEEND68CYOCf4Uds0WcQLR+ig6pE2AfVPAHjOk=",
+      "hash_darwin_aarch64": "sha256-8ZhiNCbr1ld4zlx4p8UbgVmdWjcbsTRM7WzT4A1pI24="
     },
     "deps": {
       "depot_tools": {
@@ -21,8 +21,8 @@
     "DEPS": {
       "src": {
         "url": "https://chromium.googlesource.com/chromium/src.git",
-        "rev": "049750111b1e5c11565c792b2aeed5541f332bad",
-        "hash": "sha256-pjYAkdCV6RGrV7IjXk7snxAwfsvWuSSp+8CXYxKtdsg=",
+        "rev": "4b3d0dabb8250b6f152d2d85d79e7706e309d087",
+        "hash": "sha256-0l66XnQI3EG3nwZYPjoYxUfOjCtYQwFj6UZKg9GOtqw=",
         "recompress": true
       },
       "src/third_party/clang-format/script": {
@@ -92,8 +92,8 @@
       },
       "src/third_party/angle": {
         "url": "https://chromium.googlesource.com/angle/angle.git",
-        "rev": "751417514a521b2e92d6928260c62122138824d3",
-        "hash": "sha256-KyWs3Y+J5yAXoX8AapbdTAQgONg86Z+v5UqBIDG9YVs="
+        "rev": "c56e2a4a9b8cb0040920c995a268be559ba53f1c",
+        "hash": "sha256-Iyi1vrnlIO0ESqo5Gqj8B5Wd9ma6bACJGxEudd8FS/M="
       },
       "src/third_party/angle/third_party/glmark2/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glmark2/glmark2",
@@ -132,8 +132,8 @@
       },
       "src/third_party/dawn": {
         "url": "https://dawn.googlesource.com/dawn.git",
-        "rev": "3c24c91e70eaf701ae92ab8cc414669cc4c38892",
-        "hash": "sha256-S6QiLSiNUN1mCfTeEQiu2wrm7Nq3ShEVpLxL7L7shzY="
+        "rev": "106245fa2b9e1cf8b59b1bb8e010af3c7ca8b600",
+        "hash": "sha256-bnbT0To2pydfN1I/A0iWLhGZ5E5Gfwhl+RZbFbxsZ5s="
       },
       "src/third_party/dawn/third_party/glfw3/src": {
         "url": "https://chromium.googlesource.com/external/github.com/glfw/glfw",
@@ -267,8 +267,8 @@
       },
       "src/third_party/devtools-frontend/src": {
         "url": "https://chromium.googlesource.com/devtools/devtools-frontend",
-        "rev": "12ada949de6a27116dea47c600da5322f44c64f4",
-        "hash": "sha256-9JV9WNyFnPQJOLbjhCQ4QdLbvbhG29/yzmxooRanEtw="
+        "rev": "6f9a57d502c857e2412a57fe03c96286d7877479",
+        "hash": "sha256-gnsmkYdulq9+RQsM9G8FsXn7nlAcnQ9X/1u9yEdoTSQ="
       },
       "src/third_party/dom_distiller_js/dist": {
         "url": "https://chromium.googlesource.com/chromium/dom-distiller/dist.git",
@@ -387,8 +387,8 @@
       },
       "src/third_party/icu": {
         "url": "https://chromium.googlesource.com/chromium/deps/icu.git",
-        "rev": "2a51536dfb3b448bdf3dae70c782ea2879c90904",
-        "hash": "sha256-jMH5pspG5VdIjZDBtE4cVgsta4vWKIdzS3O0iTnPTyU="
+        "rev": "c670d124c9b6aa92c0b492cf543808300e0e6103",
+        "hash": "sha256-NyI7WHTxiynOyYkkQAnaXsBsJDNlCtKiJNLpSGKwPxU="
       },
       "src/third_party/nlohmann_json/src": {
         "url": "https://chromium.googlesource.com/external/github.com/nlohmann/json.git",
@@ -687,8 +687,8 @@
       },
       "src/third_party/skia": {
         "url": "https://skia.googlesource.com/skia.git",
-        "rev": "ca84ce0a6f1659748188469a89361ccea71e3a64",
-        "hash": "sha256-H/tfxE+LzCXM5+qk0rVMUdjBPJHQ85JIYSV0ZY4BQIw="
+        "rev": "fef60e46c522b87e5802ddf0a215a763dd5e0483",
+        "hash": "sha256-mhOFPFqDkdKxs/LHBwVxnh1gWrpFLgmsDLxrn9+g5tA="
       },
       "src/third_party/smhasher/src": {
         "url": "https://chromium.googlesource.com/external/smhasher.git",
@@ -857,8 +857,8 @@
       },
       "src/v8": {
         "url": "https://chromium.googlesource.com/v8/v8.git",
-        "rev": "440c1c463e2e528c309af5067952e7b11631507f",
-        "hash": "sha256-xJagwd/+02xASd1iam69ltdEPEUOwGODfKdkm94D/EQ="
+        "rev": "307108153d1e35e6e74528ee55f97b0cd59bf182",
+        "hash": "sha256-zHoM01bSIIBu1Y1Iu5n2b941qKNstRRug+tMKDwYIeM="
       },
       "src/agents/shared": {
         "url": "https://chromium.googlesource.com/chromium/agents.git",
