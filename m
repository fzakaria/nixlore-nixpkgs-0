From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] vscode-extensions.astral-sh.ty: 2026.122.0 -> 2026.132.0
Date: Thu, 10 Dec 2026 17:37:18 +0000
Message-ID: <600436.patch.09610f528622@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/09610f528622cb05446c8498b4e3561ed550719d
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/astral-sh.ty/default.nix    | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix b/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix
index 4df147ee60bc..0d01e99252c4 100644
--- a/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix
@@ -12,22 +12,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-OU+G3qeLA2CzqvLq+iY0P+GTqaqFBcCbxnnopvlaBXY=";
+          hash = "sha256-JQtrHBkLncuncSQGQ6K3gyskTBK29pyB6XNUkDZDWA0=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-emGP/yvnv+plKSQ6B63m795b0G1+UTRdlCM61ano1Ag=";
+          hash = "sha256-uw/uBHbk09DEeu0rECMXVULjEPw9QYVk1NMTKkjiZAw=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-PLLBPao2EYqIuci5QHCPCVfQCUajrOtg5RdYdwXiPdg=";
+          hash = "sha256-tJWtJ/3ga9Xd4E4yUtXnCdwoina/GXkpJaox2t9cSN0=";
         };
       };
     in
     {
       name = "ty";
       publisher = "astral-sh";
-      version = "2026.122.0";
+      version = "2026.132.0";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
