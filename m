From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/github-teams.json: Automated sync
Date: Sat, 25 Jul 2026 01:23:27 +0000
Message-ID: <545458.patch.cdfcd7416a9e@nixpkgs.nixlore.dev>
In-Reply-To: <545458@nixpkgs.nixlore.dev>
References: <545458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545458/commits/cdfcd7416a9ef9bdc7cde4c9729c700586a81ce6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
