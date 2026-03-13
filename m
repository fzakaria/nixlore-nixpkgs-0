From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 12.3.4 -> 12.3.5
Date: Fri, 13 Mar 2026 09:54:30 +0000
Message-ID: <499512.patch.7d1b745a6758@nixpkgs.nixlore.dev>
In-Reply-To: <499512@nixpkgs.nixlore.dev>
References: <499512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499512/commits/7d1b745a675821d954fa6681a56f3daed48f9b71
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/grafana/grafana/releases/tag/v12.3.5
---
 pkgs/servers/monitoring/grafana/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 8e89b8e5b849..57514fdc59e0 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -21,7 +21,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafana";
-  version = "12.3.4";
+  version = "12.3.5";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     owner = "grafana";
     repo = "grafana";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ZmHjdGlSaL55UFSIjXdoExBSKB15JDgoRILivcXMD3E=";
+    hash = "sha256-6g4u+KnixZoHrRNqr2vHFhmHdVV77fLNZzYBvAaabwM=";
   };
 
   # borrowed from: https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22
@@ -49,7 +49,7 @@ buildGoModule (finalAttrs: {
   # Since this is not a dependency attribute the buildPackages has to be specified.
   offlineCache = buildPackages.yarn-berry_4-fetcher.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-sujFtByXYybAf5k9nn+F9voLoETQYpwF63e8en8mm7c=";
+    hash = "sha256-EtGPaG58D7Xq/V6oSIZPfcUFbQ+p+xfZKgfgt5Elqb4=";
   };
 
   disallowedRequisites = [ finalAttrs.offlineCache ];
