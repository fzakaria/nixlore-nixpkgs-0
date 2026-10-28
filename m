From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openbaoPlugins.auth-gcp: 0.22.0 -> 0.22.1
Date: Wed, 28 Oct 2026 22:54:32 +0000
Message-ID: <580275.patch.5017d9cc0d5c@nixpkgs.nixlore.dev>
In-Reply-To: <580275@nixpkgs.nixlore.dev>
References: <580275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580275/commits/5017d9cc0d5c13e327a94d423634aff75f85b13c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openbao/plugins/auth-gcp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openbao/plugins/auth-gcp/package.nix b/pkgs/by-name/op/openbao/plugins/auth-gcp/package.nix
index d9b261dfb0fc..6638ce9a2637 100644
--- a/pkgs/by-name/op/openbao/plugins/auth-gcp/package.nix
+++ b/pkgs/by-name/op/openbao/plugins/auth-gcp/package.nix
@@ -8,19 +8,19 @@ mkOpenbaoPlugin (finalAttrs: {
   plugin = "auth-gcp";
   pluginType = "auth";
   pluginName = "gcp";
-  version = "0.22.0";
+  version = "0.22.1";
 
   src = fetchFromGitHub {
     owner = "openbao";
     repo = "openbao-plugins";
     tag = "auth-gcp-v${finalAttrs.version}";
-    hash = "sha256-TSNCoV3jkMA/ArpG4wWsl8/qv7kFRArip6soHIfrTu0=";
+    hash = "sha256-LlwGH3C4eG3dkTb0yWaD6scmJ9OprCULvTmvU7CMvkQ=";
     # The vendored tree has paths that only differ in case, which
     # collide on case-insensitive filesystems.
     postFetch = "rm -rf $out/vendor";
   };
 
-  vendorHash = "sha256-O9+a+th8AyMuWR+mk3sAu+Dowx+UVBYrPdzjO75ZIMk=";
+  vendorHash = "sha256-fY20ZgdqLkA+myIDTHKvaBzTqfu2jwu4+FJR0/yNtKU=";
 
   meta = {
     description = "OpenBao auth plugin to authenticate using Google Cloud Platform credentials";
