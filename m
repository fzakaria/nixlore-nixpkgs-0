From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.grafadruid-druid-datasource: 1.7.0 -> 1.8.0
Date: Fri, 01 May 2026 16:55:18 +0000
Message-ID: <515539.patch.51716f8075c7@nixpkgs.nixlore.dev>
In-Reply-To: <515539@nixpkgs.nixlore.dev>
References: <515539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515539/commits/51716f8075c72ecf2e4aa77e7241ffb464f9d608
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana/plugins/grafadruid-druid-datasource/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix
index adc045f07dc0..dae817af6bb0 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix
@@ -2,8 +2,8 @@
 
 grafanaPlugin {
   pname = "grafadruid-druid-datasource";
-  version = "1.7.0";
-  zipHash = "sha256-aVAIk5x+zKdq5SYjsl5LekZ96LW7g/ykaq/lPUNUi7k=";
+  version = "1.8.0";
+  zipHash = "sha256-iCd6OejO+AQtN3tzEJUDZUGa4Fg1X9k4DzUXN9U0Udc=";
   meta = {
     description = "Connects Grafana to Druid";
     license = lib.licenses.asl20;
