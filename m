From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.auth-aws: 0.1.1 -> 0.1.2
Date: Wed, 28 Oct 2026 23:27:10 +0000
Message-ID: <580293.patch.1106b3e193c2@nixpkgs.nixlore.dev>
In-Reply-To: <580293@nixpkgs.nixlore.dev>
References: <580293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580293/commits/1106b3e193c2fc33ae97c80b3ae470023c814942
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/auth-aws/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/auth-aws/package.nix b/pkgs/by-name/op/openbao/plugins/auth-aws/package.nix
index 25d4df3bc0c1..05f7fc4b62b2 100644
--- a/pkgs/by-name/op/openbao/plugins/auth-aws/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/auth-aws/package.nix
@@ -8,19 +8,19 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "auth-aws";
   pluginType = "auth";
   pluginName = "aws";
-  version = "0.1.1";
+  version = "0.1.2";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "auth-aws-v${finalAttrs.version}";
-    hash = "sha256-tPHFsVNqeIfJj1xXE8B2rKHcp8AnbLMBJSEoeA18VTM=";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
     # The vendored tree has paths that only differ in case, which
     # collide on case-insensitive filesystems.
     postFetch = "rm -rf $out/vendor";
   };
 
-  vendorHash = "sha256-0ekXPHzwzvTjp9Wpb7SfjDF69Vgi7HVaW0boXCAYrWM=";
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
 
   meta = {
     description = "OpenBao auth plugin to authenticate using AWS IAM credentials";
