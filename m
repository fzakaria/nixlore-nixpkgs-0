From: "Ivy Fan-Chiang" <dev@ivyfanchiang.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] vscode-extensions.reditorsupport.r: add ivyfanchiang to maintainers
Date: Mon, 22 Sep 2025 15:14:44 +0000
Message-ID: <445246.patch.36aebc777086@nixpkgs.nixlore.dev>
In-Reply-To: <445246@nixpkgs.nixlore.dev>
References: <445246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445246/commits/36aebc777086a912dded8feac7d699de15d63429
X-GitHub-Login: hexadecimalDinosaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/reditorsupport.r/default.nix   | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
index ab4a4f2cfa36..2bbfb02881a6 100644
--- a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
@@ -35,6 +35,9 @@ vscode-utils.buildVscodeMarketplaceExtension {
     downloadPage = "https://marketplace.visualstudio.com/items?itemName=REditorSupport.r";
     homepage = "https://github.com/REditorSupport/vscode-R";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.pandapip1 ];
+    maintainers = [
+      lib.maintainers.pandapip1
+      lib.maintainers.ivyfanchiang
+    ];
   };
 }
