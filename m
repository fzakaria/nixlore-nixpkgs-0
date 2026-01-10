From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] teams/cloudposse: drop
Date: Sat, 10 Jan 2026 19:27:05 +0000
Message-ID: <478790.patch.4e52c4ed306f@nixpkgs.nixlore.dev>
In-Reply-To: <478790@nixpkgs.nixlore.dev>
References: <478790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478790/commits/4e52c4ed306f414b11579081432fc6dd3ae713d6
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Empty team without members after removal of inactive maintainer.
---
 maintainers/team-list.nix         | 6 ------
 pkgs/by-name/at/atmos/package.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 3a369e577c42..e73ebcc14441 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -141,12 +141,6 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
-  cloudposse = {
-    scope = "Maintain atmos and applications made by the Cloud Posse team.";
-    shortName = "CloudPosse";
-    enableFeatureFreezePing = true;
-  };
-
   coq = {
     members = [
       cohencyril
diff --git a/pkgs/by-name/at/atmos/package.nix b/pkgs/by-name/at/atmos/package.nix
index b63eeef11134..78e6c6c27e68 100644
--- a/pkgs/by-name/at/atmos/package.nix
+++ b/pkgs/by-name/at/atmos/package.nix
@@ -54,6 +54,5 @@ buildGoModule (finalAttrs: {
     description = "Universal Tool for DevOps and Cloud Automation (works with terraform, helm, helmfile, etc)";
     mainProgram = "atmos";
     license = lib.licenses.asl20;
-    teams = [ lib.teams.cloudposse ];
   };
 })
