From: "Romain Delhommais" <romain@delhommais.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wealthfolio-server: 3.13.0 -> 3.13.1
Date: Fri, 20 Nov 2026 08:39:48 +0000
Message-ID: <590769.patch.5eac7458dfe2@nixpkgs.nixlore.dev>
In-Reply-To: <590769@nixpkgs.nixlore.dev>
References: <590769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590769/commits/5eac7458dfe267c3ce73610751cd2d5ec81468b8
X-GitHub-Login: luuumine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/we/wealthfolio-server/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/we/wealthfolio-server/package.nix b/pkgs/by-name/we/wealthfolio-server/package.nix
index e93ada0e8d33..4a5945ddce9b 100644
--- a/pkgs/by-name/we/wealthfolio-server/package.nix
+++ b/pkgs/by-name/we/wealthfolio-server/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (
 
         pnpm = pnpm_10;
         fetcherVersion = 3;
-        hash = "sha256-+b+1Lc4/HXNeUg1otPqF2IE/AzmbaEtCHwhWDSRne34=";
+        hash = "sha256-KDddB7WojUt9ECAqYoOjYBiPItRQZZ4u7utLD729AXk=";
       };
 
       nativeBuildInputs = [
@@ -60,18 +60,18 @@ rustPlatform.buildRustPackage (
     __structuredAttrs = true;
 
     pname = "wealthfolio-server";
-    version = "3.13.0";
+    version = "3.13.1";
 
     src = fetchFromGitHub {
       owner = "wealthfolio";
       repo = "wealthfolio";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-m8ndnxlZ2R2oR1Arxj8uF3VYKQDYx2bmAfTaIVyRiJE=";
+      hash = "sha256-GqtobbhoBJjvD4UNiY75QlkaLf3HNZzGQqtqsbacOuo=";
     };
 
     cargoRoot = ".";
     buildAndTestSubdir = "apps/server";
-    cargoHash = "sha256-m94yMmYtBwrR3LMfSNf3IVmEKcvg+I00Hbe1ip28TE0=";
+    cargoHash = "sha256-7dX4ObWiFACy22+4N8kz6vgo/XyM3fyiV3trYLThv9E=";
 
     env = {
       OPENSSL_NO_VENDOR = 1;
@@ -116,7 +116,7 @@ rustPlatform.buildRustPackage (
     meta = {
       description = "Self-hosted web app for Wealthfolio";
       homepage = "https://wealthfolio.app/";
-      changelog = "https://github.com/wealthfolio/wealthfolio/tag/${finalAttrs.src.tag}";
+      changelog = "https://github.com/wealthfolio/wealthfolio/releases/tag/${finalAttrs.src.tag}";
       mainProgram = "wealthfolio-server";
       license = lib.licenses.agpl3Only;
       maintainers = with lib.maintainers; [ luuumine ];
