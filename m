From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: drop dpausp
Date: Sat, 10 Jan 2026 20:46:24 +0000
Message-ID: <478808.patch.6b395c955f68@nixpkgs.nixlore.dev>
In-Reply-To: <478808@nixpkgs.nixlore.dev>
References: <478808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478808/commits/6b395c955f687ffbef6f70826406dbabcb7b117e
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2024, except for one comment in May 2025. Dropping
according to maintainer guidelines.
---
 maintainers/maintainer-list.nix                            | 7 -------
 maintainers/team-list.nix                                  | 1 -
 pkgs/by-name/el/eliot-tree/package.nix                     | 1 -
 pkgs/development/python-modules/eliot/default.nix          | 1 -
 pkgs/development/python-modules/myst-docutils/default.nix  | 1 -
 .../web-apps/discourse/plugins/discourse-docs/default.nix  | 1 -
 .../discourse/plugins/discourse-prometheus/default.nix     | 1 -
 .../discourse/plugins/discourse-saved-searches/default.nix | 1 -
 8 files changed, 14 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 29df4d5cdc6d..219b18555eeb 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -6997,13 +6997,6 @@
     githubId = 974130;
     name = "David Pätzel";
   };
-  dpausp = {
-    email = "dpausp@posteo.de";
-    github = "dpausp";
-    githubId = 1965950;
-    name = "Tobias Stenzel";
-    keys = [ { fingerprint = "4749 0887 CF3B 85A1 6355  C671 78C7 DD40 DF23 FB16"; } ];
-  };
   dpc = {
     email = "dpc@dpc.pw";
     github = "dpc";
diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index 7b95a1030df9..9594a7b5f7e5 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -363,7 +363,6 @@ with lib.maintainers;
     # Verify additions by approval of an already existing member of the team.
     members = [
       theuni
-      dpausp
       frlan
       leona
       osnyx
diff --git a/pkgs/by-name/el/eliot-tree/package.nix b/pkgs/by-name/el/eliot-tree/package.nix
index 637f4af95be0..5b7fa0a7a91f 100644
--- a/pkgs/by-name/el/eliot-tree/package.nix
+++ b/pkgs/by-name/el/eliot-tree/package.nix
@@ -46,6 +46,5 @@ python3Packages.buildPythonApplication rec {
     description = "Render Eliot logs as an ASCII tree";
     mainProgram = "eliot-tree";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.dpausp ];
   };
 }
diff --git a/pkgs/development/python-modules/eliot/default.nix b/pkgs/development/python-modules/eliot/default.nix
index 7ac0377af170..f4f16726142e 100644
--- a/pkgs/development/python-modules/eliot/default.nix
+++ b/pkgs/development/python-modules/eliot/default.nix
@@ -68,6 +68,5 @@ buildPythonPackage rec {
     changelog = "https://github.com/itamarst/eliot/blob/${version}/docs/source/news.rst";
     mainProgram = "eliot-prettyprint";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ dpausp ];
   };
 }
diff --git a/pkgs/development/python-modules/myst-docutils/default.nix b/pkgs/development/python-modules/myst-docutils/default.nix
index 20bd477e2654..9b6006171596 100644
--- a/pkgs/development/python-modules/myst-docutils/default.nix
+++ b/pkgs/development/python-modules/myst-docutils/default.nix
@@ -74,6 +74,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/executablebooks/MyST-Parser";
     changelog = "https://github.com/executablebooks/MyST-Parser/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ dpausp ];
   };
 }
diff --git a/pkgs/servers/web-apps/discourse/plugins/discourse-docs/default.nix b/pkgs/servers/web-apps/discourse/plugins/discourse-docs/default.nix
index 931f5d8d7d9b..acb5b9cfe7de 100644
--- a/pkgs/servers/web-apps/discourse/plugins/discourse-docs/default.nix
+++ b/pkgs/servers/web-apps/discourse/plugins/discourse-docs/default.nix
@@ -14,7 +14,6 @@ mkDiscoursePlugin {
   };
   meta = {
     homepage = "https://github.com/discourse/discourse-docs";
-    maintainers = with lib.maintainers; [ dpausp ];
     license = lib.licenses.mit;
     description = "Find and filter knowledge base topics";
   };
diff --git a/pkgs/servers/web-apps/discourse/plugins/discourse-prometheus/default.nix b/pkgs/servers/web-apps/discourse/plugins/discourse-prometheus/default.nix
index 0dce7ec38416..d9d79b976487 100644
--- a/pkgs/servers/web-apps/discourse/plugins/discourse-prometheus/default.nix
+++ b/pkgs/servers/web-apps/discourse/plugins/discourse-prometheus/default.nix
@@ -23,7 +23,6 @@ mkDiscoursePlugin {
 
   meta = {
     homepage = "https://github.com/discourse/discourse-prometheus";
-    maintainers = with lib.maintainers; [ dpausp ];
     license = lib.licenses.mit;
     description = "Official Discourse Plugin for Prometheus Monitoring";
   };
diff --git a/pkgs/servers/web-apps/discourse/plugins/discourse-saved-searches/default.nix b/pkgs/servers/web-apps/discourse/plugins/discourse-saved-searches/default.nix
index 4010a455c5a2..e6c93a3c91a2 100644
--- a/pkgs/servers/web-apps/discourse/plugins/discourse-saved-searches/default.nix
+++ b/pkgs/servers/web-apps/discourse/plugins/discourse-saved-searches/default.nix
@@ -14,7 +14,6 @@ mkDiscoursePlugin {
   };
   meta = {
     homepage = "https://github.com/discourse/discourse-saved-searches";
-    maintainers = with lib.maintainers; [ dpausp ];
     license = lib.licenses.mit;
     description = "Allow users to save searches and be notified of new results";
   };
