From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: lxc: reuse github-teams membership
Date: Thu, 12 Mar 2026 01:58:32 +0000
Message-ID: <499119.patch.9c1925767f1b@nixpkgs.nixlore.dev>
In-Reply-To: <499119@nixpkgs.nixlore.dev>
References: <499119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499119/commits/9c1925767f1b33e658e789409e6a6bb5136504a3
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes use of the already existing github-teams (which are automatically
synced) to maintainers/github-teams.json to keep track of team membership.

(cherry picked from commit 017b21c6f649bca921567afcf177d6456f9eaf9a)
---
 maintainers/team-list.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index c79a55689cce..3c791e8a9edf 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -626,14 +626,7 @@ with lib.maintainers;
   };
 
   lxc = {
-    members = [
-      aanderse
-      adamcstephens
-      megheaiulian
-      mkg20001
-    ];
-    scope = "All things linuxcontainers. Incus, LXC, and related packages.";
-    shortName = "lxc";
+    github = "lxc";
   };
 
   lxqt = {
