From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/github-teams.json: Automated sync
Date: Mon, 27 Jul 2026 21:02:18 +0000
Message-ID: <546433.patch.93ae442ddeba@nixpkgs.nixlore.dev>
In-Reply-To: <546433@nixpkgs.nixlore.dev>
References: <546433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546433/commits/93ae442ddeba22b497260f672c724cd7442e469a
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cdfcd7416a9ef9bdc7cde4c9729c700586a81ce6)
---
 maintainers/github-teams.json | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index 8c1abf72ed9e..5df1479fcfbf 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -65,6 +65,17 @@
     },
     "name": "Beam"
   },
+  "boot-security": {
+    "description": "Maintain support for boot security technologies like Secure Boot",
+    "id": 18686947,
+    "maintainers": {
+      "emilazy": 18535642
+    },
+    "members": {
+      "ElvishJerricco": 1365692
+    },
+    "name": "Boot security"
+  },
   "bootstrapping": {
     "description": "coordinates efforts towards bootstrappable builds (see https://bootstrappable.org/)",
     "id": 9141350,
@@ -369,7 +380,9 @@
     "maintainers": {
       "jtojnar": 705123
     },
-    "members": {},
+    "members": {
+      "Hythera": 87016780
+    },
     "name": "Freedesktop"
   },
   "geospatial": {
