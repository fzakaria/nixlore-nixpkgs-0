From: "Michael Livshin" <mlivshin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.tootone.org-mode: init at 0.5.0
Date: Sat, 24 Jan 2026 15:25:53 +0000
Message-ID: <483383.patch.d117f87a4af0@nixpkgs.nixlore.dev>
In-Reply-To: <483383@nixpkgs.nixlore.dev>
References: <483383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483383/commits/d117f87a4af0c79a25eb3c73b84d18d95b2588e1
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix       | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 4e9191b0943e..400efbcb389a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -4761,6 +4761,23 @@ let
         };
       };
 
+      tootone.org-mode = buildVscodeMarketplaceExtension {
+        meta = {
+          changelog = "https://marketplace.visualstudio.com/items/tootone.org-mode/changelog";
+          description = "Emacs Org mode support for VSCode";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=tootone.org-mode";
+          homepage = "https://github.com/vscode-org-mode/vscode-org-mode";
+          license = lib.licenses.gpl3Only;
+          maintainers = [ ];
+        };
+        mktplcRef = {
+          name = "org-mode";
+          publisher = "tootone";
+          version = "0.5.0";
+          hash = "sha256-vXwo3oFLwK/wY7XEph9lGvXYIxjZsxeIE4TVAROmV2o=";
+        };
+      };
+
       tsandall.opa = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "opa";
