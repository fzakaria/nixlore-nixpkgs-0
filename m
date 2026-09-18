From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.grafana-mqtt-datasource: 1.3.6 -> 1.3.7
Date: Fri, 18 Sep 2026 13:08:29 +0000
Message-ID: <564588.patch.c5a6c91b2384@nixpkgs.nixlore.dev>
In-Reply-To: <564588@nixpkgs.nixlore.dev>
References: <564588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564588/commits/c5a6c91b2384ae797e5738d04b6f3464e1421730
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana/plugins/grafana-mqtt-datasource/default.nix   | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-mqtt-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-mqtt-datasource/default.nix
index 219de1d4e437..38e36c52b93e 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-mqtt-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-mqtt-datasource/default.nix
@@ -2,11 +2,11 @@
 
 grafanaPlugin {
   pname = "grafana-mqtt-datasource";
-  version = "1.3.6";
+  version = "1.3.7";
   zipHash = {
-    x86_64-linux = "sha256-q6o+NfRqncZYCmtPSvnMxMwKPOmdkj3zWem108kLyF4=";
-    aarch64-linux = "sha256-ej1/EGDLdlyhyVIoEMrJSsn4h0c+DrRfYUM9Y7MrpWc=";
-    aarch64-darwin = "sha256-6UWLNK9dTOh+x8mQxwlDFwS6L5R74Lpspdl7U1uiuYA=";
+    x86_64-linux = "sha256-2Ls/OLoPhrp2neEVZeMyUhvsammrgn2xEhyPMEJ9Ueo=";
+    aarch64-linux = "sha256-WfWB0gbvylebikD0+haqxW7Q8LxICeZnMMFxRf4bVf0=";
+    aarch64-darwin = "sha256-RbtTwYqgKi4rDahRMlCiXIVJIld7jIlK9pQwFAh/Kp4=";
   };
   meta = {
     description = "Visualize streaming MQTT data from within Grafana";
