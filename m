From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/github-teams.json: Automated sync
Date: Mon, 07 Dec 2026 20:05:28 +0000
Message-ID: <598903.patch.0479f8f11991@nixpkgs.nixlore.dev>
In-Reply-To: <598903@nixpkgs.nixlore.dev>
References: <598903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598903/commits/0479f8f11991ba53300d13595ebef48a6f378531
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b795b536b02cb525faac9064f69fc062417928da)
---
 maintainers/github-teams.json | 32 ++++++++++++++++++++++++--------
 1 file changed, 24 insertions(+), 8 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index 5e2bbfd592aa..9efa5cdbd493 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -77,10 +77,11 @@
     "description": "coordinates efforts towards bootstrappable builds (see https://bootstrappable.org/)",
     "id": 9141350,
     "maintainers": {
-      "philiptaron": 43863,
       "zeuner": 2545850
     },
-    "members": {},
+    "members": {
+      "philiptaron": 43863
+    },
     "name": "bootstrapping"
   },
   "calamares-nixos-extensions": {
@@ -434,6 +435,7 @@
       "liamthexpl0rer": 119797945,
       "liberodark": 4238928,
       "philocalyst": 114884788,
+      "poach3r": 58641438,
       "qubitnano": 146656568,
       "yvnth": 201552597
     },
@@ -543,6 +545,7 @@
       "tomodachi94": 68489118
     },
     "members": {
+      "britter": 1327662,
       "msgilligan": 61612
     },
     "name": "Java"
@@ -593,11 +596,11 @@
     "description": "Maintain the Linux kernel",
     "id": 13371617,
     "maintainers": {
+      "Ma27": 6025220,
       "alyssais": 2768870
     },
     "members": {
       "K900": 386765,
-      "Ma27": 6025220,
       "zowoq": 59103226
     },
     "name": "Linux kernel"
@@ -805,6 +808,19 @@
     },
     "name": "Nixpkgs CI"
   },
+  "nixpkgs-core": {
+    "description": "Provides leadership for and has authority over Nixpkgs.",
+    "id": 21016557,
+    "maintainers": {
+      "GrimmTheShrimp": 49513131,
+      "Ma27": 6025220,
+      "RaitoBezarius": 314564,
+      "reckenrode": 7413633,
+      "winterqt": 78392041
+    },
+    "members": {},
+    "name": "nixpkgs-core"
+  },
   "nixpkgs-merge-bot": {
     "description": "This team exists as a target for triggering the nixpkgs merge bot.",
     "id": 13926892,
@@ -852,10 +868,10 @@
   "php": {
     "description": "Maintain PHP related packages and extensions.",
     "id": 3806182,
-    "maintainers": {},
+    "maintainers": {
+      "Ma27": 6025220
+    },
     "members": {
-      "Ma27": 6025220,
-      "aanderse": 7755101,
       "piotrkwiecinski": 2151333,
       "talyz": 63433
     },
@@ -1045,12 +1061,12 @@
     "description": "Maintain the standard environment and its surrounding logic.",
     "id": 11265412,
     "maintainers": {
-      "RossComputerGuy": 19699320,
-      "philiptaron": 43863
+      "RossComputerGuy": 19699320
     },
     "members": {
       "Ericson2314": 1055245,
       "emilazy": 18535642,
+      "philiptaron": 43863,
       "reckenrode": 7413633
     },
     "name": "stdenv"
