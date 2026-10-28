From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.kms-tcloudpublic: 0.0.1 -> 0.0.2
Date: Wed, 28 Oct 2026 22:51:42 +0000
Message-ID: <580273.patch.3970bff754b2@nixpkgs.nixlore.dev>
In-Reply-To: <580273@nixpkgs.nixlore.dev>
References: <580273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580273/commits/3970bff754b23c8ab1751038e4bbf05b68b38da1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/op/openbao/plugins/kms-tcloudpublic/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/kms-tcloudpublic/package.nix b/pkgs/by-name/op/openbao/plugins/kms-tcloudpublic/package.nix
index 1806670c9827..524d7bb14a18 100644
--- a/pkgs/by-name/op/openbao/plugins/kms-tcloudpublic/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/kms-tcloudpublic/package.nix
@@ -8,16 +8,16 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "kms-tcloudpublic";
   pluginType = "kms";
   pluginName = "tcloudpublic";
-  version = "0.0.1";
+  version = "0.0.2";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "kms-tcloudpublic-v${finalAttrs.version}";
-    hash = "sha256-TD2xQQEOOLS9yUtoRyVt61auOpNh+zUv/CrRRplYTB4=";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
   };
 
-  vendorHash = "sha256-bgFfpT1CElxt3FyZoMRYc1M2UAXa/4iow42DUrP7x2E=";
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
 
   meta = {
     description = "OpenBao KMS plugin for Auto Unseal via T Cloud Public";
