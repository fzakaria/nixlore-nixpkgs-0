From: "Romain Delhommais" <romain@delhommais.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wealthfolio-server: 3.12.0 -> 3.13.0
Date: Sun, 15 Nov 2026 19:56:06 +0000
Message-ID: <588719.patch.4fa0bf9a9837@nixpkgs.nixlore.dev>
In-Reply-To: <588719@nixpkgs.nixlore.dev>
References: <588719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588719/commits/4fa0bf9a98370bfc3919937b9efcbd3d69e259bc
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wealthfolio-server/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/we/wealthfolio-server/package.nix b/pkgs/by-name/we/wealthfolio-server/package.nix
index 5830bff21dba..e93ada0e8d33 100644
--- a/pkgs/by-name/we/wealthfolio-server/package.nix
+++ b/pkgs/by-name/we/wealthfolio-server/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (
 
         pnpm = pnpm_10;
         fetcherVersion = 3;
-        hash = "sha256-dANScS7oUFj5+f+q1R+mGkl+OTQO1h6TwuFhLgitq0Q=";
+        hash = "sha256-+b+1Lc4/HXNeUg1otPqF2IE/AzmbaEtCHwhWDSRne34=";
       };
 
       nativeBuildInputs = [
@@ -60,18 +60,18 @@ rustPlatform.buildRustPackage (
     __structuredAttrs = true;
 
     pname = "wealthfolio-server";
-    version = "3.12.0";
+    version = "3.13.0";
 
     src = fetchFromGitHub {
       owner = "wealthfolio";
       repo = "wealthfolio";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-Z89ZF/BTa6fU/Ogi5V4KhDDlcHKQHIOhUv5if9QrPB8=";
+      hash = "sha256-m8ndnxlZ2R2oR1Arxj8uF3VYKQDYx2bmAfTaIVyRiJE=";
     };
 
     cargoRoot = ".";
     buildAndTestSubdir = "apps/server";
-    cargoHash = "sha256-IoKuEkgVju7+f6kFvtQPU9dAulBk4bjtfcN3jmdm384=";
+    cargoHash = "sha256-m94yMmYtBwrR3LMfSNf3IVmEKcvg+I00Hbe1ip28TE0=";
 
     env = {
       OPENSSL_NO_VENDOR = 1;
