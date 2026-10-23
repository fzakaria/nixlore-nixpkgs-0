From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.pranaygp.vscode-css-peek: 4.4.3 -> 4.5.1
Date: Fri, 23 Oct 2026 19:11:20 +0000
Message-ID: <577996.patch.5c28d3cba4f9@nixpkgs.nixlore.dev>
In-Reply-To: <577996@nixpkgs.nixlore.dev>
References: <577996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577996/commits/5c28d3cba4f9103b27cfead203015ccec0ed1c99
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/pranaygp.vscode-css-peek/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/pranaygp.vscode-css-peek/default.nix b/pkgs/applications/editors/vscode/extensions/pranaygp.vscode-css-peek/default.nix
index 4c4726f733a0..e4691f331261 100644
--- a/pkgs/applications/editors/vscode/extensions/pranaygp.vscode-css-peek/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/pranaygp.vscode-css-peek/default.nix
@@ -3,7 +3,7 @@
   vscode-utils,
 }:
 let
-  version = "4.4.3";
+  version = "4.5.1";
 in
 
 vscode-utils.buildVscodeMarketplaceExtension {
@@ -11,7 +11,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
     publisher = "pranaygp";
     name = "vscode-css-peek";
     inherit version;
-    hash = "sha256-oY+mpDv2OTy5hFEk2DMNHi9epFm4Ay4qi0drCXPuYhU=";
+    hash = "sha256-pgTkBfpkG7ggDJ7+d3tS9AlpqGcDDGSTei5P3VHraK8=";
   };
 
   meta = {
