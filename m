From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-bitcoin-exporter: 0.8.0 -> 0.9.0
Date: Tue, 07 Oct 2025 00:30:10 +0000
Message-ID: <449296.patch.0d35ffb70e19@nixpkgs.nixlore.dev>
In-Reply-To: <449296@nixpkgs.nixlore.dev>
References: <449296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449296/commits/0d35ffb70e19892b27151abe06b3ac415f1478d3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix b/pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix
index c535ac607933..8b1db27f6f82 100644
--- a/pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/bitcoin-exporter.nix
@@ -6,7 +6,7 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "bitcoin-prometheus-exporter";
-  version = "0.8.0";
+  version = "0.9.0";
 
   format = "other";
 
@@ -14,7 +14,7 @@ python3Packages.buildPythonApplication rec {
     owner = "jvstein";
     repo = pname;
     tag = "v${version}";
-    sha256 = "sha256-UTH7m50GGVVUm2ogO0LcVGC1y4FGccOfSPiebXwXoNE=";
+    sha256 = "sha256-08QG/5Kj++rjWz7OciqKSJUk00lSJCbfB5XwwP+h4so=";
   };
 
   # Copying bitcoind-monitor.py is enough.
