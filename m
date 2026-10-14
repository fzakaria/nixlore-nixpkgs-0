From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocm-cli: 0.51.0 -> 0.52.0
Date: Wed, 14 Oct 2026 03:00:41 +0000
Message-ID: <573857.patch.7571a32e11e5@nixpkgs.nixlore.dev>
In-Reply-To: <573857@nixpkgs.nixlore.dev>
References: <573857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573857/commits/7571a32e11e5b8dc59ab1cfda08c92ced9d05599
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocm-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/ocm-cli/package.nix b/pkgs/by-name/oc/ocm-cli/package.nix
index 289115d4dd33..5d30ae6941d4 100644
--- a/pkgs/by-name/oc/ocm-cli/package.nix
+++ b/pkgs/by-name/oc/ocm-cli/package.nix
@@ -10,16 +10,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "ocm-cli";
-  version = "0.51.0";
+  version = "0.52.0";
 
   src = fetchFromGitHub {
     owner = "open-component-model";
     repo = "ocm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vn3XGNWhTvju5+Zk8vED/gTnj60xtEI3MLwKu+PZMpo=";
+    hash = "sha256-cZxRMYXa40I5yS3dPdY10PoQeWSbnEpJgTGNG1mUBRE=";
   };
 
-  vendorHash = "sha256-wbCw/nA6Z/+3e/MVk9VU5RxMcOuVgtS8yNLUn6QuJ2Q=";
+  vendorHash = "sha256-uomRE3RQ5wf2HxfGihTvt6RWzQD9/UTyuE0Jhj+o2MQ=";
 
   subPackages = [
     "cmds/ocm"
