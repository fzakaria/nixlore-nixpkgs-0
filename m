From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] duat: 0.7.7 -> 0.10.0
Date: Mon, 13 Apr 2026 05:18:12 +0000
Message-ID: <509457.patch.5573bc3e1016@nixpkgs.nixlore.dev>
In-Reply-To: <509457@nixpkgs.nixlore.dev>
References: <509457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509457/commits/5573bc3e10166c4b0ac4ce366de3b823dbc8bc14
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/du/duat/package.nix b/pkgs/by-name/du/duat/package.nix
index f59c9156fe95..bcd0158bcf1b 100644
--- a/pkgs/by-name/du/duat/package.nix
+++ b/pkgs/by-name/du/duat/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "duat";
-  version = "0.7.7";
+  version = "0.10.0";
 
   src = fetchFromGitHub {
     owner = "AhoyISki";
     repo = "duat";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Q8HeUN6JeT0OktOrmX3/ohUxCUvbEnlYKukFmtuuA44=";
+    hash = "sha256-SjSJc1pHUNl4G0ROZPyc7ux+Nx7RxMd6vG7jcd6INto=";
   };
 
-  cargoHash = "sha256-Wv2EdOGGsDqdXLvqyZ1sExqTlF+hHYEJu+RON7Ge398=";
+  cargoHash = "sha256-gZPr/I9/Ug+PmS1mUtwQ7JVkJ4gTYctvbtpvuOY8QUc=";
 
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
