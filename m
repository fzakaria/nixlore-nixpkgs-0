From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.tombi-toml.tombi: 1.8.9 -> 1.9.8
Date: Mon, 02 Nov 2026 07:19:38 +0000
Message-ID: <582118.patch.379517fa6803@nixpkgs.nixlore.dev>
In-Reply-To: <582118@nixpkgs.nixlore.dev>
References: <582118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582118/commits/379517fa6803693f1b72ede99d474e5c9a60153d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/tombi-toml.tombi/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix b/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix
index 3814c9982599..7d9d360b81e3 100644
--- a/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix
@@ -7,15 +7,15 @@
 let
   supported = {
     x86_64-linux = {
-      hash = "sha256-pIecZPe2514vlaliUkPL6dzbZmSzApJqkUjRvDVGplc=";
+      hash = "sha256-5N10XAuSHkAbX+PGAkhaTc0XENyvcKhWbAIg7JHpzUo=";
       arch = "linux-x64";
     };
     aarch64-linux = {
-      hash = "sha256-dqF+KY6Nzr4SUfp3ToYN6uNFpA1xXhJAnv0jIgOFnjs=";
+      hash = "sha256-SvBBjzTBXxCJ7Bgq9Hjjsl+E5zZQX7S96zsn9IN658I=";
       arch = "linux-arm64";
     };
     aarch64-darwin = {
-      hash = "sha256-PH4PEjhFS9wzvF2iq1E9OrslYrtag5x6NrBMdALhA4c=";
+      hash = "sha256-nbxYoaoe1tDujzL9qdxPEhF3ICSQDOzSE/lMYh53HnA=";
       arch = "darwin-arm64";
     };
   };
@@ -30,7 +30,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = base // {
     name = "tombi";
     publisher = "tombi-toml";
-    version = "1.8.9";
+    version = "1.9.8";
   };
   meta = {
     description = "TOML Language Server";
