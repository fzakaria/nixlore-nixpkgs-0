From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.kms-aws: 0.1.0 -> 0.1.1
Date: Wed, 28 Oct 2026 23:00:36 +0000
Message-ID: <580279.patch.5a05a0c8cc4c@nixpkgs.nixlore.dev>
In-Reply-To: <580279@nixpkgs.nixlore.dev>
References: <580279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580279/commits/5a05a0c8cc4c4dae210737090c81cc86982cdba8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/kms-aws/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/kms-aws/package.nix b/pkgs/by-name/op/openbao/plugins/kms-aws/package.nix
index 0e1aa97782ca..ef8c47cf2499 100644
--- a/pkgs/by-name/op/openbao/plugins/kms-aws/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/kms-aws/package.nix
@@ -8,16 +8,16 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "kms-aws";
   pluginType = "kms";
   pluginName = "awskms";
-  version = "0.1.0";
+  version = "0.1.1";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "kms-aws-v${finalAttrs.version}";
-    hash = "sha256-TD2xQQEOOLS9yUtoRyVt61auOpNh+zUv/CrRRplYTB4=";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
   };
 
-  vendorHash = "sha256-bgFfpT1CElxt3FyZoMRYc1M2UAXa/4iow42DUrP7x2E=";
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
 
   meta = {
     description = "OpenBao KMS plugin for Auto Unseal via AWS";
