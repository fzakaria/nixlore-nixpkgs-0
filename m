From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steampipePackages.steampipe-plugin-aws: 1.35.0 -> 1.38.0
Date: Thu, 26 Nov 2026 19:46:35 +0000
Message-ID: <593790.patch.9219435baae1@nixpkgs.nixlore.dev>
In-Reply-To: <593790@nixpkgs.nixlore.dev>
References: <593790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593790/commits/9219435baae11904605e8619e623ed45a70ccb69
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../steampipe-packages/steampipe-plugin-aws/default.nix     | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-aws/default.nix b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-aws/default.nix
index 08e154964d75..c2aa93952365 100644
--- a/pkgs/tools/misc/steampipe-packages/steampipe-plugin-aws/default.nix
+++ b/pkgs/tools/misc/steampipe-packages/steampipe-plugin-aws/default.nix
@@ -8,7 +8,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "steampipe-plugin-aws";
-  version = "1.35.0";
+  version = "1.38.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ buildGoModule (finalAttrs: {
     owner = "turbot";
     repo = "steampipe-plugin-aws";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L0VzkFSCj4zpMRxII6v8sQWFPT8PjTPMLtlI5mBL16M=";
+    hash = "sha256-2aBP+GM6mijAaxJMSnKLRacw0/oPexq/ZLCsOhmPU0c=";
   };
 
-  vendorHash = "sha256-UcaGfgrEl6TQph5VEK1dq4vl/jftgPK4KpDXP83b0ck=";
+  vendorHash = "sha256-pao/OCYu0+1HOurH6nNiNRIbTE2XWEAWKKtAdS6WMfQ=";
 
   ldflags = [
     "-s"
