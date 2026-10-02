From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] yet-another-cloudwatch-exporter: 0.67.0 -> 0.68.0
Date: Fri, 02 Oct 2026 03:17:59 +0000
Message-ID: <569272.patch.39cfeb9fce68@nixpkgs.nixlore.dev>
In-Reply-To: <569272@nixpkgs.nixlore.dev>
References: <569272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569272/commits/39cfeb9fce68c0ccf3536457637f7f2fb1c7efcc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix b/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix
index 5866ac923c99..d2457b7adfe6 100644
--- a/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix
+++ b/pkgs/by-name/ye/yet-another-cloudwatch-exporter/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "yet-another-cloudwatch-exporter";
-  version = "0.67.0";
+  version = "0.68.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "prometheus-community";
     repo = "yet-another-cloudwatch-exporter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-3VMNLkzzwJX4ZhLihppjyBZDD/W+z5xLsMkZLUYHOF0=";
+    hash = "sha256-IV39nzS1eit6L0GPzK8MtNek28CVEtm9iuDpOPOJRsI=";
   };
 
-  vendorHash = "sha256-0wHvXiYQGYU89SSOEBxiSC0CLGwOfN2Dzn8WeEBLYFk=";
+  vendorHash = "sha256-t7UKznhmbDkO5CNxekitE4HtWEhW3Oe/VK/Tl1wy9fc=";
 
   ldflags = [
     "-s"
