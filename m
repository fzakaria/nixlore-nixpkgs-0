From: "networkException" <git@nwex.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ungoogled-chromium: 157.0.8103.50-1 -> 157.0.8103.78-1
Date: Fri, 13 Nov 2026 12:53:48 +0000
Message-ID: <587661.patch.62a17e19f22b@nixpkgs.nixlore.dev>
In-Reply-To: <587661@nixpkgs.nixlore.dev>
References: <587661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587661/commits/62a17e19f22b3b43b0b5a8ca5d23729f4f510308
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://chromereleases.googleblog.com/2026/11/stable-channel-update-for-desktop_01744469280.html

This update includes 83 security fixes.

(cherry picked from commit 244f872860ff5cb55653c0df5bfe4f64e59fdfd1)
---
 .../networking/browsers/chromium/info.json    | 34 +++++++++----------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/info.json b/pkgs/applications/networking/browsers/chromium/info.json
index 3498938aa343..28650617ffc0 100644
--- a/pkgs/applications/networking/browsers/chromium/info.json
+++ b/pkgs/applications/networking/browsers/chromium/info.json
@@ -868,7 +868,7 @@
     }
   },
   "ungoogled-chromium": {
-    "version": "157.0.8103.50",
+    "version": "157.0.8103.78",
     "deps": {
       "depot_tools": {
         "rev": "96b9c092c0cdaa9f1ec87b0af777ec85977dee91",
@@ -880,16 +880,16 @@
         "hash": "sha256-NOgASZ0XgcDCKozZ2Qdt7/D4c91t3KxZbjACT8zR/OA="
       },
       "ungoogled-patches": {
-        "rev": "157.0.8103.50-1",
-        "hash": "sha256-PxBWk9LSzmgD+9bPMRMFa4tcqANsUV8h7be6bJpwFNQ="
+        "rev": "157.0.8103.78-1",
+        "hash": "sha256-zeck2eDlM3awmMaTuLYX8bdO4P+/JVNGL8YS4jLRlQk="
       },
       "npmHash": "sha256-P7EOD/Tsur9/R6/lYSMxPjzwWaje10VepIZUUQo3dU0="
     },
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
@@ -959,8 +959,8 @@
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
@@ -999,8 +999,8 @@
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
@@ -1134,8 +1134,8 @@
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
@@ -1254,8 +1254,8 @@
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
@@ -1554,8 +1554,8 @@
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
@@ -1724,8 +1724,8 @@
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
