From: "Tom Herbers" <mail@tomherbers.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers/team-list: lxc: reuse github-teams membership
Date: Mon, 09 Mar 2026 15:12:35 +0000
Message-ID: <498260.patch.017b21c6f649@nixpkgs.nixlore.dev>
In-Reply-To: <498260@nixpkgs.nixlore.dev>
References: <498260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498260/commits/017b21c6f649bca921567afcf177d6456f9eaf9a
X-GitHub-Login: herbetom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This makes use of the already existing github-teams (which are automatically
synced) to maintainers/github-teams.json to keep track of team membership.
---
 maintainers/team-list.nix | 9 +--------
 1 file changed, 1 insertion(+), 8 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index bad67fd029fe..ac01e331f983 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -485,14 +485,7 @@ with lib.maintainers;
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
