From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dns-collector: 3.3.7 -> 3.3.9
Date: Thu, 10 Dec 2026 05:43:38 +0000
Message-ID: <600173.patch.1e5ad2a4bb7d@nixpkgs.nixlore.dev>
In-Reply-To: <600173@nixpkgs.nixlore.dev>
References: <600173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600173/commits/1e5ad2a4bb7d2941142ff2f2379991758daa8fa1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dn/dns-collector/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/dn/dns-collector/package.nix b/pkgs/by-name/dn/dns-collector/package.nix
index 640248817c56..1c4b87d781d2 100644
--- a/pkgs/by-name/dn/dns-collector/package.nix
+++ b/pkgs/by-name/dn/dns-collector/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "dns-collector";
-  version = "3.3.7";
+  version = "3.3.9";
 
   src = fetchFromGitHub {
     owner = "dmachard";
     repo = "dns-collector";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-JtxJmhJ52di+JfXQXnE09au0NPn/TaINvxtqIdGpyH8=";
+    hash = "sha256-KElpwX7m1MmBI7SNI0dFlruSIXbKJXRTrq5UL4jkHJI=";
   };
 
   subPackages = [ "." ];
@@ -28,7 +28,7 @@ buildGoModule (finalAttrs: {
     "-X=github.com/prometheus/common/version.Version=${finalAttrs.version}"
   ];
 
-  vendorHash = "sha256-wKyVLFerCwG14ploz+wHclwaVB1oNm8CW8w1+WaRBaY=";
+  vendorHash = "sha256-/PPuipSWwxxn4pS3dyPoWNVdZpkMNwHSxZQQvegBCRo=";
 
   passthru.updateScript = nix-update-script { };
 
