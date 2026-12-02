From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.nvidiaPackages.production: 620.73.04 -> 620.85.02
Date: Wed, 02 Dec 2026 03:07:35 +0000
Message-ID: <596390.patch.f44eb8efe612@nixpkgs.nixlore.dev>
In-Reply-To: <596390@nixpkgs.nixlore.dev>
References: <596390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596390/commits/f44eb8efe612755c1f4df5db0c2bf19bbb33c4e6
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/default.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
index 8b5db6a77ebf..02e0d6785f4c 100644
--- a/pkgs/os-specific/linux/nvidia-x11/default.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/default.nix
@@ -39,12 +39,12 @@ rec {
   bleeding_edge = selectHighestVersion latest beta;
 
   production = generic {
-    version = "620.73.04";
-    sha256_64bit = "sha256-tfLi1dqENbMlOTBAFbib9+si/grsjNaQW3puip+bjxs=";
-    sha256_aarch64 = "sha256-45QZFS3Hs9hN4tKRrfmripADVpZQqksB7pAEZaS+XkA=";
-    openSha256 = "sha256-+GPU2bXC/QWZTt0eH3dTvI0bMAta1GCdU2WFI4E4LWE=";
-    settingsSha256 = "sha256-Wrv0F7Eo9X/0Xv5DclI9aIe3FcRtbu9okQJuWBjL8es=";
-    persistencedSha256 = "sha256-QOndl1q7veD5aB6AfEe0/K2QHR8+ftLsei/aQrUCN3Q=";
+    version = "620.85.02";
+    sha256_64bit = "sha256-fk2KHmkMo9S5vVZQ0ZRQuGTvlw600Kizp038uEOV5TQ=";
+    sha256_aarch64 = "sha256-h30YwEDEoCJG7wpY3zQ9xgajWTrbn8NCvEnm/Tb4vfI=";
+    openSha256 = "sha256-pMAfJikevW482raBJdRBfqMwP9tJemA2znTVJRumPCo=";
+    settingsSha256 = "sha256-FNI2CPrH4Bwde4lHH4jiR8veuZLkz9mzJqnYfRRkMws=";
+    persistencedSha256 = "sha256-VpnStvOPKS7teaUY3enObBuDSaS4F1p71ZyXBV8T8as=";
   };
 
   new_feature = generic {
