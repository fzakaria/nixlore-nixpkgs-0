From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.visualjj.visualjj: 0.30.0 -> 0.32.1
Date: Wed, 22 Jul 2026 01:37:23 +0000
Message-ID: <544405.patch.5531b2dd755b@nixpkgs.nixlore.dev>
In-Reply-To: <544405@nixpkgs.nixlore.dev>
References: <544405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544405/commits/5531b2dd755b5c03a340238afbc0d65edee4934d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/visualjj.visualjj/default.nix       | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix b/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix
index f07054e2fd07..7b51ab79cf5e 100644
--- a/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/visualjj.visualjj/default.nix
@@ -13,22 +13,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-htZGjy7ZnQLGZUncokGaGHyLpvPM5jzWUvCdnfN1vbM=";
+          hash = "sha256-G9+OpYGXT3mGgYTEcAv8Ls0NwmvX4TX77Cf4UMar3V8=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-rgeNJbl6G2yKAWYW7NarQwVLmd3oZ4YTOVeCUat6ZqQ=";
+          hash = "sha256-Y2c2bYo7+rpsSvpfBc8mv4Nlp7Xl/kM+6FvdoMpr/bI=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-YBapB9XZ1/fUOflFDxZGT9rnPTumHQR/PfmyISHAAkY=";
+          hash = "sha256-K2UEDbfIek8YJhbPHRxNCiSBV0Sj2rdRVospDtFMIds=";
         };
       };
     in
     {
       name = "visualjj";
       publisher = "visualjj";
-      version = "0.30.0";
+      version = "0.32.1";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
