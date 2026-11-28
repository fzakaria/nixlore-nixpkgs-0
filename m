From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] budget-tracker-tui: 1.8.1 -> 1.8.2
Date: Sat, 28 Nov 2026 02:52:28 +0000
Message-ID: <594435.patch.20cab955ea18@nixpkgs.nixlore.dev>
In-Reply-To: <594435@nixpkgs.nixlore.dev>
References: <594435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594435/commits/20cab955ea18ad0db2c1609a3a5f33f2c219e6d8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/budget-tracker-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bu/budget-tracker-tui/package.nix b/pkgs/by-name/bu/budget-tracker-tui/package.nix
index 17660ed0ea27..ced31c50c8d4 100644
--- a/pkgs/by-name/bu/budget-tracker-tui/package.nix
+++ b/pkgs/by-name/bu/budget-tracker-tui/package.nix
@@ -8,7 +8,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "budget-tracker-tui";
-  version = "1.8.1";
+  version = "1.8.2";
 
   __structuredAttrs = true;
 
@@ -16,9 +16,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Feromond";
     repo = "budget-tracker-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j8JK1zBIFJyPp+sT4lB7IX9mB4WLsRiCI2fec4ocYU4=";
+    hash = "sha256-yijS3Tqu57StLuVfdtrGl43+PbobsrZmCAoG/w1Aypg=";
   };
-  cargoHash = "sha256-IYFzqcvpDu4KrGrJl5T3Sir6MG7b1SFIgdY/8HiAPAg=";
+  cargoHash = "sha256-FDIM5myGO8Dw6ITE/A9XbIhtsI73dZRTsSQb4Y4vYJQ=";
 
   nativeBuildInputs = [
     pkg-config
