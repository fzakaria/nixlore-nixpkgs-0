From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.redis-app: 2.2.1 -> 2.3.2
Date: Sun, 26 Apr 2026 16:49:54 +0000
Message-ID: <513738.patch.d946d320435f@nixpkgs.nixlore.dev>
In-Reply-To: <513738@nixpkgs.nixlore.dev>
References: <513738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513738/commits/d946d320435fd4fb79ca85512506bce385dbc739
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/grafana/plugins/redis-app/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/redis-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/redis-app/default.nix
index 1aed71260068..a1ee1ef8017c 100644
--- a/pkgs/servers/monitoring/grafana/plugins/redis-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/redis-app/default.nix
@@ -2,8 +2,8 @@
 
 grafanaPlugin {
   pname = "redis-app";
-  version = "2.2.1";
-  zipHash = "sha256-1ZzJaGhlM6CaTecj69aqJ9fqN7wYSsiDCMTRVkZJUb0=";
+  version = "2.3.2";
+  zipHash = "sha256-HncZBj0FCku7DRTCDigY2aH2oBScDg7d9XL7ixm7DOM=";
   meta = {
     description = "Redis Application plugin for Grafana";
     license = lib.licenses.asl20;
