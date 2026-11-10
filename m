From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.secrets-aws: 0.3.2 -> 0.3.3
Date: Tue, 10 Nov 2026 00:56:00 +0000
Message-ID: <585815.patch.5a42d36194c7@nixpkgs.nixlore.dev>
In-Reply-To: <585815@nixpkgs.nixlore.dev>
References: <585815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585815/commits/5a42d36194c78b700f75698fa0e3240755f0f8e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/secrets-aws/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/secrets-aws/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-aws/package.nix
index a0f335d464a0..924fd95167af 100644
--- a/pkgs/by-name/op/openbao/plugins/secrets-aws/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/secrets-aws/package.nix
@@ -8,16 +8,16 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "secrets-aws";
   pluginType = "secret";
   pluginName = "aws";
-  version = "0.3.2";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "secrets-aws-v${finalAttrs.version}";
-    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
+    hash = "sha256-0NJ1a1taEuZzvP+FToSGVzjzXOpM0O3B+Y/5SKdFLoA=";
   };
 
-  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
+  vendorHash = "sha256-Rt6NHIMfUaORvbt5Y+OLDc8ahZa09WJI5oPjB4gZejQ=";
 
   meta = {
     description = "OpenBao secrets plugin to generate AWS access credentials based on IAM policies";
