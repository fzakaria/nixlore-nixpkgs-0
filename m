From: "Adriel Velazquez" <AdrielVelazquez@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] antigravity-cli: 1.0.3 -> 1.0.4
Date: Mon, 01 Jun 2026 15:59:24 +0000
Message-ID: <526763.patch.705f225eea34@nixpkgs.nixlore.dev>
In-Reply-To: <526763@nixpkgs.nixlore.dev>
References: <526763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526763/commits/705f225eea34b38b72ca52fc82ee432e7ad7b49c
X-GitHub-Login: AdrielVelazquez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-cli/package.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/an/antigravity-cli/package.nix b/pkgs/by-name/an/antigravity-cli/package.nix
index d84ecef3db11..ad93195149ed 100644
--- a/pkgs/by-name/an/antigravity-cli/package.nix
+++ b/pkgs/by-name/an/antigravity-cli/package.nix
@@ -8,24 +8,24 @@
 
 let
   # Version and platform-specific data retrieved from Google's manifests
-  version = "1.0.3";
+  version = "1.0.4";
 
   sourceData = {
     "x86_64-linux" = {
-      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.3-6459114696605696/linux-x64/cli_linux_x64.tar.gz";
-      hash = "sha256-UM/b3TuXROHHx0dKMU0KtENNREmY+VAYKmxRWewu/ic=";
+      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.4-4602923213258752/linux-x64/cli_linux_x64.tar.gz";
+      hash = "sha256-h2YTr+ICGH9xPAd7UMo/9htk30FwwWQtdN54LekueYM=";
     };
     "aarch64-linux" = {
-      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.3-6459114696605696/linux-arm/cli_linux_arm64.tar.gz";
-      hash = "sha256-Cp44KTj1wP85y6Z6oCOd1ylL2nTg1mDx7aJuv/Q7nBE=";
+      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.4-4602923213258752/linux-arm/cli_linux_arm64.tar.gz";
+      hash = "sha256-zSvACSUstmLwBHEgUAw5RqOH8j/72QHMaMGL3k9Rxus=";
     };
     "aarch64-darwin" = {
-      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.3-6459114696605696/darwin-arm/cli_mac_arm64.tar.gz";
-      hash = "sha256-lbf6dCJ7QhDNomfpi10Dhk9VShxAxTC0zsFIFpGlbtA=";
+      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.4-4602923213258752/darwin-arm/cli_mac_arm64.tar.gz";
+      hash = "sha256-2pb4u7E3dnVUC8K58iYXYWlsIJpOLLOm9CYxp1T3Jec=";
     };
     "x86_64-darwin" = {
-      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.3-6459114696605696/darwin-x64/cli_mac_x64.tar.gz";
-      hash = "sha256-B1zPkt4h3JN7ZWhin0iTQMCe+NhVvBGKWCLfKnBrZnw=";
+      url = "https://storage.googleapis.com/antigravity-public/antigravity-cli/1.0.4-4602923213258752/darwin-x64/cli_mac_x64.tar.gz";
+      hash = "sha256-Jxfbb/nd/Z2OPGvyaqrBiU2IQYJ9IeIh+mKzZQWzYt0=";
     };
   };
 
