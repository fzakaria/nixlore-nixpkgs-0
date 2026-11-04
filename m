From: "ZHANG Yuntian" <yt@radxa.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.Grafana.vscode-jsonnet: init at 0.7.4
Date: Wed, 04 Nov 2026 07:42:24 +0000
Message-ID: <583032.patch.d883ba56361f@nixpkgs.nixlore.dev>
In-Reply-To: <583032@nixpkgs.nixlore.dev>
References: <583032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583032/commits/d883ba56361fe9aed71462ad6e867f6545f43e05
X-GitHub-Login: RadxaYuntian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: ZHANG Yuntian <yt@radxa.com>
---
 .../editors/vscode/extensions/default.nix       | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 3b2589fd1df8..48501be4bd4f 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2114,6 +2114,23 @@ let
         };
       };
 
+      Grafana.vscode-jsonnet = buildVscodeMarketplaceExtension {
+        mktplcRef = {
+          name = "vscode-jsonnet";
+          publisher = "Grafana";
+          version = "0.7.4";
+          hash = "sha256-oz+oRjea2/ZDZPHvOXRdmHMCingAWWzs3u1e1r0iUTw=";
+        };
+
+        meta = {
+          description = "Full code support (formatting, highlighting, navigation, debugging etc) for Jsonnet";
+          downloadPage = "https://marketplace.visualstudio.com/items?itemName=Grafana.vscode-jsonnet";
+          homepage = "https://github.com/grafana/vscode-jsonnet";
+          license = lib.licenses.asl20;
+          maintainers = [ lib.maintainers.RadxaYuntian ];
+        };
+      };
+
       grapecity.gc-excelviewer = buildVscodeMarketplaceExtension {
         mktplcRef = {
           name = "gc-excelviewer";
