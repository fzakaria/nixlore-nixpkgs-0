From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.kms-pkcs11: 0.2.1 -> 0.3.0
Date: Tue, 10 Nov 2026 00:50:05 +0000
Message-ID: <585812.patch.f355fe9e7a0f@nixpkgs.nixlore.dev>
In-Reply-To: <585812@nixpkgs.nixlore.dev>
References: <585812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585812/commits/f355fe9e7a0fef5c73117fe43f16f9957d21f002
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix b/pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix
index b17d35848c94..784cbe5ba803 100644
--- a/pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix
@@ -8,16 +8,16 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "kms-pkcs11";
   pluginType = "kms";
   pluginName = "pkcs11";
-  version = "0.2.1";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "kms-pkcs11-v${finalAttrs.version}";
-    hash = "sha256-tHVSxxCRWyFlYsFpwnfPBhjkOw9unCDI+oQv6x1gqgU=";
+    hash = "sha256-T246P+/zuVdJ3xGG/e7dem9EWZ90TZr6lhvP8cS3/9s=";
   };
 
-  vendorHash = "sha256-CQoqb0IGOliRNOqjE/I2rmMcx3h02fGaWFUJaUzzDcE=";
+  vendorHash = "sha256-Rt6NHIMfUaORvbt5Y+OLDc8ahZa09WJI5oPjB4gZejQ=";
 
   meta = {
     description = "OpenBao KMS plugin for Auto Unseal and External Keys via PKCS#11";
