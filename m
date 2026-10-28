From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.auth-azure: 0.23.0 -> 0.23.1
Date: Wed, 28 Oct 2026 22:43:51 +0000
Message-ID: <580270.patch.af8461572106@nixpkgs.nixlore.dev>
In-Reply-To: <580270@nixpkgs.nixlore.dev>
References: <580270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580270/commits/af8461572106e6f64d52f70db997ff38293a7b74
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/auth-azure/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/auth-azure/package.nix b/pkgs/by-name/op/openbao/plugins/auth-azure/package.nix
index eb7ee64b923c..759254e31696 100644
--- a/pkgs/by-name/op/openbao/plugins/auth-azure/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/auth-azure/package.nix
@@ -8,19 +8,19 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "auth-azure";
   pluginType = "auth";
   pluginName = "azure";
-  version = "0.23.0";
+  version = "0.23.1";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "auth-azure-v${finalAttrs.version}";
-    hash = "sha256-TSNCoV3jkMA/ArpG4wWsl8/qv7kFRArip6soHIfrTu0=";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
     # The vendored tree has paths that only differ in case, which
     # collide on case-insensitive filesystems.
     postFetch = "rm -rf $out/vendor";
   };
 
-  vendorHash = "sha256-O9+a+th8AyMuWR+mk3sAu+Dowx+UVBYrPdzjO75ZIMk=";
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
 
   meta = {
     description = "OpenBao auth plugin to authenticate using Microsoft Azure credentials";
