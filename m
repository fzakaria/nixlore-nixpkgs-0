From: "rewine" <luhongxu@deepin.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers/teams: remove
Date: Sun, 21 Sep 2025 08:38:09 +0000
Message-ID: <444902.patch.21af5f728a4c@nixpkgs.nixlore.dev>
In-Reply-To: <444902@nixpkgs.nixlore.dev>
References: <444902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444902/commits/21af5f728a4c48d58dd3d67ddc9ddf0381ae42b2
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/422090
---
 maintainers/team-list.nix | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 962f02399dbb..177ea2db8319 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -315,13 +315,6 @@ with lib.maintainers;
     enableFeatureFreezePing = true;
   };
 
-  deepin = {
-    members = [ wineee ];
-    scope = "Maintain deepin desktop environment and related packages.";
-    shortName = "DDE";
-    enableFeatureFreezePing = true;
-  };
-
   deshaw = {
     # Verify additions to this team with at least one already existing member of the team.
     members = [
