From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove nukaduka
Date: Mon, 07 Dec 2026 17:24:23 +0000
Message-ID: <598838.patch.8ce428812496@nixpkgs.nixlore.dev>
In-Reply-To: <598838@nixpkgs.nixlore.dev>
References: <598838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598838/commits/8ce4288124960c3de844ffd023dfbcbd5c46c8f1
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an org member, and apparently inactive.
---
 maintainers/maintainer-list.nix                             | 6 ------
 nixos/tests/kthxbye.nix                                     | 4 ++--
 pkgs/by-name/ka/karma/package.nix                           | 1 -
 pkgs/by-name/kt/kthxbye/package.nix                         | 2 +-
 pkgs/by-name/pr/prometheus-pve-exporter/package.nix         | 2 +-
 .../grafana/plugins/grafadruid-druid-datasource/default.nix | 2 +-
 6 files changed, 5 insertions(+), 12 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3db446864cc3..14c17b5f18c1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -22277,12 +22277,6 @@
     githubId = 145666753;
     name = "nuexq";
   };
-  nukaduka = {
-    email = "ksgokte@gmail.com";
-    github = "NukaDuka";
-    githubId = 22592293;
-    name = "Kartik Gokte";
-  };
   nukdokplex = {
     email = "nukdokplex@nukdokplex.ru";
     github = "nukdokplex";
diff --git a/nixos/tests/kthxbye.nix b/nixos/tests/kthxbye.nix
index 57f3f4b7e5c6..57029339e18a 100644
--- a/nixos/tests/kthxbye.nix
+++ b/nixos/tests/kthxbye.nix
@@ -2,8 +2,8 @@
 {
   name = "kthxbye";
 
-  meta = with lib.maintainers; {
-    maintainers = [ nukaduka ];
+  meta = {
+    maintainers = [ ];
   };
 
   nodes.server =
diff --git a/pkgs/by-name/ka/karma/package.nix b/pkgs/by-name/ka/karma/package.nix
index 79e2c73642ab..19cfc774c065 100644
--- a/pkgs/by-name/ka/karma/package.nix
+++ b/pkgs/by-name/ka/karma/package.nix
@@ -66,7 +66,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://karma-dashboard.io/";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
-      nukaduka
       kraftnix
     ];
   };
diff --git a/pkgs/by-name/kt/kthxbye/package.nix b/pkgs/by-name/kt/kthxbye/package.nix
index 8fedfcd1916a..e2b5e7f4208e 100644
--- a/pkgs/by-name/kt/kthxbye/package.nix
+++ b/pkgs/by-name/kt/kthxbye/package.nix
@@ -36,6 +36,6 @@ buildGoModule rec {
     mainProgram = "kthxbye";
     homepage = "https://github.com/prymitive/kthxbye";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ nukaduka ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/by-name/pr/prometheus-pve-exporter/package.nix b/pkgs/by-name/pr/prometheus-pve-exporter/package.nix
index 181cd906eb1a..77026e394629 100644
--- a/pkgs/by-name/pr/prometheus-pve-exporter/package.nix
+++ b/pkgs/by-name/pr/prometheus-pve-exporter/package.nix
@@ -38,6 +38,6 @@ python3.pkgs.buildPythonApplication rec {
     mainProgram = "pve_exporter";
     homepage = "https://github.com/prometheus-pve/prometheus-pve-exporter";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ nukaduka ];
+    maintainers = [ ];
   };
 }
diff --git a/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix
index 1942780acc29..25923bca34d0 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix
@@ -6,6 +6,6 @@ grafanaPlugin {
   meta = {
     description = "Connects Grafana to Druid";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ nukaduka ];
+    maintainers = [ ];
   };
 }
