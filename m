From: "FKouhai" <frandres00@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.meta.pyrefly: init at 0.36.2
Date: Thu, 09 Oct 2025 21:08:39 +0000
Message-ID: <450445.patch.5c550a440faf@nixpkgs.nixlore.dev>
In-Reply-To: <450445@nixpkgs.nixlore.dev>
References: <450445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450445/commits/5c550a440fafe30e6efd07dc26cfa8356125725a
X-GitHub-Login: FKouhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix       | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 36998a703929..cd421057f892 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3028,6 +3028,23 @@ let
         };
       };
 
+      meta.pyrefly = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          publisher = "meta";
+          name = "pyrefly";
+          version = "0.36.2";
+          hash = "sha256-w8D86OrPmxFA4dhShvaFpIbjE49TGoEOSHancwfEklI=";
+        };
+        meta = {
+          changelog = "https://github.com/facebook/pyrefly/releases";
+          description = "Python's fast type checker and langage server for Visual Studio Code";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=meta.pyrefly";
+          homepage = "https://pyrefly.org/";
+          maintainers = with lib.maintainers; [ FKouhai ];
+          license = lib.licenses.mit;
+        };
+      };
+
       mhutchie.git-graph = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "git-graph";
