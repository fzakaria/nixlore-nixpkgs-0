From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-azuretools.vscode-bicep: 0.48.1 -> 0.49.2
Date: Tue, 10 Nov 2026 14:04:53 +0000
Message-ID: <586105.patch.4fc852feeb3d@nixpkgs.nixlore.dev>
In-Reply-To: <586105@nixpkgs.nixlore.dev>
References: <586105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586105/commits/4fc852feeb3d107a12f67429a1e60ca68b054026
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/ms-azuretools.vscode-bicep/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-azuretools.vscode-bicep/default.nix b/pkgs/applications/editors/vscode/extensions/ms-azuretools.vscode-bicep/default.nix
index ba5a29198f12..75c302497582 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-azuretools.vscode-bicep/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-azuretools.vscode-bicep/default.nix
@@ -10,8 +10,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     publisher = "ms-azuretools";
     name = "vscode-bicep";
-    version = "0.48.1";
-    hash = "sha256-KIYjAP4Qc5q6XCiVrDZxPcufwBmVmMfX9kiJ2nYAIBo=";
+    version = "0.49.2";
+    hash = "sha256-gwJ1EFfLQLy88029raMDN+XWHelviRi/5AT+dc6gjro=";
   };
 
   buildInputs = [
