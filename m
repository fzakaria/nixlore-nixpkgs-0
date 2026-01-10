From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: drop n0emis
Date: Sat, 10 Jan 2026 23:31:07 +0000
Message-ID: <478870.patch.815ae19f6f8b@nixpkgs.nixlore.dev>
In-Reply-To: <478870@nixpkgs.nixlore.dev>
References: <478870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478870/commits/815ae19f6f8b4d7ffd94d505cb331285f3f17ced
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not reacting to maintainer pings for more than half a year. Dropping
according to maintainer guidelines.
---
 maintainers/maintainer-list.nix | 6 ------
 maintainers/team-list.nix       | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7871d5523d49..1ba8df33734d 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -18195,12 +18195,6 @@
     githubId = 61601147;
     name = "basti n00b0ss";
   };
-  n0emis = {
-    email = "nixpkgs@n0emis.network";
-    github = "n0emis";
-    githubId = 22817873;
-    name = "Ember Keske";
-  };
   n3oney = {
     name = "Michał Minarowski";
     email = "nixpkgs@neoney.dev";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index baa945e20841..6a45c1d74c55 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -838,7 +838,6 @@ with lib.maintainers;
 
   wdz = {
     members = [
-      n0emis
       johannwagner
       yuka
     ];
