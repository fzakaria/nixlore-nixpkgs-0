From: "nixpkgs-ci" <nixpkgs-ci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/github-teams.json: Automated sync
Date: Mon, 29 Jun 2026 20:51:29 +0000
Message-ID: <536798.patch.a441240177c7@nixpkgs.nixlore.dev>
In-Reply-To: <536798@nixpkgs.nixlore.dev>
References: <536798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536798/commits/a441240177c77547f042ee56900008fdb48ea554
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 134af3cef3a288e6d9849cd3aa8f26cf75cf7032)
---
 maintainers/github-teams.json | 15 +++++++++++++--
 1 file changed, 13 insertions(+), 2 deletions(-)

diff --git a/maintainers/github-teams.json b/maintainers/github-teams.json
index b1901f4c40ec..8668d1a02ecd 100644
--- a/maintainers/github-teams.json
+++ b/maintainers/github-teams.json
@@ -410,6 +410,18 @@
     },
     "name": "GNOME"
   },
+  "gnome-circle": {
+    "description": "Maintain GNOME Circle applications.",
+    "id": 18234720,
+    "maintainers": {
+      "Aleksanaa": 42209822,
+      "Hythera": 87016780,
+      "getchoo": 48872998,
+      "michaelgrahamevans": 5932424
+    },
+    "members": {},
+    "name": "GNOME Circle"
+  },
   "golang": {
     "description": "Maintain Golang compilers",
     "id": 4020424,
@@ -937,8 +949,7 @@
     "description": "Reviews changes to core packages for Nixpkgs security vulnerabilities: https://github.com/NixOS/nixpkgs/issues/494349",
     "id": 16430758,
     "maintainers": {
-      "balsoft": 18467667,
-      "infinisil": 20525370
+      "balsoft": 18467667
     },
     "members": {
       "andir": 638836,
