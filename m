From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.grafana-oncall-app: 1.16.9 -> 1.16.10
Date: Sun, 01 Feb 2026 15:26:47 +0000
Message-ID: <485955.patch.e3bcdd5816b1@nixpkgs.nixlore.dev>
In-Reply-To: <485955@nixpkgs.nixlore.dev>
References: <485955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485955/commits/e3bcdd5816b1f194314d7405c40f35dc6d90860f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../monitoring/grafana/plugins/grafana-oncall-app/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
index 509bbd488de1..0db356465d6d 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-oncall-app/default.nix
@@ -2,8 +2,8 @@
 
 grafanaPlugin {
   pname = "grafana-oncall-app";
-  version = "1.16.9";
-  zipHash = "sha256-qAcDKmOGuU7ZyO5wI13xODJ7KazeCnA9v3AC+i9Eq7w=";
+  version = "1.16.10";
+  zipHash = "sha256-v+LrOESr+eh70eQYWyVF23m/RW1ikSFsJzQhQFh0pZE=";
   meta = {
     description = "Developer-friendly incident response for Grafana";
     license = lib.licenses.agpl3Only;
