From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.grafana-opensearch-datasource: 2.34.4 -> 2.34.6
Date: Fri, 23 Oct 2026 03:02:12 +0000
Message-ID: <577637.patch.d04394769c0c@nixpkgs.nixlore.dev>
In-Reply-To: <577637@nixpkgs.nixlore.dev>
References: <577637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577637/commits/d04394769c0c160f3283018edbeeb532e5edc617
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/grafana-opensearch-datasource/default.nix     | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-opensearch-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-opensearch-datasource/default.nix
index e36203e14b50..ed337aa365eb 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-opensearch-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-opensearch-datasource/default.nix
@@ -2,11 +2,11 @@
 
 grafanaPlugin {
   pname = "grafana-opensearch-datasource";
-  version = "2.34.4";
+  version = "2.34.6";
   zipHash = {
-    x86_64-linux = "sha256-61DfhIEV2VEkZ0cm50+odtw2wVXO3sIvInsZcUzrGGc=";
-    aarch64-linux = "sha256-JfYOi13C/ynB+r6aq/dlRmeoWCgYHf2wJUXB9Xa7SVo=";
-    aarch64-darwin = "sha256-Y4c3yh1767eASmwr4K428Qv2YsZ/9NIgvF1GFqnQcC4=";
+    x86_64-linux = "sha256-7F8C0wADZqLwkwgcaRI9WkcC0KKE8L1Dmotw2nMa5qo=";
+    aarch64-linux = "sha256-VeaulhIcp1f0BrOixhxVeI0awRYSTIhsHfgq7wgnK0M=";
+    aarch64-darwin = "sha256-Xif362JJ6i6VAaK7KP3qzIYvFUPFTNj02NKI3CzrnWY=";
   };
   meta = {
     description = "Empowers you to seamlessly integrate JSON data into Grafana";
