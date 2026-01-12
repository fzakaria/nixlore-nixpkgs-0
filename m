From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.grafana-polystat-panel: 2.1.15 -> 2.1.16
Date: Mon, 12 Jan 2026 04:15:29 +0000
Message-ID: <479227.patch.c695914afcb6@nixpkgs.nixlore.dev>
In-Reply-To: <479227@nixpkgs.nixlore.dev>
References: <479227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479227/commits/c695914afcb6a8c7f7ac6d6f9a627adb055ebb9c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana/plugins/grafana-polystat-panel/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-polystat-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-polystat-panel/default.nix
index 49a03ce04322..8b9b8438fa00 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-polystat-panel/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-polystat-panel/default.nix
@@ -2,8 +2,8 @@
 
 grafanaPlugin {
   pname = "grafana-polystat-panel";
-  version = "2.1.15";
-  zipHash = "sha256-l6jhlnZ9E8OdCHcX0HMpD1VjShq+mtBYeciPNkzsjlA=";
+  version = "2.1.16";
+  zipHash = "sha256-Lxug7dL33I5VDtwE5cZLa6LyCOMF244ETYY/ORvndTc=";
   meta = {
     description = "Hexagonal multi-stat panel for Grafana";
     license = lib.licenses.asl20;
