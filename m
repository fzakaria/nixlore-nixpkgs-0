From: "adjoly" <contact@adjoly.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] vscode-extensions.zxwy9.evenbettercomments: init at 5.0.7
Date: Sat, 09 Aug 2025 13:08:10 +0000
Message-ID: <432254.patch.a9d1997c049f@nixpkgs.nixlore.dev>
In-Reply-To: <432254@nixpkgs.nixlore.dev>
References: <432254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432254/commits/a9d1997c049fc23c655fdaa1ee56f8e1c332d484
X-GitHub-Login: KeyZox71
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix        | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 185f48bfdd96..79cbb525905c 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -5605,6 +5605,22 @@ let
           license = lib.licenses.mit;
         };
       };
+
+      zxwy9.evenbettercomments = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "evenbettercomments";
+          publisher = "Tion";
+          version = "5.0.7";
+          hash = "sha256-DiII4jFoaBkyQRt7BCAWgCMfYZt4GicRAdo8F4+g0bo=";
+        };
+        meta = {
+          description = "Improve your code commenting by using stylised comments for Alerts, Infos, Warnings, TODOs, and more!";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=Tion.evenbettercomments";
+          homepage = "";
+          license = lib.licenses.mit;
+          maintainers = [ ];
+        };
+      };
     };
 
   aliases = super: {
