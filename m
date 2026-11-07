From: "HotelLima521" <HotelLima521@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] maintainers/github-teams.json: Automated sync
Date: Sat, 07 Nov 2026 17:47:48 +0000
Message-ID: <584605.patch.6e9702212abc@nixpkgs.nixlore.dev>
In-Reply-To: <584605@nixpkgs.nixlore.dev>
References: <584605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584605/commits/6e9702212abc23fbab28de3e5a1e04710308659a
X-GitHub-Login: HotelLima521
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ead24208fc3bb2b39b9bddda6ed16072c27ae22e)
---
 maintainers/github-teams.json | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index a834dd35c856..0d2353d3da41 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -808,13 +808,15 @@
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
@@ -968,7 +970,9 @@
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
