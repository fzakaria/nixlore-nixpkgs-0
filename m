From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.kms-oci: 0.1.0 -> 0.1.1
Date: Wed, 28 Oct 2026 23:09:55 +0000
Message-ID: <580283.patch.ed5d48490b8e@nixpkgs.nixlore.dev>
In-Reply-To: <580283@nixpkgs.nixlore.dev>
References: <580283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580283/commits/ed5d48490b8e05d2456a723e75ed4c3f1047b617
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/kms-oci/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/kms-oci/package.nix b/pkgs/by-name/op/openbao/plugins/kms-oci/package.nix
index 5d975061768a..1261b91af16d 100644
--- a/pkgs/by-name/op/openbao/plugins/kms-oci/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/kms-oci/package.nix
@@ -8,16 +8,16 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "kms-oci";
   pluginType = "kms";
   pluginName = "ocikms";
-  version = "0.1.0";
+  version = "0.1.1";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "kms-oci-v${finalAttrs.version}";
-    hash = "sha256-TD2xQQEOOLS9yUtoRyVt61auOpNh+zUv/CrRRplYTB4=";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
   };
 
-  vendorHash = "sha256-bgFfpT1CElxt3FyZoMRYc1M2UAXa/4iow42DUrP7x2E=";
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
 
   meta = {
     description = "OpenBao KMS plugin for Auto Unseal via Oracle Cloud";
