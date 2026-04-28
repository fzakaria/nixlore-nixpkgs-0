From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.gplane.wasm-language-tools: remove 404 changelog link
Date: Tue, 28 Apr 2026 21:14:12 +0000
Message-ID: <514555.patch.7098f027512b@nixpkgs.nixlore.dev>
In-Reply-To: <514555@nixpkgs.nixlore.dev>
References: <514555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514555/commits/7098f027512b2ef9168c507ee78fbf62ba0d9f6e
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/gplane.wasm-language-tools/default.nix     | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix b/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix
index 19546d9bd0ca..fe6f30fa0b53 100644
--- a/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/gplane.wasm-language-tools/default.nix
@@ -25,7 +25,6 @@ vscode-utils.buildVscodeMarketplaceExtension {
   '';
 
   meta = {
-    changelog = "https://marketplace.visualstudio.com/items/gplane.wasm-language-tools/changelog";
     description = "Language support of WebAssembly";
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=gplane.wasm-language-tools";
     homepage = "https://github.com/g-plane/vscode-wasm";
