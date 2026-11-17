From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gauge-unwrapped: 1.6.38 -> 1.6.44
Date: Tue, 17 Nov 2026 05:45:30 +0000
Message-ID: <589340.patch.444e7d3ba086@nixpkgs.nixlore.dev>
In-Reply-To: <589340@nixpkgs.nixlore.dev>
References: <589340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589340/commits/444e7d3ba08601ce313c65be5b601f7436e40c28
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gauge-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ga/gauge-unwrapped/package.nix b/pkgs/by-name/ga/gauge-unwrapped/package.nix
index de2cf581cd58..5e13b67afe70 100644
--- a/pkgs/by-name/ga/gauge-unwrapped/package.nix
+++ b/pkgs/by-name/ga/gauge-unwrapped/package.nix
@@ -6,7 +6,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "gauge";
-  version = "1.6.38";
+  version = "1.6.44";
 
   patches = [
     # adds a check which adds an error message when trying to
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "getgauge";
     repo = "gauge";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-maU/LKLyXTcLp+oAA/3mJakM/guoysCSYpgGf29tYb4=";
+    hash = "sha256-WhnzYzU+sucUtJVsM0f2PXd0iZyQLp9l3Ll3x6TNavM=";
   };
 
-  vendorHash = "sha256-uU5pX81/va0RSpEn1jgWZGbuz5uA3DqwM4/yf3BvRbM=";
+  vendorHash = "sha256-mHwP1AuL8EQkwC8vp7kxse5pnAHbQwLnyVMy0n5rWJs=";
 
   excludedPackages = [
     "build"
