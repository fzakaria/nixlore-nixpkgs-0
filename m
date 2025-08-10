From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.grafadruid-druid-datasource: 1.4.1 -> 1.7.0
Date: Sun, 10 Aug 2025 05:28:56 +0000
Message-ID: <432440.patch.ec9f54559fc9@nixpkgs.nixlore.dev>
In-Reply-To: <432440@nixpkgs.nixlore.dev>
References: <432440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432440/commits/ec9f54559fc9d2022bd7c0543201460c21e9ecb5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana/plugins/grafadruid-druid-datasource/default.nix   | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix
index 8abcd59560a4..dbd870d414e1 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafadruid-druid-datasource/default.nix
@@ -2,8 +2,8 @@
 
 grafanaPlugin {
   pname = "grafadruid-druid-datasource";
-  version = "1.4.1";
-  zipHash = "sha256-7atxqRqKqop6ABQ+ead6wR/YRpJaV8j/Ri4VB9FXMu8=";
+  version = "1.7.0";
+  zipHash = "sha256-aVAIk5x+zKdq5SYjsl5LekZ96LW7g/ykaq/lPUNUi7k=";
   meta = with lib; {
     description = "Connects Grafana to Druid";
     license = licenses.asl20;
