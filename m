From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.secrets-consul: 0.1.1 -> 0.1.2
Date: Wed, 28 Oct 2026 22:59:16 +0000
Message-ID: <580278.patch.9721fa33233c@nixpkgs.nixlore.dev>
In-Reply-To: <580278@nixpkgs.nixlore.dev>
References: <580278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580278/commits/9721fa33233c0ec4149c0fd34472c646a8fbac87
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/secrets-consul/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/secrets-consul/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-consul/package.nix
index 6afbd6fa6231..b00aa84a5c38 100644
--- a/pkgs/by-name/op/openbao/plugins/secrets-consul/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/secrets-consul/package.nix
@@ -8,16 +8,16 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "secrets-consul";
   pluginType = "secret";
   pluginName = "consul";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "secrets-consul-v${finalAttrs.version}";
-    hash = "sha256-4tmwAeMCOswUwip5eESgbU1duKf5lRcM2Y4Bn1oSGF0=";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
   };
 
-  vendorHash = "sha256-eR4f+T5zDxpLp5oPqfKe8QUe2w9T0zM3E0vOQIRhsm8=";
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
 
   meta = {
     description = "OpenBao secrets plugin to generate Consul ACL tokens";
