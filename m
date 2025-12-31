From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php84Packages.box: fix composerVendor hash
Date: Wed, 31 Dec 2025 00:22:22 +0000
Message-ID: <475449.patch.eaebe9c6c54b@nixpkgs.nixlore.dev>
In-Reply-To: <475449@nixpkgs.nixlore.dev>
References: <475449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475449/commits/eaebe9c6c54b869266b848e6d777392a54555080
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sha256-A/hAw0J4Q3kun6soxI6h7kpyGef9q0EFg8HAQHHZUro= -> sha256-K/mgYRp8vM+PC9AEJDZ9lW/XZkQ+YxHSnEY70VVX9FY=
---
 pkgs/development/php-packages/box/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/php-packages/box/default.nix b/pkgs/development/php-packages/box/default.nix
index d288bdd8ce51..addd8b7bcd9f 100644
--- a/pkgs/development/php-packages/box/default.nix
+++ b/pkgs/development/php-packages/box/default.nix
@@ -16,7 +16,7 @@ php82.buildComposerProject2 (finalAttrs: {
     hash = "sha256-giJAcH2R9hAlUTbwRi7rbmUP+WV8Nfb9XmoHHs4RcbI=";
   };
 
-  vendorHash = "sha256-A/hAw0J4Q3kun6soxI6h7kpyGef9q0EFg8HAQHHZUro=";
+  vendorHash = "sha256-K/mgYRp8vM+PC9AEJDZ9lW/XZkQ+YxHSnEY70VVX9FY=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
