From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.reditorsupport.r: 3.2.0 -> 3.4.0
Date: Wed, 28 Oct 2026 21:43:42 +0000
Message-ID: <580244.patch.c0624990cda1@nixpkgs.nixlore.dev>
In-Reply-To: <580244@nixpkgs.nixlore.dev>
References: <580244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580244/commits/c0624990cda19f86c655e16d3e05d8aaafc94c59
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/reditorsupport.r/default.nix    | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
index 961a8efbe59b..d5d0fc78122e 100644
--- a/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/reditorsupport.r/default.nix
@@ -14,8 +14,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "r";
     publisher = "reditorsupport";
-    version = "3.2.0";
-    hash = "sha256-+/0drSLFq2lnUNIB1HMs4wwDLyImXU7+KyIOtDYe/R4=";
+    version = "3.4.0";
+    hash = "sha256-zKEvWXHMBWjXqgQWGGWltnRQONgCQbyXyvFmlFynf10=";
   };
   nativeBuildInputs = [
     jq
