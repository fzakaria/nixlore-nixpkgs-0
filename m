From: "Adriel Velazquez" <AdrielVelazquez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] antigravity-cli: 1.0.4 -> 1.0.5
Date: Mon, 01 Jun 2026 15:59:25 +0000
Message-ID: <526763.patch.bcf033d516ee@nixpkgs.nixlore.dev>
In-Reply-To: <526763@nixpkgs.nixlore.dev>
References: <526763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526763/commits/bcf033d516ee39181d50cc2e686cf311aaef28d9
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-cli/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
index ad93195149ed..60e28f946c94 100644
--- a/pkgs/by-name/an/antigravity-cli/package.nix
+++ b/pkgs/by-name/an/antigravity-cli/package.nix
@@ -8,24 +8,24 @@
 
 let
   # Version and platform-specific data retrieved from Google's manifests
-  version = "1.0.4";
+  version = "1.0.5";
 
   sourceData = {
     "x86_64-linux" = {
-      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.4-4602923213258752/linux-x64/cli_linux_x64.tar.gz";
-      hash = "sha256-h2YTr+ICGH9xPAd7UMo/9htk30FwwWQtdN54LekueYM=";
+      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.5-6195529869295616/linux-x64/cli_linux_x64.tar.gz";
+      hash = "sha256-CpLppUjPRS+JsP62rWSE3r8xnpTDeV2uZTGAGK4x7EM=";
     };
     "aarch64-linux" = {
-      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.4-4602923213258752/linux-arm/cli_linux_arm64.tar.gz";
-      hash = "sha256-zSvACSUstmLwBHEgUAw5RqOH8j/72QHMaMGL3k9Rxus=";
+      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.5-6195529869295616/linux-arm/cli_linux_arm64.tar.gz";
+      hash = "sha256-x7A/UoBQZJlrY0aOeIPFYuxSR5GSmvM04f/YmUlGjyA=";
     };
     "aarch64-darwin" = {
-      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.4-4602923213258752/darwin-arm/cli_mac_arm64.tar.gz";
-      hash = "sha256-2pb4u7E3dnVUC8K58iYXYWlsIJpOLLOm9CYxp1T3Jec=";
+      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.5-6195529869295616/darwin-arm/cli_mac_arm64.tar.gz";
+      hash = "sha256-cE1Wh+0bWVdcJ6NzSct9nLWkXZIto4J42jeBTS0DbJw=";
     };
     "x86_64-darwin" = {
-      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.4-4602923213258752/darwin-x64/cli_mac_x64.tar.gz";
-      hash = "sha256-Jxfbb/nd/Z2OPGvyaqrBiU2IQYJ9IeIh+mKzZQWzYt0=";
+      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.5-6195529869295616/darwin-x64/cli_mac_x64.tar.gz";
+      hash = "sha256-IdR0G0+ktnhNAPZB8ZaNV1lK2OGooXNg7WnFuWbILV4=";
     };
   };
 
