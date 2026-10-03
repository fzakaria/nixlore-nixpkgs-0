From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] grafanaPlugin.yesoreyeram-infinity-datasource: 3.10.1 -> 4.1.0
Date: Sat, 03 Oct 2026 15:45:21 +0000
Message-ID: <569875.patch.e4f7f1b41a3c@nixpkgs.nixlore.dev>
In-Reply-To: <569875@nixpkgs.nixlore.dev>
References: <569875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569875/commits/e4f7f1b41a3c1ce9870bc5e73cd2ed323aeab234
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/yesoreyeram-infinity-datasource/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix
index ef5a27e66d7e..5e415889bcc8 100644
--- a/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/yesoreyeram-infinity-datasource/default.nix
@@ -2,8 +2,8 @@
 
 grafanaPlugin {
   pname = "yesoreyeram-infinity-datasource";
-  version = "3.10.1";
-  zipHash = "sha256-9qM1iJXwm/tChI02C+rK7FkN2k8bQVEZJtdn9sHjVxg=";
+  version = "4.1.0";
+  zipHash = "sha256-9f7hCpR15fi1Az1VT1sK/HNqk8kB77O88etZnnh8pq0=";
   meta = {
     description = "Visualize data from JSON, CSV, XML, GraphQL and HTML endpoints in Grafana";
     license = lib.licenses.asl20;
