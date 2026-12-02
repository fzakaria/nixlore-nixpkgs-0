From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.kms-pkcs11: 0.3.0 -> 0.4.0
Date: Wed, 02 Dec 2026 05:12:00 +0000
Message-ID: <596427.patch.0ddbea28d2fa@nixpkgs.nixlore.dev>
In-Reply-To: <596427@nixpkgs.nixlore.dev>
References: <596427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596427/commits/0ddbea28d2fac0abfb57e5ceda2120a71dc922f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix b/pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix
index 784cbe5ba803..5d4ba17c38f9 100644
--- a/pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/kms-pkcs11/package.nix
@@ -8,16 +8,16 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "kms-pkcs11";
   pluginType = "kms";
   pluginName = "pkcs11";
-  version = "0.3.0";
+  version = "0.4.0";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "kms-pkcs11-v${finalAttrs.version}";
-    hash = "sha256-T246P+/zuVdJ3xGG/e7dem9EWZ90TZr6lhvP8cS3/9s=";
+    hash = "sha256-9OreEmEBkfO9b6+dw69/3OW1r63LHFVL2HL1ZNW7ljU=";
   };
 
-  vendorHash = "sha256-Rt6NHIMfUaORvbt5Y+OLDc8ahZa09WJI5oPjB4gZejQ=";
+  vendorHash = "sha256-7fePAtHh5jSNOJkGMvJfo29Umokztsgylu0h2E+IXLM=";
 
   meta = {
     description = "OpenBao KMS plugin for Auto Unseal and External Keys via PKCS#11";
