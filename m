From: "Jakob Getz" <jakob@getz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] vscode-extensions.patbenatar.advanced-new-file: init at 1.2.2
Date: Sun, 26 Oct 2025 10:44:02 +0000
Message-ID: <455781.patch.b7264f3bf4fe@nixpkgs.nixlore.dev>
In-Reply-To: <455781@nixpkgs.nixlore.dev>
References: <455781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455781/commits/b7264f3bf4fe03eaca8ce15f7243b4380dfff70b
X-GitHub-Login: jakobgetz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix        | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index b40c510b6bbd..714e019143db 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -3698,6 +3698,22 @@ let
 
       oops418.nix-env-picker = callPackage ./oops418.nix-env-picker { };
 
+      patbenatar.advanced-new-file = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "advanced-new-file";
+          publisher = "patbenatar";
+          version = "1.2.2";
+          hash = "sha256-z1QYlYn0RSy2FWCZBYYHbN5BTWp4cp/sOy19tRr1RiU=";
+        };
+        meta = {
+          changelog = "https://marketplace.visualstudio.com/items/patbenatar.advanced-new-file/changelog";
+          description = "Create files anywhere in your workspace from the keyboard";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=patbenatar.advanced-new-file";
+          license = lib.licenses.mit;
+          maintainers = [ ];
+        };
+      };
+
       ph-hawkins.arc-plus = callPackage ./ph-hawkins.arc-plus { };
 
       phind.phind = buildVscodeMarketplaceExtension {
