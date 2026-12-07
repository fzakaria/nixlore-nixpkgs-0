From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lux-cli: 0.55.3 -> 0.55.4
Date: Mon, 07 Dec 2026 08:50:32 +0000
Message-ID: <598657.patch.f049175ca750@nixpkgs.nixlore.dev>
In-Reply-To: <598657@nixpkgs.nixlore.dev>
References: <598657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598657/commits/f049175ca75011ff901e067eb3454905ae473e3f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/lux-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/lu/lux-cli/package.nix b/pkgs/by-name/lu/lux-cli/package.nix
index fe223a49cd79..c9709305de6e 100644
--- a/pkgs/by-name/lu/lux-cli/package.nix
+++ b/pkgs/by-name/lu/lux-cli/package.nix
@@ -21,18 +21,18 @@
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "lux-cli";
 
-  version = "0.55.3";
+  version = "0.55.4";
 
   src = fetchFromGitHub {
     owner = "lumen-oss";
     repo = "lux";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NoDzzBE31ymloidvM8lmRlfVVnURnTxE3eNMnBY6JZY=";
+    hash = "sha256-vDuHefIIQhVw453szPx1Wlg2lmKb5zGrkM0KIUzx9Z0=";
   };
 
   buildAndTestSubdir = "lux-cli";
 
-  cargoHash = "sha256-U0cuycQUMZTH8Z5jO1nKk43FdYg9mmYG9qQkOVNOuLo=";
+  cargoHash = "sha256-5Lp2w3mqOYX+xLvNBK43L1DaHKnLKqaVDlEKBiFjYEI=";
 
   nativeInstallCheckInputs = [
     versionCheckHook
