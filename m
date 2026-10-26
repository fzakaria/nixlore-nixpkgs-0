From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.astral-sh.ty: 2026.78.0 -> 2026.84.0
Date: Mon, 26 Oct 2026 15:29:07 +0000
Message-ID: <579273.patch.301040a5214d@nixpkgs.nixlore.dev>
In-Reply-To: <579273@nixpkgs.nixlore.dev>
References: <579273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579273/commits/301040a5214d8c9e27519bbf523d9b6b5baf979c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vscode/extensions/astral-sh.ty/default.nix    | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix b/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix
index 27d6d51ff81e..ba63ebf47aa8 100644
--- a/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/astral-sh.ty/default.nix
@@ -12,22 +12,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-jAqPR49NcmyM8/3juSRJ0DalC3eo2HZpEihfVqkQtoo=";
+          hash = "sha256-lNQb6rTEvCn/ngaSbFMATt5WeivLlIbgFP9+qSutnwc=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-E+hEYxBJ+8WfqPegV5oV1AhljXJUYPbVVk0XJRkxwkY=";
+          hash = "sha256-nKPD3ZRB7D0D/WTQVHrAlSX0AY7pv4cGPleUde6pXY0=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-imWomRRN1Co6idsQbOetFxM96ZZMKzE0W5nz3ULyk7Q=";
+          hash = "sha256-HdxTP3KL+BX5tQ63/eea7gNRP6YsSCv/Hnm0kC5c3bc=";
         };
       };
     in
     {
       name = "ty";
       publisher = "astral-sh";
-      version = "2026.78.0";
+      version = "2026.84.0";
     }
     // sources.${stdenvNoCC.hostPlatform.system}
       or (throw "Unsupported system ${stdenvNoCC.hostPlatform.system}");
