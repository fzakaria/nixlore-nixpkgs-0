From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.grafana-clickhouse-datasource: 4.22.1 -> 4.23.2
Date: Mon, 26 Oct 2026 16:57:25 +0000
Message-ID: <579301.patch.3e3f15322909@nixpkgs.nixlore.dev>
In-Reply-To: <579301@nixpkgs.nixlore.dev>
References: <579301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579301/commits/3e3f15322909247a2a646f4ae2082d2ca54781be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/grafana-clickhouse-datasource/default.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix
index d0d36387ceee..fee6729923a4 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix
@@ -2,11 +2,11 @@
 
 grafanaPlugin rec {
   pname = "grafana-clickhouse-datasource";
-  version = "4.22.1";
+  version = "4.23.2";
   zipHash = {
-    x86_64-linux = "sha256-/ItKT/cefbYUo1YOW1Z4u6tSNXiryigKGV4L0w2aUtU=";
-    aarch64-linux = "sha256-yRQGV99ch9FzbO5SLdTyEzlROPqIyEVZZgN287YJqKU=";
-    aarch64-darwin = "sha256-le/g8ywtx47SnGPMN8f744zXolue/Wa+a4JJfDwMw38=";
+    x86_64-linux = "sha256-anRvTUmp6wG/qXmGQHsu6ms8o8OOyyYqP/om/rwu5FA=";
+    aarch64-linux = "sha256-le0j/G8CMuJ1zw2wvKSUJ33ngzGSKoLkl1Gui7y88uc=";
+    aarch64-darwin = "sha256-XgnzgjNJyZLHXIFKYVOi8joC6SVErLRe5BUKlramy2Q=";
   };
   meta = {
     description = "Connects Grafana to ClickHouse";
