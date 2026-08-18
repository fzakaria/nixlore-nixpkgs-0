From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-vscode.cpptools: 1.32.2 -> 1.33.8
Date: Tue, 18 Aug 2026 17:56:58 +0000
Message-ID: <553997.patch.adcf77f72ed9@nixpkgs.nixlore.dev>
In-Reply-To: <553997@nixpkgs.nixlore.dev>
References: <553997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553997/commits/adcf77f72ed93e03c306f3ec439f4bee8f073d59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-vscode.cpptools/default.nix      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
index f0bee93edf8f..00130c33e0a5 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-vscode.cpptools/default.nix
@@ -42,15 +42,15 @@ let
   isDarwin = stdenv.hostPlatform.isDarwin;
   supported = {
     x86_64-linux = {
-      hash = "sha256-KTGDbX/T1BhoYxEjqPmPTAkyNjGDEV1Ao4nMIhHpGys=";
+      hash = "sha256-Ok5jk6XUqrSh6vJJyIydA6aYEw3GhsRHqjjEsmzr7/0=";
       arch = "linux-x64";
     };
     aarch64-linux = {
-      hash = "sha256-4gl6sVgWAkV2XJFOipVbBUDGG1ncm41TjSoFnRW78m0=";
+      hash = "sha256-/9TFwQP7g1PRUY93tohOqnTvLC6NS9xulBYxwqrIgfY=";
       arch = "linux-arm64";
     };
     aarch64-darwin = {
-      hash = "sha256-EMkq7Y0Eo629GzW6pDL1UYijyvLU6sp7YxPaKm0va6s=";
+      hash = "sha256-fsHmPWUnDDr4fcRMBPepXnxIhqXDt9ZsBjtUL1VD71E=";
       arch = "darwin-arm64";
     };
   };
@@ -63,7 +63,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = base // {
     name = "cpptools";
     publisher = "ms-vscode";
-    version = "1.32.2";
+    version = "1.33.8";
   };
 
   nativeBuildInputs = [
