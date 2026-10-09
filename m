From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.grafana-mqtt-datasource: 1.3.7 -> 1.3.8
Date: Fri, 09 Oct 2026 15:44:04 +0000
Message-ID: <572166.patch.03e9b4bb19a3@nixpkgs.nixlore.dev>
In-Reply-To: <572166@nixpkgs.nixlore.dev>
References: <572166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572166/commits/03e9b4bb19a3d2bfbe348b0fc3e818078e9331a8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana/plugins/grafana-mqtt-datasource/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-mqtt-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-mqtt-datasource/default.nix
index 38e36c52b93e..3fe323b73926 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-mqtt-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-mqtt-datasource/default.nix
@@ -2,11 +2,11 @@
 
 grafanaPlugin {
   pname = "grafana-mqtt-datasource";
-  version = "1.3.7";
+  version = "1.3.8";
   zipHash = {
-    x86_64-linux = "sha256-2Ls/OLoPhrp2neEVZeMyUhvsammrgn2xEhyPMEJ9Ueo=";
-    aarch64-linux = "sha256-WfWB0gbvylebikD0+haqxW7Q8LxICeZnMMFxRf4bVf0=";
-    aarch64-darwin = "sha256-RbtTwYqgKi4rDahRMlCiXIVJIld7jIlK9pQwFAh/Kp4=";
+    x86_64-linux = "sha256-4HJyHytpeoU6ru+ohlN5fhvpzNFNuJl9+LzD+bTlm7Q=";
+    aarch64-linux = "sha256-62hq0iMGweN4+NydY7N4vntwaq2XHyUNroo9AtDjXK4=";
+    aarch64-darwin = "sha256-9XHexZLirctyF4S07GuG4fhMlvn4y8sh8WPOsQ2SB14=";
   };
   meta = {
     description = "Visualize streaming MQTT data from within Grafana";
