From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: drop wr0belj
Date: Sat, 10 Jan 2026 23:00:03 +0000
Message-ID: <478849.patch.9664e08e4b19@nixpkgs.nixlore.dev>
In-Reply-To: <478849@nixpkgs.nixlore.dev>
References: <478849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478849/commits/9664e08e4b19d76cd6f7bbebfd5044c966fe3282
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
index 29df4d5cdc6d..463aec5cc7d8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -28532,12 +28532,6 @@
     github = "wrrrzr";
     githubId = 161970349;
   };
-  wr0belj = {
-    name = "Jakub Wróbel";
-    email = "wrobel.jakub@protonmail.com";
-    github = "wr0belj";
-    githubId = 40501814;
-  };
   wr7 = {
     name = "wr7";
     email = "d-wr7@outlook.com";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7b95a1030df9..7adf797dd7cb 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -861,7 +861,6 @@ with lib.maintainers;
   redcodelabs = {
     members = [
       unrooted
-      wr0belj
       wintrmvte
     ];
     scope = "Maintain Red Code Labs related packages and modules.";
