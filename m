From: "Silvan Mosberger" <silvan.mosberger@moduscreate.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/11] lib.teams: Remove unused teams
Date: Sat, 11 Oct 2025 01:15:06 +0000
Message-ID: <450864.patch.f3f9a335b549@nixpkgs.nixlore.dev>
In-Reply-To: <450864@nixpkgs.nixlore.dev>
References: <450864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450864/commits/f3f9a335b5496ff8268258ea92e2093f1d5e5807
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix | 14 --------------
 1 file changed, 14 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 89fcb5dc007e..05618888e41f 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -1134,13 +1134,6 @@ with lib.maintainers;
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
@@ -1153,13 +1146,6 @@ with lib.maintainers;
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
