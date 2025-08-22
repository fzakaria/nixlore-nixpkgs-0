From: "Shaily Gupta" <shaily@mercury.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] grafanaPlugins.grafana-sentry-datasource: adding maintainer
Date: Fri, 22 Aug 2025 20:24:24 +0000
Message-ID: <435972.patch.d70cd3cde64a@nixpkgs.nixlore.dev>
In-Reply-To: <435972@nixpkgs.nixlore.dev>
References: <435972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435972/commits/d70cd3cde64a21e86b85603b3eff784e9d9ec351
X-GitHub-Login: shailygupta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana/plugins/grafana-sentry-datasource/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-sentry-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-sentry-datasource/default.nix
index 3b0d7a534c20..309413cb645f 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-sentry-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-sentry-datasource/default.nix
@@ -9,10 +9,10 @@ grafanaPlugin {
     x86_64-darwin = "sha256-yHgF+XmJXnJjfPwabs1dsrnWvssTmYpeZUXUl+gQxfM=";
     aarch64-darwin = "sha256-ysLXSKG7q/u70NynYqKKRlYIl5rkYy0AMoza3sQSPNM=";
   };
-  meta = with lib; {
+  meta = {
     description = "Integrate Sentry data into Grafana";
-    license = licenses.asl20;
-    maintainers = [ ];
-    platforms = platforms.unix;
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ arianvp ];
+    platforms = lib.platforms.unix;
   };
 }
