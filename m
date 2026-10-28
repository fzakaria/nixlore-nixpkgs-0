From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.grafana-pyroscope-app: 3.0.0 -> 3.1.0
Date: Wed, 28 Oct 2026 15:50:27 +0000
Message-ID: <580103.patch.b81b3ab5ac03@nixpkgs.nixlore.dev>
In-Reply-To: <580103@nixpkgs.nixlore.dev>
References: <580103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580103/commits/b81b3ab5ac033762630ddb1630027b59d158da03
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../grafana/plugins/grafana-pyroscope-app/default.nix         | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/grafana-pyroscope-app/default.nix b/pkgs/servers/monitoring/grafana/plugins/grafana-pyroscope-app/default.nix
index 2ab0db59b966..a6195169d14a 100644
--- a/pkgs/servers/monitoring/grafana/plugins/grafana-pyroscope-app/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/grafana-pyroscope-app/default.nix
@@ -2,8 +2,8 @@
 
 grafanaPlugin {
   pname = "grafana-pyroscope-app";
-  version = "3.0.0";
-  zipHash = "sha256-4nIxN4XUAUxMa83V9LlFgg4jhGkRQoI9aSKyls3m9/w=";
+  version = "3.1.0";
+  zipHash = "sha256-/ZOPQtDHr9kiHXuMCPVnsEyzC77Uf2ktxbKiHODuu1A=";
   meta = {
     description = "Integrate seamlessly with Pyroscope, the open-source continuous profiling platform, providing a smooth, query-less experience for browsing and analyzing profiling data";
     license = lib.licenses.agpl3Only;
