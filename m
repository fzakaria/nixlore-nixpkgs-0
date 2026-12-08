From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/16] home-assistant: 2026.12.0 -> 2026.12.1
Date: Tue, 08 Dec 2026 00:27:09 +0000
Message-ID: <599026.patch.9b15f09519c8@nixpkgs.nixlore.dev>
In-Reply-To: <599026@nixpkgs.nixlore.dev>
References: <599026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599026/commits/9b15f09519c8116a43fccdd68e2fa8bdd1793069
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/home-assistant/core/compare/2026.12.0...2026.12.1

Changelog: https://github.com/home-assistant/core/releases/tag/2026.12.1
---
 pkgs/servers/home-assistant/component-packages.nix | 3 ++-
 pkgs/servers/home-assistant/default.nix            | 6 +++---
 2 files changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/home-assistant/component-packages.nix b/pkgs/servers/home-assistant/component-packages.nix
index 08e4e634d369..056aa1b85d67 100644
--- a/pkgs/servers/home-assistant/component-packages.nix
+++ b/pkgs/servers/home-assistant/component-packages.nix
@@ -2,7 +2,7 @@
 # Do not edit!
 
 {
-  version = "2026.12.0";
+  version = "2026.12.1";
   components = {
     "3_day_blinds" =
       ps: with ps; [
@@ -9334,6 +9334,7 @@
     "elkm1"
     "elmax"
     "elvia"
+    "emby"
     "emoncms"
     "emoncms_history"
     "emonitor"
diff --git a/pkgs/servers/home-assistant/default.nix b/pkgs/servers/home-assistant/default.nix
index 28ea491f5233..6617aed463ac 100644
--- a/pkgs/servers/home-assistant/default.nix
+++ b/pkgs/servers/home-assistant/default.nix
@@ -141,7 +141,7 @@ let
   extraBuildInputs = extraPackages python3Packages;
 
   # Don't forget to run update-component-packages.py after updating
-  hassVersion = "2026.12.0";
+  hassVersion = "2026.12.1";
 
 in
 python3Packages.buildPythonApplication rec {
@@ -162,13 +162,13 @@ python3Packages.buildPythonApplication rec {
     owner = "home-assistant";
     repo = "core";
     tag = version;
-    hash = "sha256-s4P23sBKoQgs8gzFFsAGaLMkN58OXoY7ihjdVS8ppUE=";
+    hash = "sha256-Gh4SASzKokmOTRGED9EfNA9JjuROuqjsK9qcCDZSVig=";
   };
 
   # Secondary source is pypi sdist for translations
   sdist = fetchPypi {
     inherit pname version;
-    hash = "sha256-bUP2JOcuzjddhExkCk+OGhWGnyn2UhXyt1A7pwQySd8=";
+    hash = "sha256-RAA1e5rvZ9L2Kp3T+sZSfqwlD4Me4t+61gNrJ876q0o=";
   };
 
   build-system = with python3Packages; [
