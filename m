From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/24] lib.teams: Remove unused teams
Date: Tue, 28 Oct 2025 10:35:06 +0000
Message-ID: <456422.patch.2bf8058fbe59@nixpkgs.nixlore.dev>
In-Reply-To: <456422@nixpkgs.nixlore.dev>
References: <456422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456422/commits/2bf8058fbe59729809198038e246045c31b193df
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f3f9a335b5496ff8268258ea92e2093f1d5e5807)
---
 maintainers/team-list.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 5269c8b28e73..fcc1646c554a 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1105,13 +1105,6 @@ with lib.maintainers;
     shortName = "Red Code Labs";
   };
 
-  release = {
-    members = [ ];
-    github = "nixos-release-managers";
-    scope = "Manage the current nixpkgs/NixOS release.";
-    shortName = "Release";
-  };
-
   rocm = {
     members = [
       Flakebi
@@ -1124,13 +1117,6 @@ with lib.maintainers;
     shortName = "ROCm";
   };
 
-  ruby = {
-    members = [ ];
-    scope = "Maintain the Ruby interpreter and related packages.";
-    shortName = "Ruby";
-    enableFeatureFreezePing = true;
-  };
-
   rust = {
     members = [
       figsoda
