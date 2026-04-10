From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.marcusolsson-csv-datasource: 0.6.19 -> 0.8.2
Date: Fri, 10 Apr 2026 16:13:52 +0000
Message-ID: <508667.patch.5ec434cbb16a@nixpkgs.nixlore.dev>
In-Reply-To: <508667@nixpkgs.nixlore.dev>
References: <508667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508667/commits/5ec434cbb16a269991aa0f6d09714026cdf14961
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/marcusolsson-csv-datasource/default.nix    | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix
index 4a992df410fe..2d2c218505e4 100644
--- a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix
@@ -2,12 +2,12 @@
 
 grafanaPlugin {
   pname = "marcusolsson-csv-datasource";
-  version = "0.6.19";
+  version = "0.8.2";
   zipHash = {
-    x86_64-linux = "sha256-HCwh8v9UeO7eeESZ78Hj6uvLext/x7bPfACe1u2BqTM=";
-    aarch64-linux = "sha256-2Qtwe34fe8KlIye3RuuNLjlWWgXGJvAmwWUnZD8LdWE=";
-    x86_64-darwin = "sha256-6sGA06INQbiRCd23ykdtUWAR+oA3YFh57KBT7zWUP44=";
-    aarch64-darwin = "sha256-gzQRcPeRqLvl27SB18hTTtcHx/namT2V0NOgX5J1mbs=";
+    x86_64-linux = "sha256-iey8/aBEdvlX7l/ZT75dhDM135G0o+HozmFaapVMxvo=";
+    aarch64-linux = "sha256-+ceO0fNpBoWVtNNEwy8vppzK+PTWRE3Yk8yyg8eW9xo=";
+    x86_64-darwin = "sha256-kvYv/2zgqooordP4Zr0CTmYYfj8upq2L/9XWoBHcYSA=";
+    aarch64-darwin = "sha256-0XvHSdvFe0XgyYPuqm75OECGVNNHRaLLdYrNS18ZCu4=";
   };
   meta = {
     description = "Load CSV data into Grafana, expanding your capabilities to visualize and analyze data stored in CSV (Comma-Separated Values) format";
