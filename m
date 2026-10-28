From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.secrets-aws: 0.3.1 -> 0.3.2
Date: Wed, 28 Oct 2026 23:24:14 +0000
Message-ID: <580292.patch.33bebeb923d9@nixpkgs.nixlore.dev>
In-Reply-To: <580292@nixpkgs.nixlore.dev>
References: <580292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580292/commits/33bebeb923d9d75527ca5fca2cf7eeb15a469af6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/secrets-aws/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/secrets-aws/package.nix b/pkgs/by-name/op/openbao/plugins/secrets-aws/package.nix
index f218f61cc36d..a0f335d464a0 100644
--- a/pkgs/by-name/op/openbao/plugins/secrets-aws/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/secrets-aws/package.nix
@@ -8,16 +8,16 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "secrets-aws";
   pluginType = "secret";
   pluginName = "aws";
-  version = "0.3.1";
+  version = "0.3.2";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "secrets-aws-v${finalAttrs.version}";
-    hash = "sha256-hj1Q03GxEw9rQERx0Y8zEKMbnLJD0pkvyGzB8Jh+uUQ=";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
   };
 
-  vendorHash = "sha256-VzYdX3uV884+q+QpS6O3GIh8DhplF787RE2+2KWsOCs=";
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
 
   meta = {
     description = "OpenBao secrets plugin to generate AWS access credentials based on IAM policies";
