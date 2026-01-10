From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: drop mockersf
Date: Sat, 10 Jan 2026 20:53:04 +0000
Message-ID: <478812.patch.0b33339a16b5@nixpkgs.nixlore.dev>
In-Reply-To: <478812@nixpkgs.nixlore.dev>
References: <478812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478812/commits/0b33339a16b5e3c7a85f00ae7db65d211cf72712
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since their addition in August 2025. Removing according to the
maintainer guidelines.
---
 maintainers/maintainer-list.nix | 6 ------
 maintainers/team-list.nix       | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 29df4d5cdc6d..6b52c7e7dcfd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -17617,12 +17617,6 @@
       }
     ];
   };
-  mockersf = {
-    email = "francois.mockers@vleue.com";
-    github = "mockersf";
-    githubId = 8672791;
-    name = "François Mockers";
-  };
   modderme123 = {
     email = "modderme123@gmail.com";
     github = "milomg";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7b95a1030df9..b766cd52d7d8 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -398,7 +398,6 @@ with lib.maintainers;
     # Verify additions to this team with at least one already existing member of the team.
     members = [
       lpostula
-      mockersf
       NthTensor
     ];
     scope = "Group registration for packages maintained by Foresight Spatial Labs.";
