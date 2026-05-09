From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.grafana-clickhouse-datasource: 4.16.0 -> 4.22.1
Date: Sat, 09 May 2026 00:11:49 +0000
Message-ID: <518224.patch.6aea7f43ba58@nixpkgs.nixlore.dev>
In-Reply-To: <518224@nixpkgs.nixlore.dev>
References: <518224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518224/commits/6aea7f43ba58525c5d24b76b82f8ac9fdda8b2b8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/grafana-clickhouse-datasource/default.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix
index 2880c6bbd9bd..d0d36387ceee 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-clickhouse-datasource/default.nix
@@ -2,11 +2,11 @@
 
 grafanaPlugin rec {
   pname = "grafana-clickhouse-datasource";
-  version = "4.16.0";
+  version = "4.22.1";
   zipHash = {
-    x86_64-linux = "sha256-fmYrMoLMFSA/bG7db7IhEKcgYAd3ukRTZOtT6h0bCbw=";
-    aarch64-linux = "sha256-TTo85HkQrq6bbifAfG30BPVP72nqOYP9yaJ7INpBN1U=";
-    aarch64-darwin = "sha256-NC5yVkrnD1J1LiDbSnKwNZsUOCShgfSZy8FuDnXpZWs=";
+    x86_64-linux = "sha256-/ItKT/cefbYUo1YOW1Z4u6tSNXiryigKGV4L0w2aUtU=";
+    aarch64-linux = "sha256-yRQGV99ch9FzbO5SLdTyEzlROPqIyEVZZgN287YJqKU=";
+    aarch64-darwin = "sha256-le/g8ywtx47SnGPMN8f744zXolue/Wa+a4JJfDwMw38=";
   };
   meta = {
     description = "Connects Grafana to ClickHouse";
