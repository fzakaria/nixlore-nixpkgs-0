From: "Nico Felbinger" <nico@felbinger.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-frr-exporter: fix group
Date: Sun, 15 Feb 2026 22:41:01 +0000
Message-ID: <490851.patch.936facddd304@nixpkgs.nixlore.dev>
In-Reply-To: <490851@nixpkgs.nixlore.dev>
References: <490851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490851/commits/936facddd30477503b7ed6c1c978df17316a82ea
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/monitoring/prometheus/exporters/frr.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/frr.nix b/nixos/modules/services/monitoring/prometheus/exporters/frr.nix
index 617ea8b42818..bbed4e18afc0 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/frr.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/frr.nix
@@ -27,10 +27,10 @@ in
     };
     group = mkOption {
       type = types.str;
-      default = "frrtty";
+      default = "frrvty";
       description = ''
         Group under which the frr exporter shall be run.
-        The exporter talks to frr using a unix socket, which is owned by frrtty group.
+        The exporter talks to frr using a unix socket, which is owned by frrvty group.
       '';
     };
     enabledCollectors = mkOption {
