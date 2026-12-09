From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yet-another-cloudwatch-exporter: 0.68.0 -> 0.69.0
Date: Wed, 09 Dec 2026 06:53:54 +0000
Message-ID: <599713.patch.b42a5addd5ca@nixpkgs.nixlore.dev>
In-Reply-To: <599713@nixpkgs.nixlore.dev>
References: <599713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599713/commits/b42a5addd5ca8416a93274bea7b7e7118ca22fe8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix b/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix
index d2457b7adfe6..57bd69160a0d 100644
--- a/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix
+++ b/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "yet-another-cloudwatch-exporter";
-  version = "0.68.0";
+  version = "0.69.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "prometheus-community";
     repo = "yet-another-cloudwatch-exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-IV39nzS1eit6L0GPzK8MtNek28CVEtm9iuDpOPOJRsI=";
+    hash = "sha256-2D6q0mvqEO3in0gzgGN6uoJtpx/mxDXhDxT2W4af12M=";
   };
 
-  vendorHash = "sha256-t7UKznhmbDkO5CNxekitE4HtWEhW3Oe/VK/Tl1wy9fc=";
+  vendorHash = "sha256-cXpiyQ+i4170ZUIcMQpZcpIkHC0mp83wT7MX4vROhZM=";
 
   ldflags = [
     "-s"
