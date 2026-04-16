From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] maintainers/github-teams.json: sync from master manually
Date: Thu, 16 Apr 2026 22:15:46 +0000
Message-ID: <510723.patch.6410119f5fc2@nixpkgs.nixlore.dev>
In-Reply-To: <510723@nixpkgs.nixlore.dev>
References: <510723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510723/commits/6410119f5fc25f6c8819fce9f28dd63485aa7592
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not-cherry-picked-because: the state of the files should be identical
---
 maintainers/github-teams.json | 27 +++++++++++++++------------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index c175479ffc98..29f5be17af91 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -228,6 +228,7 @@
       "kloenk": 12898828,
       "konradmalik": 13033392,
       "kubukoz": 894884,
+      "lilyball": 714,
       "lutzmor": 9321736,
       "magistau": 43097806,
       "maljub01": 350635,
@@ -266,6 +267,7 @@
       "willcohen": 5185341,
       "willjr": 5904828,
       "wldhx": 15619766,
+      "yamashitax": 99486674,
       "yeongsheng-tan": 809030,
       "youhaveme9": 58213083,
       "yzx9": 41458459,
@@ -276,9 +278,11 @@
   "documentation-team": {
     "description": "Owns the standards, tooling, and processes that keep NixOS documentation reliable.",
     "id": 6590023,
-    "maintainers": {},
+    "maintainers": {
+      "hsjobeki": 50398876
+    },
     "members": {
-      "hsjobeki": 50398876,
+      "friedow": 17351844,
       "wamirez": 24505474
     },
     "name": "Documentation Team"
@@ -507,7 +511,6 @@
     "id": 5536808,
     "maintainers": {
       "johanot": 998763,
-      "offlinehacker": 585547,
       "saschagrunert": 695473,
       "srhb": 219362
     },
@@ -562,7 +565,6 @@
     "members": {
       "Ericson2314": 1055245,
       "emilazy": 18535642,
-      "lovek323": 265084,
       "rrbutani": 7833358,
       "sternenseemann": 3154475
     },
@@ -614,9 +616,8 @@
     },
     "members": {
       "aanderse": 7755101,
-      "jnsgruk": 668505,
-      "megheaiulian": 1788114,
-      "mkg20001": 7735145
+      "herbetom": 15121114,
+      "megheaiulian": 1788114
     },
     "name": "LXC"
   },
@@ -682,12 +683,11 @@
     "description": "Maintain the official Nix formatter and apply it to Nixpkgs: https://nixos.org/community/teams/formatting/",
     "id": 9676823,
     "maintainers": {
-      "infinisil": 20525370,
+      "MattSturgeon": 5046562,
       "jfly": 277474
     },
     "members": {
       "0x4A6F": 9675338,
-      "MattSturgeon": 5046562,
       "Sereja313": 112060595,
       "dyegoaurelio": 42411160
     },
@@ -714,7 +714,7 @@
     "id": 3620128,
     "maintainers": {
       "jopejoe1": 34899572,
-      "leona-ya": 11006031
+      "yayayayaka": 73759599
     },
     "members": {},
     "name": "nixos-release-managers"
@@ -937,7 +937,9 @@
       "balsoft": 18467667,
       "infinisil": 20525370
     },
-    "members": {},
+    "members": {
+      "pyrox0": 35778371
+    },
     "name": "Security review"
   },
   "static": {
@@ -979,7 +981,8 @@
     "description": "Maintain systemd for NixOS",
     "id": 3894007,
     "maintainers": {
-      "flokli": 183879
+      "flokli": 183879,
+      "nikstur": 61635709
     },
     "members": {
       "ElvishJerricco": 1365692,
