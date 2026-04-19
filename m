From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crc: 2.59.0 -> 2.61.0
Date: Sun, 19 Apr 2026 14:29:22 +0000
Message-ID: <511406.patch.59e48eaa2cd7@nixpkgs.nixlore.dev>
In-Reply-To: <511406@nixpkgs.nixlore.dev>
References: <511406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511406/commits/59e48eaa2cd7fffd4d05266b393feeef8d994883
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crc/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/cr/crc/package.nix b/pkgs/by-name/cr/crc/package.nix
index e3497b0cd54a..dc35dffb6f76 100644
--- a/pkgs/by-name/cr/crc/package.nix
+++ b/pkgs/by-name/cr/crc/package.nix
@@ -8,16 +8,16 @@
 }:
 
 let
-  openShiftVersion = "4.21.4";
-  okdVersion = "4.21.0-okd-scos.5";
-  microshiftVersion = "4.21.0";
+  openShiftVersion = "4.21.14";
+  okdVersion = "4.21.0-okd-scos.8";
+  microshiftVersion = "4.21.7";
   writeKey = "$(MODULEPATH)/pkg/crc/segment.WriteKey=cvpHsNcmGCJqVzf6YxrSnVlwFSAZaYtp";
-  gitCommit = "e90757a62cf73025d22e2bcdc7b04bf5e5e9a0e0";
-  gitHash = "sha256-0Rs+kpuiCQzgLKpZ4fkspZEiH/cnkkN3jdObgAK9hGw=";
+  gitCommit = "6eb443d169c5a6dd461db1181f95506aa429f34b";
+  gitHash = "sha256-sVByFqYvPLrpG90GYigLEDemaJVF2fj+tSgERmmRzsM=";
 in
 buildGoModule (finalAttrs: {
   pname = "crc";
-  version = "2.59.0";
+  version = "2.61.0";
 
   src = fetchFromGitHub {
     owner = "crc-org";
