From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.secrets-azure: 0.23.0 -> 0.23.1
Date: Wed, 28 Oct 2026 22:59:11 +0000
Message-ID: <580277.patch.70494cdcf6a3@nixpkgs.nixlore.dev>
In-Reply-To: <580277@nixpkgs.nixlore.dev>
References: <580277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580277/commits/70494cdcf6a3f4e50c04ee0185f815ed3df897fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/secrets-azure/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/secrets-azure/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-azure/package.nix
index 62108bd87da3..8cd1e2a55ad7 100644
--- a/pkgs/by-name/op/openbao/plugins/secrets-azure/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/secrets-azure/package.nix
@@ -8,19 +8,19 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "secrets-azure";
   pluginType = "secret";
   pluginName = "azure";
-  version = "0.23.0";
+  version = "0.23.1";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "secrets-azure-v${finalAttrs.version}";
-    hash = "sha256-TSNCoV3jkMA/ArpG4wWsl8/qv7kFRArip6soHIfrTu0=";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
     # The vendored tree has paths that only differ in case, which
     # collide on case-insensitive filesystems.
     postFetch = "rm -rf $out/vendor";
   };
 
-  vendorHash = "sha256-O9+a+th8AyMuWR+mk3sAu+Dowx+UVBYrPdzjO75ZIMk=";
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
 
   meta = {
     description = "OpenBao secrets plugin to generate Azure service principals with role and group assignments";
