From: "Shawn8901" <shawn8901@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grafanaPlugins.victoriametrics-logs-datasource: add shawn8901 as maintainer
Date: Mon, 29 Sep 2025 21:51:31 +0000
Message-ID: <447315.patch.2b52708f5810@nixpkgs.nixlore.dev>
In-Reply-To: <447315@nixpkgs.nixlore.dev>
References: <447315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447315/commits/2b52708f581008bf8c798e1c8a51c7536a08d89a
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/victoriametrics-logs-datasource/default.nix      | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/default.nix
index ace0cf26f63e..a6e0f428b585 100644
--- a/pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-logs-datasource/default.nix
@@ -7,7 +7,10 @@ grafanaPlugin {
   meta = {
     description = "Grafana datasource for VictoriaLogs";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ samw ];
+    maintainers = with lib.maintainers; [
+      samw
+      shawn8901
+    ];
     platforms = lib.platforms.unix;
   };
 }
