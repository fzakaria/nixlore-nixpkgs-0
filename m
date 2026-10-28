From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.kms-ovhcloud: 0.0.1 -> 0.0.2
Date: Wed, 28 Oct 2026 23:22:35 +0000
Message-ID: <580291.patch.9f1f65eea2ff@nixpkgs.nixlore.dev>
In-Reply-To: <580291@nixpkgs.nixlore.dev>
References: <580291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580291/commits/9f1f65eea2ff14cea789a24eb2b7f08c26f36e8b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/kms-ovhcloud/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/kms-ovhcloud/package.nix b/pkgs/by-name/op/openbao/plugins/kms-ovhcloud/package.nix
index 0f7b2419e068..8ca134c631e8 100644
--- a/pkgs/by-name/op/openbao/plugins/kms-ovhcloud/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/kms-ovhcloud/package.nix
@@ -8,16 +8,16 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "kms-ovhcloud";
   pluginType = "kms";
   pluginName = "ovhcloud";
-  version = "0.0.1";
+  version = "0.0.2";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "kms-ovhcloud-v${finalAttrs.version}";
-    hash = "sha256-6llY6SBKljQfmiYN+GxZ3aRgdSTW2PLMwviIJcnYZrw=";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
   };
 
-  vendorHash = "sha256-VzYdX3uV884+q+QpS6O3GIh8DhplF787RE2+2KWsOCs=";
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
 
   meta = {
     description = "OpenBao KMS plugin for Auto Unseal via OVHcloud";
