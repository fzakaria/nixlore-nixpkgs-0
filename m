From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.secrets-nomad: 0.1.6 -> 0.1.7
Date: Wed, 28 Oct 2026 23:12:50 +0000
Message-ID: <580285.patch.38b317a81a10@nixpkgs.nixlore.dev>
In-Reply-To: <580285@nixpkgs.nixlore.dev>
References: <580285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580285/commits/38b317a81a10826aa5659edf357496118d467038
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/secrets-nomad/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/secrets-nomad/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-nomad/package.nix
index 3dd615d4a224..7bc0df413049 100644
--- a/pkgs/by-name/op/openbao/plugins/secrets-nomad/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/secrets-nomad/package.nix
@@ -8,16 +8,16 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "secrets-nomad";
   pluginType = "secret";
   pluginName = "nomad";
-  version = "0.1.6";
+  version = "0.1.7";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "secrets-nomad-v${finalAttrs.version}";
-    hash = "sha256-4tmwAeMCOswUwip5eESgbU1duKf5lRcM2Y4Bn1oSGF0=";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
   };
 
-  vendorHash = "sha256-eR4f+T5zDxpLp5oPqfKe8QUe2w9T0zM3E0vOQIRhsm8=";
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
 
   meta = {
     description = "OpenBao secrets plugin to generate Nomad ACL tokens";
