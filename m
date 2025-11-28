From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duat: 0.7.7 -> 0.10.0
Date: Fri, 28 Nov 2025 04:45:41 +0000
Message-ID: <465828.patch.889e70ac463f@nixpkgs.nixlore.dev>
In-Reply-To: <465828@nixpkgs.nixlore.dev>
References: <465828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465828/commits/889e70ac463ff6804e7626d2d5a61b56e89e64c0
X-GitHub-Login: r-ryantm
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
