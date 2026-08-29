From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.odp-dpdk: 1.50.0.0_DPDK_24.11 -> 1.51.0.0_DPDK_24.11
Date: Sat, 29 Aug 2026 00:23:40 +0000
Message-ID: <557561.patch.908341e869ab@nixpkgs.nixlore.dev>
In-Reply-To: <557561@nixpkgs.nixlore.dev>
References: <557561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557561/commits/908341e869abfdb97dd8c0d0ec59ab7627714678
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odp-dpdk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/od/odp-dpdk/package.nix b/pkgs/by-name/od/odp-dpdk/package.nix
index 28b021e77535..76b5a869b4e4 100644
--- a/pkgs/by-name/od/odp-dpdk/package.nix
+++ b/pkgs/by-name/od/odp-dpdk/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "odp-dpdk";
-  version = "1.50.0.0_DPDK_24.11";
+  version = "1.51.0.0_DPDK_24.11";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "OpenDataPlane";
     repo = "odp-dpdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q1xJ5JCrR/RH5Mxnrs6+gR3D7I2BpmPDki0yJ+5N/UE=";
+    hash = "sha256-L6lF8VaycAz7PcFArAgLhI8+sc0jnAHY3gum/uDIYz4=";
   };
 
   nativeBuildInputs = [
