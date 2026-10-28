From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.kms-alicloud: 0.1.1 -> 0.1.2
Date: Wed, 28 Oct 2026 23:15:16 +0000
Message-ID: <580287.patch.7044776a549f@nixpkgs.nixlore.dev>
In-Reply-To: <580287@nixpkgs.nixlore.dev>
References: <580287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580287/commits/7044776a549f8a87e445a332bd1ae1c2f1111a12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/kms-alicloud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/kms-alicloud/package.nix b/pkgs/by-name/op/openbao/plugins/kms-alicloud/package.nix
index 11a8f586b795..97f0bb5f8f60 100644
--- a/pkgs/by-name/op/openbao/plugins/kms-alicloud/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/kms-alicloud/package.nix
@@ -8,16 +8,16 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "kms-alicloud";
   pluginType = "kms";
   pluginName = "alicloudkms";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "kms-alicloud-v${finalAttrs.version}";
-    hash = "sha256-TD2xQQEOOLS9yUtoRyVt61auOpNh+zUv/CrRRplYTB4=";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
   };
 
-  vendorHash = "sha256-bgFfpT1CElxt3FyZoMRYc1M2UAXa/4iow42DUrP7x2E=";
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
 
   meta = {
     description = "OpenBao KMS plugin for Auto Unseal via AliCloud";
