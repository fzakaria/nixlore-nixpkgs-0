From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/github-teams.json: Automated sync
Date: Mon, 09 Mar 2026 19:54:47 +0000
Message-ID: <498332.patch.7541638705d9@nixpkgs.nixlore.dev>
In-Reply-To: <498332@nixpkgs.nixlore.dev>
References: <498332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498332/commits/7541638705d9ca16902faed025e135d42394fd06
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/github-teams.json | 28 ++++++++++++++++------------
 1 file changed, 16 insertions(+), 12 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index 32d107c1594a..7e43a17490d3 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -230,6 +230,7 @@
       "kloenk": 12898828,
       "konradmalik": 13033392,
       "kubukoz": 894884,
+      "lilyball": 714,
       "lutzmor": 9321736,
       "magistau": 43097806,
       "maljub01": 350635,
@@ -268,6 +269,7 @@
       "willcohen": 5185341,
       "willjr": 5904828,
       "wldhx": 15619766,
+      "yamashitax": 99486674,
       "yeongsheng-tan": 809030,
       "youhaveme9": 58213083,
       "yzx9": 41458459,
@@ -278,9 +280,11 @@
   "documentation-team": {
     "description": "Maintain nixpkgs/NixOS documentation and tools for building it. https://nixos.org/community/teams/documentation",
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
@@ -486,8 +490,7 @@
       "frederictobiasc": 26125115,
       "heywoodlh": 18178614,
       "maevii": 41077433,
-      "rorosen": 76747196,
-      "superherointj": 5861043
+      "rorosen": 76747196
     },
     "name": "k3s"
   },
@@ -616,9 +619,8 @@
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
@@ -684,12 +686,11 @@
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
@@ -716,7 +717,7 @@
     "id": 3620128,
     "maintainers": {
       "jopejoe1": 34899572,
-      "leona-ya": 11006031
+      "yayayayaka": 73759599
     },
     "members": {},
     "name": "nixos-release-managers"
@@ -926,7 +927,9 @@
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
@@ -968,7 +971,8 @@
     "description": "Maintain systemd for NixOS",
     "id": 3894007,
     "maintainers": {
-      "flokli": 183879
+      "flokli": 183879,
+      "nikstur": 61635709
     },
     "members": {
       "ElvishJerricco": 1365692,
