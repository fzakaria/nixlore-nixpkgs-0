From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.marcusolsson-csv-datasource: 1.0.1 -> 1.0.3
Date: Sat, 10 Oct 2026 05:15:17 +0000
Message-ID: <572355.patch.85a3a8684a6a@nixpkgs.nixlore.dev>
In-Reply-To: <572355@nixpkgs.nixlore.dev>
References: <572355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572355/commits/85a3a8684a6ac7a20b4f8aaf7af450db3878b7d6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/marcusolsson-csv-datasource/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix
index c1a45e7ff284..9d8ca3cbbbfd 100644
--- a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix
@@ -2,11 +2,11 @@
 
 grafanaPlugin {
   pname = "marcusolsson-csv-datasource";
-  version = "1.0.1";
+  version = "1.0.3";
   zipHash = {
-    x86_64-linux = "sha256-J9sk/ypwNo7rHRumJr/PV55PN+kYGC7g02yfBTO9csU=";
-    aarch64-linux = "sha256-FitFHq3P7MDaw0aAosGodfVddkmVGw3Yc8Veno5eY1s=";
-    aarch64-darwin = "sha256-YRFN3lca8r1ZllIIc+6GsNt5Og5R4UVFGvoujHPK3P8=";
+    x86_64-linux = "sha256-bomnTVQQWZgafpDhdUB/gQsxP2PB3k2GhNfA9oyd8gg=";
+    aarch64-linux = "sha256-quKr40/obq2IVyTUwrB9RvlPDOKEq0IulPMsvslXCUQ=";
+    aarch64-darwin = "sha256-b/pl8sGB1VbQ+cdh4qzLFiR80eBYbQb4XeiHfxqZ/0k=";
   };
   meta = {
     description = "Load CSV data into Grafana, expanding your capabilities to visualize and analyze data stored in CSV (Comma-Separated Values) format";
