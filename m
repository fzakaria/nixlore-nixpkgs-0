From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.grafana-exploretraces-app: 2.1.0 -> 2.2.0
Date: Thu, 27 Aug 2026 07:13:46 +0000
Message-ID: <556937.patch.35450c558de9@nixpkgs.nixlore.dev>
In-Reply-To: <556937@nixpkgs.nixlore.dev>
References: <556937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556937/commits/35450c558de9a93a7acb7eea1d2e4000c3adbc6a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana/plugins/grafana-exploretraces-app/default.nix     | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/default.nix
index fae8aecd7ace..0e8a8812f9db 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-exploretraces-app/default.nix
@@ -2,8 +2,8 @@
 
 grafanaPlugin {
   pname = "grafana-exploretraces-app";
-  version = "2.1.0";
-  zipHash = "sha256-RKcA+boUtcyLlimXOPPkskR38KgN1LcT6tXG5iF61jI=";
+  version = "2.2.0";
+  zipHash = "sha256-GriWXDLxoDzcGJDSPcMODxXLmiMPkrahmFlCWbJeyM8=";
   meta = {
     description = "Opinionated traces app";
     license = lib.licenses.agpl3Only;
