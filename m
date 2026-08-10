From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.marcusolsson-csv-datasource: 1.0.0 -> 1.0.1
Date: Mon, 10 Aug 2026 21:18:05 +0000
Message-ID: <551276.patch.e90a85827907@nixpkgs.nixlore.dev>
In-Reply-To: <551276@nixpkgs.nixlore.dev>
References: <551276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551276/commits/e90a85827907c03e6ad4541466d090727dfef75d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/marcusolsson-csv-datasource/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix
index c4e8b6db3603..c1a45e7ff284 100644
--- a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix
@@ -2,11 +2,11 @@
 
 grafanaPlugin {
   pname = "marcusolsson-csv-datasource";
-  version = "1.0.0";
+  version = "1.0.1";
   zipHash = {
-    x86_64-linux = "sha256-lG8kpRSPXYWPag4fBAPi9QU73hAawJ0kpFsmKVdZpyc=";
-    aarch64-linux = "sha256-k8ba5JY1ezQSzey1BORFuQ1K2oVMy8mfnZn6m6BhaOo=";
-    aarch64-darwin = "sha256-9XNbx4KdBVOYKmHA+whnTsG7ykVNb3jMHlsRswDAoGE=";
+    x86_64-linux = "sha256-J9sk/ypwNo7rHRumJr/PV55PN+kYGC7g02yfBTO9csU=";
+    aarch64-linux = "sha256-FitFHq3P7MDaw0aAosGodfVddkmVGw3Yc8Veno5eY1s=";
+    aarch64-darwin = "sha256-YRFN3lca8r1ZllIIc+6GsNt5Og5R4UVFGvoujHPK3P8=";
   };
   meta = {
     description = "Load CSV data into Grafana, expanding your capabilities to visualize and analyze data stored in CSV (Comma-Separated Values) format";
