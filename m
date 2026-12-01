From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.kilocode.kilo-code: 7.8.32 -> 7.8.40
Date: Tue, 01 Dec 2026 22:30:03 +0000
Message-ID: <596312.patch.e9664b71fd3a@nixpkgs.nixlore.dev>
In-Reply-To: <596312@nixpkgs.nixlore.dev>
References: <596312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596312/commits/e9664b71fd3a350434a677990a29c4db62249be5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/kilocode.kilo-code/default.nix      | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/kilocode.kilo-code/default.nix b/pkgs/applications/editors/vscode/extensions/kilocode.kilo-code/default.nix
index 48af89d63049..fbdcb4238e87 100644
--- a/pkgs/applications/editors/vscode/extensions/kilocode.kilo-code/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/kilocode.kilo-code/default.nix
@@ -12,22 +12,22 @@ vscode-utils.buildVscodeMarketplaceExtension {
       sources = {
         "x86_64-linux" = {
           arch = "linux-x64";
-          hash = "sha256-HPqOFAwJ8lpElNqDwDIjBTgVFJTFt23HxlQKYjM4jLQ=";
+          hash = "sha256-bcH9fAvXzH6sNdAN8FUzp2VLueijOPhr4w1ugG6QcyU=";
         };
         "aarch64-linux" = {
           arch = "linux-arm64";
-          hash = "sha256-s45O0cEjUOBN00hbzJRQYTXcRJn3EPQ0kedHS4NaI94=";
+          hash = "sha256-OLaxXPLGUHcqJaaXjb4pjW26LgVNpKlzpJ593ZIga2I=";
         };
         "aarch64-darwin" = {
           arch = "darwin-arm64";
-          hash = "sha256-YSHGnkXJparyUq/GhPuo1nUMAX520nnHUpSjS6Ykylk=";
+          hash = "sha256-MNJ/DthQSMsSD1s/LZWdxTxYJq8uiA3G5sRgEiBD8A0=";
         };
       };
     in
     {
       publisher = "kilocode";
       name = "Kilo-Code";
-      version = "7.8.32";
+      version = "7.8.40";
     }
     // sources.${stdenv.hostPlatform.system}
       or (throw "Unsupported system ${stdenv.hostPlatform.system}");
