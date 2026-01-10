From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: drop roelvandijk
Date: Sat, 10 Jan 2026 21:22:51 +0000
Message-ID: <478825.patch.e5d1f9c15a84@nixpkgs.nixlore.dev>
In-Reply-To: <478825@nixpkgs.nixlore.dev>
References: <478825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478825/commits/e5d1f9c15a84409c6b9c1572b609e238b18ae53b
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since at least 2022. Dropping according to maintainer
guidelines.
---
 maintainers/maintainer-list.nix      | 6 ------
 maintainers/team-list.nix            | 1 -
 nixos/modules/hardware/openrazer.nix | 4 ----
 3 files changed, 11 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 29df4d5cdc6d..320fdf579aed 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22688,12 +22688,6 @@
     githubId = 53882428;
     name = "Erik Rodriguez";
   };
-  roelvandijk = {
-    email = "roel@lambdacube.nl";
-    github = "roelvandijk";
-    githubId = 710906;
-    name = "Roel van Dijk";
-  };
   rogarb = {
     email = "rogarb@rgarbage.fr";
     github = "rogarb";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7b95a1030df9..32025edc554d 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -615,7 +615,6 @@ with lib.maintainers;
   lumiguide = {
     # Verify additions by approval of an already existing member of the team.
     members = [
-      roelvandijk
       lucus16
     ];
     scope = "Group registration for LumiGuide employees who collectively maintain packages.";
diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
index 470d451439d4..7572da06a4eb 100644
--- a/nixos/modules/hardware/openrazer.nix
+++ b/nixos/modules/hardware/openrazer.nix
@@ -177,8 +177,4 @@ in
       };
     };
   };
-
-  meta = {
-    maintainers = with lib.maintainers; [ roelvandijk ];
-  };
 }
