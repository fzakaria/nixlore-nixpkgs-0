From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.astral-sh.ty: 2026.84.0 -> 2026.92.0
Date: Sat, 07 Nov 2026 06:52:47 +0000
Message-ID: <584309.patch.52be2d162c16@nixpkgs.nixlore.dev>
In-Reply-To: <584309@nixpkgs.nixlore.dev>
References: <584309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584309/commits/52be2d162c163de26f759181bb3adf085d1c01d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/astral-sh.ty/default.nix    | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix b/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix
index ba63ebf47aa8..c0e8f7fe59f4 100644
--- a/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix
@@ -12,22 +12,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-lNQb6rTEvCn/ngaSbFMATt5WeivLlIbgFP9+qSutnwc=";
+          hash = "sha256-NQwvWS9tFaUE6haBX9sEgBanMGD12XXmdGdKkGKz7c0=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-nKPD3ZRB7D0D/WTQVHrAlSX0AY7pv4cGPleUde6pXY0=";
+          hash = "sha256-DapGv5Xv/M4sg7HVMXsyxYZaxRbDgowXQ0V0Qs/uENI=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-HdxTP3KL+BX5tQ63/eea7gNRP6YsSCv/Hnm0kC5c3bc=";
+          hash = "sha256-t4PLLdYCmoqBSCP0FBu+gP7vAK96BQhx1WagcsQWw7I=";
         };
       };
     in
     {
       name = "ty";
       publisher = "astral-sh";
-      version = "2026.84.0";
+      version = "2026.92.0";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
