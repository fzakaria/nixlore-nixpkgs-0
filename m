From: "Jakob Getz" <jakob@getz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vscode-extensions.mkxml.vscode-filesize: init at 3.2.2
Date: Sun, 26 Oct 2025 10:44:03 +0000
Message-ID: <455781.patch.f144c4f59533@nixpkgs.nixlore.dev>
In-Reply-To: <455781@nixpkgs.nixlore.dev>
References: <455781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455781/commits/f144c4f59533485c981d9463932ed7b1d63befc2
X-GitHub-Login: jakobgetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix       | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 714e019143db..db5283886ba8 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3105,6 +3105,23 @@ let
 
       mkhl.shfmt = callPackage ./mkhl.shfmt { };
 
+      mkxml.vscode-filesize = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "vscode-filesize";
+          publisher = "mkxml";
+          version = "3.2.2";
+          sha256 = "sha256-RVhgCt/zY155oeL7EbVBokNFFBB9xvGL3j3zySdjGRg=";
+        };
+        meta = {
+          description = "filesize package for Visual Studio Code";
+          license = lib.licenses.mit;
+          homepage = "https://github.com/mkxml/vscode-filesize";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=mkxml.vscode-filesize";
+          changelog = "https://marketplace.visualstudio.com/items?itemName=mkxml.vscode-filesize&ssr=false#version-history";
+          maintainers = [ ];
+        };
+      };
+
       mongodb.mongodb-vscode = callPackage ./mongodb.mongodb-vscode { };
 
       moshfeu.compare-folders = buildVscodeMarketplaceExtension {
