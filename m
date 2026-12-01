From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kubescape: 4.0.20 -> 4.0.21
Date: Tue, 01 Dec 2026 21:58:36 +0000
Message-ID: <596303.patch.2c466099f048@nixpkgs.nixlore.dev>
In-Reply-To: <596303@nixpkgs.nixlore.dev>
References: <596303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596303/commits/2c466099f0485f3f2658a24371303223b00d18bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ku/kubescape/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ku/kubescape/package.nix b/pkgs/by-name/ku/kubescape/package.nix
index 2f64a0322b14..74988d8f91bb 100644
--- a/pkgs/by-name/ku/kubescape/package.nix
+++ b/pkgs/by-name/ku/kubescape/package.nix
@@ -10,18 +10,18 @@
 
 buildGo127Module (finalAttrs: {
   pname = "kubescape";
-  version = "4.0.20";
+  version = "4.0.21";
 
   src = fetchFromGitHub {
     owner = "kubescape";
     repo = "kubescape";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-M0Ye2qICyduA3y0bfUyL70+1A3qYdkCdWCwQK4RQgTU=";
+    hash = "sha256-HLfzif8c8S5gFKGMfDNarIMUCx69p1ELENjx0RrrFBE=";
     fetchSubmodules = true;
   };
 
   proxyVendor = true;
-  vendorHash = "sha256-/+p/qo2f3t+VMZEjhg3b1iFLRJRE4iSilUgpn5jGSeY=";
+  vendorHash = "sha256-QjZSOzHPMb6igAS9RgdM9+4zCI9Z/5cD3POLrY1lRQM=";
 
   subPackages = [ "." ];
 
