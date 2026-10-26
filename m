From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocm-cli: 0.52.0 -> 0.53.0
Date: Mon, 26 Oct 2026 00:07:36 +0000
Message-ID: <579027.patch.e30a657acc55@nixpkgs.nixlore.dev>
In-Reply-To: <579027@nixpkgs.nixlore.dev>
References: <579027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579027/commits/e30a657acc558db232fdd0ee36c21643046ee6ab
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocm-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/ocm-cli/package.nix b/pkgs/by-name/oc/ocm-cli/package.nix
index 5d30ae6941d4..d41bd5d9e4f0 100644
--- a/pkgs/by-name/oc/ocm-cli/package.nix
+++ b/pkgs/by-name/oc/ocm-cli/package.nix
@@ -10,16 +10,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "ocm-cli";
-  version = "0.52.0";
+  version = "0.53.0";
 
   src = fetchFromGitHub {
     owner = "open-component-model";
     repo = "ocm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cZxRMYXa40I5yS3dPdY10PoQeWSbnEpJgTGNG1mUBRE=";
+    hash = "sha256-BJ1tbAM/+78sx/ihJ4T8C8eNEQBtm53uZ6TTYxMcJD4=";
   };
 
-  vendorHash = "sha256-uomRE3RQ5wf2HxfGihTvt6RWzQD9/UTyuE0Jhj+o2MQ=";
+  vendorHash = "sha256-+rAOvHUq/E8d38iSce/9yW8esKD4Q/4EZ33+3JW9YcM=";
 
   subPackages = [
     "cmds/ocm"
