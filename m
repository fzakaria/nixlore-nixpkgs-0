From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocm-cli: 0.53.0 -> 0.55.0
Date: Wed, 18 Nov 2026 19:14:25 +0000
Message-ID: <590028.patch.7e1c1f9a3dc1@nixpkgs.nixlore.dev>
In-Reply-To: <590028@nixpkgs.nixlore.dev>
References: <590028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590028/commits/7e1c1f9a3dc143c284023f985ab857df92629870
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocm-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/ocm-cli/package.nix b/pkgs/by-name/oc/ocm-cli/package.nix
index d41bd5d9e4f0..5958227d9c34 100644
--- a/pkgs/by-name/oc/ocm-cli/package.nix
+++ b/pkgs/by-name/oc/ocm-cli/package.nix
@@ -10,16 +10,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "ocm-cli";
-  version = "0.53.0";
+  version = "0.55.0";
 
   src = fetchFromGitHub {
     owner = "open-component-model";
     repo = "ocm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BJ1tbAM/+78sx/ihJ4T8C8eNEQBtm53uZ6TTYxMcJD4=";
+    hash = "sha256-PszA853kMuklPRqBkc5Vp7NJFV8ykiJmTU2leqVweQo=";
   };
 
-  vendorHash = "sha256-+rAOvHUq/E8d38iSce/9yW8esKD4Q/4EZ33+3JW9YcM=";
+  vendorHash = "sha256-yVoG2zVYu1PlupEd3tVhGgQcGdi5x+PDKgBNmdpMwiQ=";
 
   subPackages = [
     "cmds/ocm"
