From: "Yethal" <26117918+Yethal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] terragrunt-atlantis-config: 1.21.1 -> 1.26.2, switch to maintained fork
Date: Fri, 20 Nov 2026 10:46:03 +0000
Message-ID: <590806.patch.cdcee12b7317@nixpkgs.nixlore.dev>
In-Reply-To: <590806@nixpkgs.nixlore.dev>
References: <590806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590806/commits/cdcee12b731740b95c85c5a71e2340dc43af35fd
X-GitHub-Login: Yethal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../te/terragrunt-atlantis-config/package.nix        | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/te/terragrunt-atlantis-config/package.nix b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
index 2a6d6ae5e7c0..e2e79eda1e1e 100644
--- a/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
+++ b/pkgs/by-name/te/terragrunt-atlantis-config/package.nix
@@ -6,16 +6,16 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "terragrunt-atlantis-config";
-  version = "1.21.1";
+  version = "1.26.2";
 
   src = fetchFromGitHub {
-    owner = "transcend-io";
+    owner = "dbccompany";
     repo = "terragrunt-atlantis-config";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lh5c5+Lj2jb9BrM3piG9ERUjluiN0f/sPYp4OyKzYBw=";
+    hash = "sha256-QbjofmCsKd2C1+4z5oXnK5jpD0kBafeJdPo24/HTTCs=";
   };
 
-  vendorHash = "sha256-brTFOsO2tgWlli1z0W0DGh7114iSlTMHlSZWoFmGdAs=";
+  vendorHash = "sha256-VbrzyUaLwj0tvCdH/DZYX+fL7epZI+rv9fOBYGVNho8=";
 
   env.CGO_ENABLED = 0;
 
@@ -32,8 +32,8 @@ buildGoModule (finalAttrs: {
   __structuredAttrs = true;
 
   meta = {
-    homepage = "https://github.com/transcend-io/terragrunt-atlantis-config";
-    changelog = "https://github.com/transcend-io/terragrunt-atlantis-config/releases/tag/v${finalAttrs.version}";
+    homepage = "https://github.com/dbccompany/terragrunt-atlantis-config";
+    changelog = "https://github.com/dbccompany/terragrunt-atlantis-config/releases/tag/v${finalAttrs.version}";
     description = "Generate Atlantis Config for Terragrunt projects";
     mainProgram = "terragrunt-atlantis-config";
     license = lib.licenses.mit;
