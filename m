From: "Marie Ramlow" <me@nycode.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.grafana-metricsdrilldown-app: fix maintainer entry
Date: Fri, 18 Jul 2025 10:29:51 +0000
Message-ID: <426333.patch.3d9c7c0e5f20@nixpkgs.nixlore.dev>
In-Reply-To: <426333@nixpkgs.nixlore.dev>
References: <426333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426333/commits/3d9c7c0e5f200579f2d54b0652209af84e49c329
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana/plugins/grafana-metricsdrilldown-app/default.nix    | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-metricsdrilldown-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-metricsdrilldown-app/default.nix
index 91d3f474316d..37653f3e89a7 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-metricsdrilldown-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-metricsdrilldown-app/default.nix
@@ -7,7 +7,7 @@ grafanaPlugin {
   meta = with lib; {
     description = "The Grafana Metrics Drilldown app provides a queryless experience for browsing Prometheus-compatible metrics. Quickly find related metrics without writing PromQL queries.";
     license = licenses.agpl3Only;
-    teams = [ lib.maintainers.marcel ];
+    maintainers = [ lib.maintainers.marcel ];
     platforms = platforms.unix;
   };
 }
