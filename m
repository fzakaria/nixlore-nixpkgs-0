From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.marcusolsson-calendar-panel: 4.0.1 -> 4.1.0
Date: Wed, 27 Aug 2025 22:31:20 +0000
Message-ID: <437696.patch.5b01a6a14625@nixpkgs.nixlore.dev>
In-Reply-To: <437696@nixpkgs.nixlore.dev>
References: <437696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437696/commits/5b01a6a1462587f2da318bc074f33c4e7d3b8d80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana/plugins/marcusolsson-calendar-panel/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-calendar-panel/default.nix b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-calendar-panel/default.nix
index eabbe477bac7..e18ded79c605 100644
--- a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-calendar-panel/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-calendar-panel/default.nix
@@ -2,8 +2,8 @@
 
 grafanaPlugin {
   pname = "marcusolsson-calendar-panel";
-  version = "4.0.1";
-  zipHash = "sha256-xyqu9e6PImQmwN/p05TrSYx5uOmghbTVfoy4JT7hyqA=";
+  version = "4.1.0";
+  zipHash = "sha256-SQIzKCfBo0UDqwrl7ZkbHq2F+ddwviLYVQbgi+zsT20=";
   meta = with lib; {
     description = "Calendar Panel is a Grafana plugin that displays events from various data sources";
     license = licenses.asl20;
