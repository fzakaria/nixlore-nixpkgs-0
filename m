From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.grafana-oncall-app: 1.16.6 -> 1.16.7
Date: Sat, 22 Nov 2025 15:02:35 +0000
Message-ID: <464018.patch.416d63310e45@nixpkgs.nixlore.dev>
In-Reply-To: <464018@nixpkgs.nixlore.dev>
References: <464018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464018/commits/416d63310e45a4fff049e72a8205fba46b55a1af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/grafana/plugins/grafana-oncall-app/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
index 4d3b9051d078..aed9b5c6d4c5 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
@@ -2,8 +2,8 @@
 
 grafanaPlugin {
   pname = "grafana-oncall-app";
-  version = "1.16.6";
-  zipHash = "sha256-n5V3CkTLXKKmyz12/UbYWIksSC9+EBj3/V4y+H5jyUE=";
+  version = "1.16.7";
+  zipHash = "sha256-bfMp4IzLo4W/5+ZmHabgTqpN4MpF+rJ+uVUvANmzcLo=";
   meta = with lib; {
     description = "Developer-friendly incident response for Grafana";
     license = licenses.agpl3Only;
