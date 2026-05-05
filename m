From: "Adam Ciuris" <adamciuris@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vscode-extensions.google.geminicodeassist: init at 2.79.0
Date: Tue, 05 May 2026 05:04:16 +0000
Message-ID: <516738.patch.9d673052f0ef@nixpkgs.nixlore.dev>
In-Reply-To: <516738@nixpkgs.nixlore.dev>
References: <516738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516738/commits/9d673052f0efbd4400b6b1263bd18232e7e6e57a
X-GitHub-Login: AdamCiuris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 2c261c478d4c..ac424b91606d 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2045,9 +2045,9 @@ let
       google.colab = callPackage ./google.colab { };
 
       Google.gemini-cli-vscode-ide-companion = callPackage ./Google.gemini-cli-vscode-ide-companion { };
-      
+
       Google.geminicodeassist = callPackage ./Google.geminicodeassist { };
-      
+
       gplane.wasm-language-tools = callPackage ./gplane.wasm-language-tools { };
 
       grapecity.gc-excelviewer = buildVscodeMarketplaceExtension {
