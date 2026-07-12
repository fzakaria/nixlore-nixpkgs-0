From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] step-agent: 0.67.3 -> 0.69.1
Date: Sun, 12 Jul 2026 21:53:21 +0000
Message-ID: <541213.patch.9528acde8c78@nixpkgs.nixlore.dev>
In-Reply-To: <541213@nixpkgs.nixlore.dev>
References: <541213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541213/commits/9528acde8c78e962cb53164e1ce7b0ab265f5b48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/step-agent/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/st/step-agent/package.nix b/pkgs/by-name/st/step-agent/package.nix
index bf9570b18b97..e2d2434501c7 100644
--- a/pkgs/by-name/st/step-agent/package.nix
+++ b/pkgs/by-name/st/step-agent/package.nix
@@ -13,12 +13,12 @@
   nix-update-script,
 }:
 let
-  version = "0.67.3";
+  version = "0.69.1";
 
   srcs = {
     x86_64-linux = fetchurl {
       url = "https://github.com/smallstep/step-agent-plugin/releases/download/v${version}/step-agent_${version}_linux_amd64.tar.gz";
-      sha256 = "sha256-sTZ6dNjyRwCWHWROUKCpq1rb8n9lT0cGOUOUpui9NJM=";
+      sha256 = "sha256-eri4jqundbBNjjQIwwHbwW3J/dpXWB98hpGO3FTIpiY=";
     };
 
     aarch64-linux = fetchurl {
