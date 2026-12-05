From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dingtalk-workspace-cli: 1.0.69 -> 1.0.71
Date: Sat, 05 Dec 2026 23:53:14 +0000
Message-ID: <598136.patch.cc19fcf54817@nixpkgs.nixlore.dev>
In-Reply-To: <598136@nixpkgs.nixlore.dev>
References: <598136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598136/commits/cc19fcf5481790f15019fbeb7a6a3197e1d74fbd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/dingtalk-workspace-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/di/dingtalk-workspace-cli/package.nix b/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
index e8f73955d32c..9fd626def43f 100644
--- a/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
+++ b/pkgs/by-name/di/dingtalk-workspace-cli/package.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "dingtalk-workspace-cli";
-  version = "1.0.69";
+  version = "1.0.71";
 
   __structuredAttrs = true;
 
@@ -16,7 +16,7 @@ buildGoModule (finalAttrs: {
     owner = "DingTalk-Real-AI";
     repo = "dingtalk-workspace-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XMGTibJwwAbKYfLADaQIq33gdbLnSIJWX3vJftf0fsM=";
+    hash = "sha256-/kCAcJLSroeckzE8Z1yjf8LBCcakyBURFqSNRVysYyQ=";
   };
 
   proxyVendor = true;
