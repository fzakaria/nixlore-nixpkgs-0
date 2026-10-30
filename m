From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/prometheus-fritz-exporter: fix port option name
Date: Fri, 30 Oct 2026 17:58:44 +0000
Message-ID: <581062.patch.6d9cada90ea7@nixpkgs.nixlore.dev>
In-Reply-To: <581062@nixpkgs.nixlore.dev>
References: <581062@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581062/commits/6d9cada90ea77677efb9f55a04d2f48e651e837e
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/monitoring/prometheus/exporters/fritz.nix  | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/fritz.nix b/nixos/modules/services/monitoring/prometheus/exporters/fritz.nix
index 386a89a0ba2e..b87fdd0487b5 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/fritz.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/fritz.nix
@@ -22,7 +22,7 @@ in
 
         options = {
           # Pull existing port option into config file.
-          port = mkOption {
+          exporter_port = mkOption {
             type = types.port;
             default = cfg.port;
             internal = true;
