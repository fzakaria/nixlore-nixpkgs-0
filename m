From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.secrets-gcpkms: 0.21.0 -> 0.21.1
Date: Wed, 28 Oct 2026 23:15:19 +0000
Message-ID: <580288.patch.cf7c6a658cdc@nixpkgs.nixlore.dev>
In-Reply-To: <580288@nixpkgs.nixlore.dev>
References: <580288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580288/commits/cf7c6a658cdcaa7517cc5c513136daa88f5f7643
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/secrets-gcpkms/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/secrets-gcpkms/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-gcpkms/package.nix
index 25a793cf9f50..dfbe09bb0803 100644
--- a/pkgs/by-name/op/openbao/plugins/secrets-gcpkms/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/secrets-gcpkms/package.nix
@@ -8,19 +8,19 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "secrets-gcpkms";
   pluginType = "secret";
   pluginName = "gcpkms";
-  version = "0.21.0";
+  version = "0.21.1";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "secrets-gcpkms-v${finalAttrs.version}";
-    hash = "sha256-TSNCoV3jkMA/ArpG4wWsl8/qv7kFRArip6soHIfrTu0=";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
     # The vendored tree has paths that only differ in case, which
     # collide on case-insensitive filesystems.
     postFetch = "rm -rf $out/vendor";
   };
 
-  vendorHash = "sha256-O9+a+th8AyMuWR+mk3sAu+Dowx+UVBYrPdzjO75ZIMk=";
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
 
   meta = {
     description = "OpenBao secrets plugin to encrypt data and manage keys via GCP KMS";
