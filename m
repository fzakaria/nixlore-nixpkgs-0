From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.grafana-metricsdrilldown-app: 2.5.0 -> 2.5.1
Date: Thu, 27 Aug 2026 20:52:47 +0000
Message-ID: <557164.patch.0f1185b0da55@nixpkgs.nixlore.dev>
In-Reply-To: <557164@nixpkgs.nixlore.dev>
References: <557164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557164/commits/0f1185b0da5597d1e6a0c2517251819655aec1b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana/plugins/grafana-metricsdrilldown-app/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-metricsdrilldown-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-metricsdrilldown-app/default.nix
index 07ec7973090c..1c46ef29b743 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-metricsdrilldown-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-metricsdrilldown-app/default.nix
@@ -2,8 +2,8 @@
 
 grafanaPlugin {
   pname = "grafana-metricsdrilldown-app";
-  version = "2.5.0";
-  zipHash = "sha256-AVWcT2SORlVYmHjTNX50S+3CKbtsuM1fRU290qfGYcs=";
+  version = "2.5.1";
+  zipHash = "sha256-vsrDbQhRkAHZayBFCVM7zu9bMji+I7XO+AxZL6y0TaU=";
   meta = {
     description = "Queryless experience for browsing Prometheus-compatible metrics. Quickly find related metrics without writing PromQL queries";
     license = lib.licenses.agpl3Only;
