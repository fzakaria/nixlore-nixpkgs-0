From: "Jakob Getz" <jakob@getz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vscode-extensions.lixquid.calculator: init at 0.2.0
Date: Sun, 26 Oct 2025 10:44:04 +0000
Message-ID: <455781.patch.75addd3609f4@nixpkgs.nixlore.dev>
In-Reply-To: <455781@nixpkgs.nixlore.dev>
References: <455781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455781/commits/75addd3609f440bef398b0898b08e90ca41715d8
X-GitHub-Login: jakobgetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix        | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index db5283886ba8..6f234f0ae5c2 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2832,6 +2832,22 @@ let
         };
       };
 
+      lixquid.calculator = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "calculator";
+          publisher = "lixquid";
+          version = "0.2.0";
+          sha256 = "sha256-q2/IDcHs7oQlGNMdxZKzgHphyCMnhhCQGe8YSrZXrr4=";
+        };
+        meta = {
+          description = "Calculation commands and tools for VS Code.";
+          downdoaldPage = "https://marketplace.visualstudio.com/items?itemName=lixquid.calculator";
+          homepage = "https://github.com/lixquid/vscode-calculator";
+          license = lib.licenses.gpl3;
+          maintainers = [ ];
+        };
+      };
+
       llvm-org.lldb-vscode = llvmPackages.lldb;
 
       llvm-vs-code-extensions.lldb-dap = callPackage ./llvm-vs-code-extensions.lldb-dap { };
