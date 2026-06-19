From: "MatthieuGomes" <matthieu.gomes@ensea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vscode-extensions.prateekmahendrakar.prettyxml: init 6.8.0
Date: Fri, 19 Jun 2026 15:03:49 +0000
Message-ID: <533319.patch.ab7ad9f5679f@nixpkgs.nixlore.dev>
In-Reply-To: <533319@nixpkgs.nixlore.dev>
References: <533319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533319/commits/ab7ad9f5679f5e2e98b2b60f6515bb995f573b36
X-GitHub-Login: MatthieuGomes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     | 16 ++++++++++++++++
 .../prateekmahendrakar.prettyxml/default.nix  | 19 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/prateekmahendrakar.prettyxml/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index bcde8e6f244d..4b74cf937208 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3854,6 +3854,22 @@ let
         };
       };
 
+      prateekmahendrakar.prettyxml = vscode-utils.buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "prettyxml";
+          publisher = "prateekmahendrakar";
+          version = "6.8.0";
+          hash = "sha256-QfFrWxuHPVmIHgTEdiWPG7J5j3G/Fw1mvV8RY27VpQk=";
+        };
+        meta = {
+          description = "Formats XML documents just like Visual Studio.";
+          homepage = "https://github.com/pmahend1/prettyxml#readme";
+          changelog = "https://github.com/pmahend1/prettyxml/blob/master/CHANGELOG.md";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=prateekmahendrakar.prettyxml";
+          license = lib.licenses.mit;
+        };
+      };
+
       pylyzer.pylyzer = callPackage ./pylyzer.pylyzer { };
 
       pythagoratechnologies.gpt-pilot-vs-code = buildVscodeMarketplaceExtension {
diff --git a/pkgs/applications/editors/vscode/extensions/prateekmahendrakar.prettyxml/default.nix b/pkgs/applications/editors/vscode/extensions/prateekmahendrakar.prettyxml/default.nix
new file mode 100644
index 000000000000..fca03b0b333c
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/prateekmahendrakar.prettyxml/default.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "prettyxml";
+    publisher = "prateekmahendrakar";
+    version = "6.8.0";
+    hash = "sha256-QfFrWxuHPVmIHgTEdiWPG7J5j3G/Fw1mvV8RY27VpQk=";
+  };
+  meta = {
+    description = "Formats XML documents just like Visual Studio.";
+    homepage = "https://github.com/pmahend1/prettyxml#readme";
+    changelog = "https://github.com/pmahend1/prettyxml/blob/master/CHANGELOG.md";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=prateekmahendrakar.prettyxml";
+    license = lib.licenses.mit;
+  };
+}
