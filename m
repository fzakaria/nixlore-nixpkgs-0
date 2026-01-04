From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mktoc: 5.0.0 -> 5.1.1
Date: Sun, 04 Jan 2026 17:36:27 +0000
Message-ID: <476909.patch.417c4a8f9a23@nixpkgs.nixlore.dev>
In-Reply-To: <476909@nixpkgs.nixlore.dev>
References: <476909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476909/commits/417c4a8f9a2331791b013f6b455f3b98188c9c8f
X-GitHub-Login: KevinGimbel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3a9d78a20603e95e5f894f8e8415ee115f6cd2b9)
---
 pkgs/by-name/mk/mktoc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mk/mktoc/package.nix b/pkgs/by-name/mk/mktoc/package.nix
index 9b1c53afaeb9..d0d064fba9f5 100644
--- a/pkgs/by-name/mk/mktoc/package.nix
+++ b/pkgs/by-name/mk/mktoc/package.nix
@@ -7,16 +7,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mktoc";
-  version = "5.0.0";
+  version = "5.1.1";
 
   src = fetchFromGitHub {
     owner = "KevinGimbel";
     repo = "mktoc";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-QiV0lPM5rRAVH+a15f3G8quoa26I8jHEvbtfTQU5FKM=";
+    hash = "sha256-EyQrfLpeWacAEpVnaz4alEF/IAjSH/4HsTsdJldOJxg=";
   };
 
-  cargoHash = "sha256-Ny9g1TQUSGOBocFtzmxfFZp5K8t7z3JlEMHBTi69bLU=";
+  cargoHash = "sha256-yTTJ0gxmQhn40eI+Elzvv/t0WLivI0TV8B/LS6KLg14=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
