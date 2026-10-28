From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.secrets-gcp: 0.23.1 -> 0.23.2
Date: Wed, 28 Oct 2026 23:29:48 +0000
Message-ID: <580295.patch.fa5a8876afe7@nixpkgs.nixlore.dev>
In-Reply-To: <580295@nixpkgs.nixlore.dev>
References: <580295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580295/commits/fa5a8876afe728831b5f1350a9b18acee7a3b3c3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/secrets-gcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/secrets-gcp/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-gcp/package.nix
index 3315855b2137..7616d07f14de 100644
--- a/pkgs/by-name/op/openbao/plugins/secrets-gcp/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/secrets-gcp/package.nix
@@ -8,16 +8,16 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "secrets-gcp";
   pluginType = "secret";
   pluginName = "gcp";
-  version = "0.23.1";
+  version = "0.23.2";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "secrets-gcp-v${finalAttrs.version}";
-    hash = "sha256-4tmwAeMCOswUwip5eESgbU1duKf5lRcM2Y4Bn1oSGF0=";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
   };
 
-  vendorHash = "sha256-eR4f+T5zDxpLp5oPqfKe8QUe2w9T0zM3E0vOQIRhsm8=";
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
 
   meta = {
     description = "OpenBao secrets plugin to generate GCP service account keys and OAuth tokens based on IAM policies";
