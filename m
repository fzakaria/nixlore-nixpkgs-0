From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] teams/fslabs: drop
Date: Sat, 10 Jan 2026 20:53:06 +0000
Message-ID: <478812.patch.b43b145639f8@nixpkgs.nixlore.dev>
In-Reply-To: <478812@nixpkgs.nixlore.dev>
References: <478812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478812/commits/b43b145639f855bc4041aaa00d4e40ff602eb151
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/team-list.nix                                | 9 ---------
 .../plugins/grafana-exploretraces-app/default.nix        | 2 +-
 .../grafana/plugins/grafana-lokiexplore-app/default.nix  | 2 +-
 .../grafana/plugins/grafana-oncall-app/default.nix       | 2 +-
 .../grafana/plugins/grafana-pyroscope-app/default.nix    | 2 +-
 5 files changed, 4 insertions(+), 13 deletions(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index fc6768b08047..f9cce198d97f 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -394,15 +394,6 @@ with lib.maintainers;
     github = "freedesktop";
   };
 
-  fslabs = {
-    # Verify additions to this team with at least one already existing member of the team.
-    members = [
-      lpostula
-    ];
-    scope = "Group registration for packages maintained by Foresight Spatial Labs.";
-    shortName = "Foresight Spatial Labs employees";
-  };
-
   gcc = {
     members = [
       synthetica
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/default.nix
index a5c62f35b612..b443e16cc6fa 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/default.nix
@@ -7,7 +7,7 @@ grafanaPlugin {
   meta = {
     description = "Opinionated traces app";
     license = lib.licenses.agpl3Only;
-    teams = [ lib.teams.fslabs ];
+    maintainers = with lib.maintainers; [ lpostula ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-lokiexplore-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-lokiexplore-app/default.nix
index 5c81315bd639..92b882907fc4 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-lokiexplore-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-lokiexplore-app/default.nix
@@ -7,7 +7,7 @@ grafanaPlugin {
   meta = {
     description = "Browse Loki logs without the need for writing complex queries";
     license = lib.licenses.agpl3Only;
-    teams = [ lib.teams.fslabs ];
+    maintainers = with lib.maintainers; [ lpostula ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
index fc8617ecd582..2039160a6437 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
@@ -7,7 +7,7 @@ grafanaPlugin {
   meta = {
     description = "Developer-friendly incident response for Grafana";
     license = lib.licenses.agpl3Only;
-    teams = [ lib.teams.fslabs ];
+    maintainers = with lib.maintainers; [ lpostula ];
     platforms = lib.platforms.unix;
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-pyroscope-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-pyroscope-app/default.nix
index 04486f08f241..4b42fbb8c125 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-pyroscope-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-pyroscope-app/default.nix
@@ -7,7 +7,7 @@ grafanaPlugin {
   meta = {
     description = "Integrate seamlessly with Pyroscope, the open-source continuous profiling platform, providing a smooth, query-less experience for browsing and analyzing profiling data";
     license = lib.licenses.agpl3Only;
-    teams = [ lib.teams.fslabs ];
+    maintainers = with lib.maintainers; [ lpostula ];
     platforms = lib.platforms.unix;
   };
 }
