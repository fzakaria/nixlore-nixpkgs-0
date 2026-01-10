From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: drop dudymas
Date: Sat, 10 Jan 2026 19:27:04 +0000
Message-ID: <478790.patch.1fa522b9db73@nixpkgs.nixlore.dev>
In-Reply-To: <478790@nixpkgs.nixlore.dev>
References: <478790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478790/commits/1fa522b9db7323d75fef82d0de806725ba4baf22
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive for half a year. Dropping according to maintainer guidelines.
---
 maintainers/maintainer-list.nix | 6 ------
 maintainers/team-list.nix       | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 25280bec5ac5..0a578c2882d7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -7188,12 +7188,6 @@
     name = "Louis Orleans";
     keys = [ { fingerprint = "llSOkL8Tn5+LOmWa4PDci+dQXZIRy11NSumDiFzNkAM"; } ];
   };
-  dudymas = {
-    email = "jeremy.white@cloudposse.com";
-    github = "dudymas";
-    githubId = 928448;
-    name = "Jeremy White";
-  };
   dukc = {
     email = "ajieskola@gmail.com";
     github = "dukc";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index fe37f175fff7..3a369e577c42 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -142,7 +142,6 @@ with lib.maintainers;
   };
 
   cloudposse = {
-    members = [ dudymas ];
     scope = "Maintain atmos and applications made by the Cloud Posse team.";
     shortName = "CloudPosse";
     enableFeatureFreezePing = true;
