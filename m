From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n98-magerun2: fix composerVendor hash
Date: Wed, 31 Dec 2025 01:56:35 +0000
Message-ID: <475463.patch.6fcdc51c3da7@nixpkgs.nixlore.dev>
In-Reply-To: <475463@nixpkgs.nixlore.dev>
References: <475463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475463/commits/6fcdc51c3da7595f182e27784fb28abe5b84f164
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-0Bk01aU3vicwk9swkv+8VZxcPdaEMOOtp9niNfPfQyA= -> sha256-wqaePPMC1OiXwtdhMJzg4AvcYDmJg2Uo2LV7TbZ00ec=
---
 pkgs/by-name/n9/n98-magerun2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/n9/n98-magerun2/package.nix b/pkgs/by-name/n9/n98-magerun2/package.nix
index ca61ba16713c..fbd8d183047c 100644
--- a/pkgs/by-name/n9/n98-magerun2/package.nix
+++ b/pkgs/by-name/n9/n98-magerun2/package.nix
@@ -16,7 +16,7 @@ php83.buildComposerProject2 (finalAttrs: {
     hash = "sha256-kjT72pLKuN166Edm8+8vUIfhFdMnZkeTagl0ECL20b8=";
   };
 
-  vendorHash = "sha256-0Bk01aU3vicwk9swkv+8VZxcPdaEMOOtp9niNfPfQyA=";
+  vendorHash = "sha256-wqaePPMC1OiXwtdhMJzg4AvcYDmJg2Uo2LV7TbZ00ec=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
