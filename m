From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: drop wintrmvte
Date: Sat, 10 Jan 2026 23:00:04 +0000
Message-ID: <478849.patch.81e9157d043f@nixpkgs.nixlore.dev>
In-Reply-To: <478849@nixpkgs.nixlore.dev>
References: <478849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478849/commits/81e9157d043fb959306c076416f5143b98d2e58b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was added in 2021, but never had any activity in Nixpkgs. Dropping
according to the maintainer guidelines.
---
 maintainers/maintainer-list.nix | 6 ------
 maintainers/team-list.nix       | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 463aec5cc7d8..ec25489d2dd9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28387,12 +28387,6 @@
     githubId = 78392041;
     name = "Winter";
   };
-  wintrmvte = {
-    name = "Jakub Lutczyn";
-    email = "kubalutczyn@gmail.com";
-    github = "wintrmvte";
-    githubId = 41823252;
-  };
   wirew0rm = {
     email = "alex@wirew0rm.de";
     github = "wirew0rm";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7adf797dd7cb..eefd601a8c1d 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -861,7 +861,6 @@ with lib.maintainers;
   redcodelabs = {
     members = [
       unrooted
-      wintrmvte
     ];
     scope = "Maintain Red Code Labs related packages and modules.";
     shortName = "Red Code Labs";
