From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafanaPlugins.marcusolsson-csv-datasource: 1.0.3 -> 1.0.4
Date: Wed, 21 Oct 2026 07:28:37 +0000
Message-ID: <576718.patch.ba246f9a54e4@nixpkgs.nixlore.dev>
In-Reply-To: <576718@nixpkgs.nixlore.dev>
References: <576718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576718/commits/ba246f9a54e4bb14cc282d32932a226f707c3d2d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../plugins/marcusolsson-csv-datasource/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix
index 9d8ca3cbbbfd..8a1fefd14ef8 100644
--- a/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix
+++ b/pkgs/servers/monitoring/grafana/plugins/marcusolsson-csv-datasource/default.nix
@@ -2,11 +2,11 @@
 
 grafanaPlugin {
   pname = "marcusolsson-csv-datasource";
-  version = "1.0.3";
+  version = "1.0.4";
   zipHash = {
-    x86_64-linux = "sha256-bomnTVQQWZgafpDhdUB/gQsxP2PB3k2GhNfA9oyd8gg=";
-    aarch64-linux = "sha256-quKr40/obq2IVyTUwrB9RvlPDOKEq0IulPMsvslXCUQ=";
-    aarch64-darwin = "sha256-b/pl8sGB1VbQ+cdh4qzLFiR80eBYbQb4XeiHfxqZ/0k=";
+    x86_64-linux = "sha256-+KWTg9vwiQQnUiww/+NhB2/4kphRFsiQTc2422ixG74=";
+    aarch64-linux = "sha256-Xb7/BALWemvaY+wk8qAfE1RuXwFsKBl8Kj/0bOSPaWI=";
+    aarch64-darwin = "sha256-TNSeqT4Vu7CUZyKiK/Kc0THQNHozLQihn29alDBfcx8=";
   };
   meta = {
     description = "Load CSV data into Grafana, expanding your capabilities to visualize and analyze data stored in CSV (Comma-Separated Values) format";
