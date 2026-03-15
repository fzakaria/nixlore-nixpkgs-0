From: "cassis163" <c.aangeenbrug@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vscode-extensions.sst-dev.opencode: 0.0.13
Date: Sun, 15 Mar 2026 17:10:12 +0000
Message-ID: <500150.patch.1c90463a86f3@nixpkgs.nixlore.dev>
In-Reply-To: <500150@nixpkgs.nixlore.dev>
References: <500150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500150/commits/1c90463a86f3c59ae88b13e02b2293724f1622a6
X-GitHub-Login: cassis163
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../extensions/sst-dev.opencode/default.nix   | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/sst-dev.opencode/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/sst-dev.opencode/default.nix b/pkgs/applications/editors/vscode/extensions/sst-dev.opencode/default.nix
new file mode 100644
index 000000000000..f9dbede8f9a3
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/sst-dev.opencode/default.nix
@@ -0,0 +1,21 @@
+{
+  lib,
+  vscode-utils,
+}:
+
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "opencode";
+    publisher = "sst-dev";
+    version = "0.0.13";
+    hash = "sha256-6adXUaoh/OP5yYItH3GAQ7GpupfmTGaxkKP6hYUMYNQ=";
+  };
+  meta = {
+    changelog = "https://opencode.ai/changelog/";
+    description = "A Visual Studio Code extension that integrates opencode directly into your development workflow.";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=sst-dev.opencode";
+    homepage = "https://github.com/anomalyco/opencode";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [cassis163];
+  };
+}
