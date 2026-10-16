From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 13.2.3 -> 13.2.4
Date: Fri, 16 Oct 2026 05:18:01 +0000
Message-ID: <574707.patch.2fe9d698ee3d@nixpkgs.nixlore.dev>
In-Reply-To: <574707@nixpkgs.nixlore.dev>
References: <574707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574707/commits/2fe9d698ee3d09255a3d3f4d7f3aa53d2d60cc8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grafana/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gr/grafana/package.nix b/pkgs/by-name/gr/grafana/package.nix
index c86e3013a2ef..54b22e67ea06 100644
--- a/pkgs/by-name/gr/grafana/package.nix
+++ b/pkgs/by-name/gr/grafana/package.nix
@@ -21,7 +21,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "grafana";
-  version = "13.2.3";
+  version = "13.2.4";
 
   subPackages = [
     "pkg/cmd/grafana"
@@ -33,7 +33,7 @@ buildGoModule (finalAttrs: {
     owner = "grafana";
     repo = "grafana";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-ySpywbu/JzuzvI9iVDXuzBu/nIAICr2e8raOeeie1YE=";
+    hash = "sha256-ahR25KashtGSZsaxUodNGQSR/+M8zcKFZX0J31QqYks=";
   };
 
   # borrowed from: https://github.com/NixOS/nixpkgs/blob/d70d9425f49f9aba3c49e2c389fe6d42bac8c5b0/pkgs/development/tools/analysis/snyk/default.nix#L20-L22
@@ -49,12 +49,12 @@ buildGoModule (finalAttrs: {
   # Since this is not a dependency attribute the buildPackages has to be specified.
   offlineCache = buildPackages.yarn-berry_4-fetcher.fetchYarnBerryDeps {
     inherit (finalAttrs) src missingHashes;
-    hash = "sha256-rDH/PUHcbPEivSE5BecDaRgW56EPpLPbV1dd7UbgPaA=";
+    hash = "sha256-d5ONMRmO6RDfjqAT/k3k0nNMoJZD6lA9Q5CCJItTFlM=";
   };
 
   disallowedRequisites = [ finalAttrs.offlineCache ];
 
-  vendorHash = "sha256-40tV7fiHUv/uBYOLd5/unDNm354qT4SQYnLQnRStih4=";
+  vendorHash = "sha256-7iJpQsoSA5zNOU5o0c21S48GSo2skEhWjp2YNqVEh04=";
 
   # Grafana seems to just set it to the latest version available
   # nowadays.
