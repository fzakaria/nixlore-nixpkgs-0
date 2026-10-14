From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/github-teams.json: Automated sync
Date: Wed, 14 Oct 2026 13:21:56 +0000
Message-ID: <574010.patch.a366008fa316@nixpkgs.nixlore.dev>
In-Reply-To: <574010@nixpkgs.nixlore.dev>
References: <574010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574010/commits/a366008fa316daafb67e2f87e116d5deabe14a65
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0c46719fe96d491b31ace0c8b6a50a6994b93c66)
---
 maintainers/github-teams.json | 29 ++++++++++++++++++++++++++---
 1 file changed, 26 insertions(+), 3 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index 7c95427c6372..90998e023f38 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -83,6 +83,18 @@
     "members": {},
     "name": "bootstrapping"
   },
+  "calamares-nixos-extensions": {
+    "description": "Maintainers of the calamares-nixos-extensions",
+    "id": 5946247,
+    "maintainers": {
+      "ElvishJerricco": 1365692,
+      "RaitoBezarius": 314564,
+      "lulu-berlin": 10565807,
+      "vlinkz": 20145996
+    },
+    "members": {},
+    "name": "calamares-nixos-extensions"
+  },
   "categorization": {
     "description": "Maintain the categorization system in Nixpkgs, per RFC 0146. This team has authority over all categorization issues in Nixpkgs. Matrix: https://matrix.to/#/%23nixpkgs-categorization:matrix.org",
     "id": 11723948,
@@ -391,7 +403,8 @@
       "jtojnar": 705123
     },
     "members": {
-      "Hythera": 87016780
+      "Hythera": 87016780,
+      "hesiod": 3159881
     },
     "name": "Freedesktop"
   },
@@ -482,8 +495,7 @@
       "kalbasit": 87115
     },
     "members": {
-      "mfrw": 4929861,
-      "qbit": 68368
+      "mfrw": 4929861
     },
     "name": "golang"
   },
@@ -1045,6 +1057,17 @@
     },
     "name": "systemd"
   },
+  "tenstorrent": {
+    "description": "Maintain Tenstorrent-related packages ",
+    "id": 19876744,
+    "maintainers": {
+      "RossComputerGuy": 19699320,
+      "ju1m": 21160136,
+      "liberodark": 4238928
+    },
+    "members": {},
+    "name": "tenstorrent"
+  },
   "test-driver": {
     "description": "Maintain the NixOS integration test driver.",
     "id": 18201265,
