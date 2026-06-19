From: "MatthieuGomes" <matthieu.gomes@ensea.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] vscode-extensions.zhiyuan-lin.simple-perl: init 0.0.4
Date: Fri, 19 Jun 2026 15:03:50 +0000
Message-ID: <533319.patch.298f7420a579@nixpkgs.nixlore.dev>
In-Reply-To: <533319@nixpkgs.nixlore.dev>
References: <533319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533319/commits/298f7420a57973a1944e10325e9ad4c09cfeaa47
X-GitHub-Login: MatthieuGomes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix     | 16 ++++++++++++++++
 .../zhiyuan-lin.simple-perl/default.nix       | 19 +++++++++++++++++++
 2 files changed, 35 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extensions/zhiyuan-lin.simple-perl/default.nix

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4b74cf937208..333f1d6e8700 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5558,6 +5558,22 @@ let
         };
       };
 
+      zhiyuan-lin.simple-perl = vscode-utils.buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "simple-perl";
+          publisher = "zhiyuan-lin";
+          version = "0.0.4";
+          hash = "sha256-rXpAWnB6NNLfYqkxPe9TF3uog7+thnt7O7vphH4dtmA=";
+        };
+        meta = {
+          description = "Supports perltidy and perlcritic.";
+          homepage = "https://github.com/itsuki-hayashi/vscode-perl#readme";
+          changelog = "https://github.com/itsuki-hayashi/vscode-perl/blob/master/CHANGELOG.md";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=zhiyuan-lin.simple-perl";
+          license = lib.licenses.mit;
+        };
+      };
+
       zhuangtongfa.material-theme = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "material-theme";
diff --git a/pkgs/applications/editors/vscode/extensions/zhiyuan-lin.simple-perl/default.nix b/pkgs/applications/editors/vscode/extensions/zhiyuan-lin.simple-perl/default.nix
new file mode 100644
index 000000000000..b85ee7d7e565
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extensions/zhiyuan-lin.simple-perl/default.nix
@@ -0,0 +1,19 @@
+{
+  lib,
+  vscode-utils,
+}:
+vscode-utils.buildVscodeMarketplaceExtension {
+  mktplcRef = {
+    name = "simple-perl";
+    publisher = "zhiyuan-lin";
+    version = "0.0.4";
+    hash = "sha256-rXpAWnB6NNLfYqkxPe9TF3uog7+thnt7O7vphH4dtmA=";
+  };
+  meta = {
+    description = "Supports perltidy and perlcritic.";
+    homepage = "https://github.com/itsuki-hayashi/vscode-perl#readme";
+    changelog = "https://github.com/itsuki-hayashi/vscode-perl/blob/master/CHANGELOG.md";
+    downloadPage = "https://marketplace.visualstudio.com/items?itemName=zhiyuan-lin.simple-perl";
+    license = lib.licenses.mit;
+  };
+}
