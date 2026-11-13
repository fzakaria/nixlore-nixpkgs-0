From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.ms-windows-ai-studio.windows-ai-studio: 1.6.18 -> 1.6.20
Date: Fri, 13 Nov 2026 03:20:17 +0000
Message-ID: <587492.patch.56bac00f40f7@nixpkgs.nixlore.dev>
In-Reply-To: <587492@nixpkgs.nixlore.dev>
References: <587492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587492/commits/56bac00f40f727d33803844cb1805ea9610ac622
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ms-windows-ai-studio.windows-ai-studio/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/ms-windows-ai-studio.windows-ai-studio/default.nix b/pkgs/applications/editors/vscode/extensions/ms-windows-ai-studio.windows-ai-studio/default.nix
index 07f51ea22b17..1f6ec1048898 100644
--- a/pkgs/applications/editors/vscode/extensions/ms-windows-ai-studio.windows-ai-studio/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/ms-windows-ai-studio.windows-ai-studio/default.nix
@@ -7,8 +7,8 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = {
     name = "windows-ai-studio";
     publisher = "ms-windows-ai-studio";
-    version = "1.6.18";
-    hash = "sha256-zkEO5NtC8rKkuu9kb515H1OOWRIFDGgdqVkNFbh2/Co=";
+    version = "1.6.20";
+    hash = "sha256-TObR2rXpFKnniGYEA4TLr+GktMULFjoo/CKG3j1CXFk=";
   };
 
   meta = {
