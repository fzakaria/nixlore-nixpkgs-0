From: "Michael Livshin" <mlivshin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.dieghernan.selenized-theme: init at 0.2.1
Date: Wed, 18 Feb 2026 14:08:27 +0000
Message-ID: <491774.patch.ba3bc7651db5@nixpkgs.nixlore.dev>
In-Reply-To: <491774@nixpkgs.nixlore.dev>
References: <491774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491774/commits/ba3bc7651db51a80a9214759c53531cde9a3bc52
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/default.nix       | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 9cdacea547cd..d6f0fcfba941 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1326,6 +1326,23 @@ let
         };
       };
 
+      dieghernan.selenized-theme = buildVscodeMarketplaceExtension {
+        meta = {
+          changelog = "https://marketplace.visualstudio.com/items?itemName=dieghernan.selenized-theme/changelog";
+          description = "Dark and light syntax themes with green accents inspired by Selenized by Jan Warchoł";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=dieghernan.selenized-theme";
+          homepage = "https://github.com/dieghernan/selenized-theme";
+          licenses = lib.licenses.mit;
+          maintainers = [ ];
+        };
+        mktplcRef = {
+          name = "selenized-theme";
+          publisher = "dieghernan";
+          version = "0.2.1";
+          hash = "sha256-s1EHGugQCQQSRL7nS2XLwEQnF9coJHW4PTbkyWGv/H0=";
+        };
+      };
+
       discloud.discloud = buildVscodeMarketplaceExtension {
         mktplcRef = {
           publisher = "discloud";
