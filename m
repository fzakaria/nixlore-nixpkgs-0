From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/github-teams.json: Automated sync
Date: Mon, 30 Mar 2026 08:19:33 +0000
Message-ID: <504924.patch.7e535f879485@nixpkgs.nixlore.dev>
In-Reply-To: <504924@nixpkgs.nixlore.dev>
References: <504924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504924/commits/7e535f879485e7d680e9185d09b06a45704c85f9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/github-teams.json | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index a33b472708b8..6bf27e188fd0 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -278,7 +278,7 @@
     "name": "darwin-maintainers"
   },
   "documentation-team": {
-    "description": "Maintain nixpkgs/NixOS documentation and tools for building it. https://nixos.org/community/teams/documentation",
+    "description": "Owns the standards, tooling, and processes that keep NixOS documentation reliable.",
     "id": 6590023,
     "maintainers": {
       "hsjobeki": 50398876
@@ -839,6 +839,19 @@
     },
     "name": "Qt-KDE"
   },
+  "radicle": {
+    "description": "Maintain Radicle related packages, modules, and tests",
+    "id": 16784086,
+    "maintainers": {
+      "Defelo": 41747605
+    },
+    "members": {
+      "ju1m": 21160136,
+      "lorenzleutgeb": 542154,
+      "matthiasbeyer": 427866
+    },
+    "name": "Radicle"
+  },
   "reproducible": {
     "description": "Team that is interested in reproducible builds",
     "id": 7625643,
