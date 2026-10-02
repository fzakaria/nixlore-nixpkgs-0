From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocm-cli: 0.42.0 -> 0.51.0
Date: Fri, 02 Oct 2026 19:46:19 +0000
Message-ID: <569558.patch.6196e2bd060e@nixpkgs.nixlore.dev>
In-Reply-To: <569558@nixpkgs.nixlore.dev>
References: <569558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569558/commits/6196e2bd060e6f444fc3292739cae7604c9c1f1a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocm-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/oc/ocm-cli/package.nix b/pkgs/by-name/oc/ocm-cli/package.nix
index 6fa10cd028ba..289115d4dd33 100644
--- a/pkgs/by-name/oc/ocm-cli/package.nix
+++ b/pkgs/by-name/oc/ocm-cli/package.nix
@@ -10,16 +10,16 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "ocm-cli";
-  version = "0.42.0";
+  version = "0.51.0";
 
   src = fetchFromGitHub {
     owner = "open-component-model";
     repo = "ocm";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-c0xQB/OhVcRM2nY4M6NQrfIZPuPKoTClMs0sZ64s2iY=";
+    hash = "sha256-vn3XGNWhTvju5+Zk8vED/gTnj60xtEI3MLwKu+PZMpo=";
   };
 
-  vendorHash = "sha256-zKIuued0MwEkQoOsRC98frEsEsFd+WCiz0fGRvH00lQ=";
+  vendorHash = "sha256-wbCw/nA6Z/+3e/MVk9VU5RxMcOuVgtS8yNLUn6QuJ2Q=";
 
   subPackages = [
     "cmds/ocm"
