From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] grafanaPlugins.victoriametrics-metrics-datasource: add maintainer
Date: Wed, 09 Dec 2026 03:39:42 +0000
Message-ID: <599683.patch.1a0872e5520d@nixpkgs.nixlore.dev>
In-Reply-To: <599683@nixpkgs.nixlore.dev>
References: <599683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599683/commits/1a0872e5520da8b8a83edb5e605c413191e52657
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/victoriametrics-metrics-datasource/default.nix   | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/default.nix
index b8e95f09f629..88cf4bf7f891 100644
--- a/pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/victoriametrics-metrics-datasource/default.nix
@@ -6,6 +6,9 @@ grafanaPlugin {
   meta = {
     description = "VictoriaMetrics metrics datasource for Grafana";
     license = lib.licenses.agpl3Only;
-    maintainers = [ lib.maintainers.shawn8901 ];
+    maintainers = [
+      lib.maintainers.shawn8901
+      lib.maintainers.zowoq
+    ];
   };
 }
