From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.astral-sh.ty: 2026.92.0 -> 2026.122.0
Date: Mon, 30 Nov 2026 14:47:08 +0000
Message-ID: <595595.patch.30b7430ce275@nixpkgs.nixlore.dev>
In-Reply-To: <595595@nixpkgs.nixlore.dev>
References: <595595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595595/commits/30b7430ce2758d618155fe213f42defe91f32af5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/astral-sh.ty/default.nix    | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix b/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix
index c0e8f7fe59f4..4df147ee60bc 100644
--- a/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix
@@ -12,22 +12,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-NQwvWS9tFaUE6haBX9sEgBanMGD12XXmdGdKkGKz7c0=";
+          hash = "sha256-OU+G3qeLA2CzqvLq+iY0P+GTqaqFBcCbxnnopvlaBXY=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-DapGv5Xv/M4sg7HVMXsyxYZaxRbDgowXQ0V0Qs/uENI=";
+          hash = "sha256-emGP/yvnv+plKSQ6B63m795b0G1+UTRdlCM61ano1Ag=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-t4PLLdYCmoqBSCP0FBu+gP7vAK96BQhx1WagcsQWw7I=";
+          hash = "sha256-PLLBPao2EYqIuci5QHCPCVfQCUajrOtg5RdYdwXiPdg=";
         };
       };
     in
     {
       name = "ty";
       publisher = "astral-sh";
-      version = "2026.92.0";
+      version = "2026.122.0";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
