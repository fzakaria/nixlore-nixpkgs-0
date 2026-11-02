From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/github-teams.json: Automated sync
Date: Mon, 02 Nov 2026 02:41:40 +0000
Message-ID: <582061.patch.ead24208fc3b@nixpkgs.nixlore.dev>
In-Reply-To: <582061@nixpkgs.nixlore.dev>
References: <582061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582061/commits/ead24208fc3bb2b39b9bddda6ed16072c27ae22e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/github-teams.json | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index b6a6d34e9f83..2d4b8f90f53f 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -809,13 +809,15 @@
     "name": "nixpkgs-merge-bot"
   },
   "node": {
-    "description": "Maintains Node.js runtimes and build tooling.\r\n\r\n\"JS is hecked, thanks for coming to my TED Talk\" - @lilyinstarlight",
+    "description": "Maintains Node.js runtimes and build tooling.",
     "id": 7309872,
     "maintainers": {
-      "lilyinstarlight": 298109,
       "winterqt": 78392041
     },
-    "members": {},
+    "members": {
+      "Scrumplex": 11587657,
+      "aduh95": 14309773
+    },
     "name": "Node"
   },
   "ocaml": {
@@ -970,7 +972,9 @@
       "Mic92": 96200,
       "winterqt": 78392041
     },
-    "members": {},
+    "members": {
+      "whispersofthedawn": 78233879
+    },
     "name": "rust"
   },
   "scala": {
