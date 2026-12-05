From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.tombi-toml.tombi: 1.11.3 -> 1.11.4
Date: Sat, 05 Dec 2026 18:06:09 +0000
Message-ID: <598051.patch.74453386f168@nixpkgs.nixlore.dev>
In-Reply-To: <598051@nixpkgs.nixlore.dev>
References: <598051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598051/commits/74453386f16868a24f9ffe90184ace7548a70c75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/tombi-toml.tombi/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix b/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix
index f8f7006fdae1..45fb49bdb777 100644
--- a/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix
@@ -7,15 +7,15 @@
 let
   supported = {
     x86_64-linux = {
-      hash = "sha256-M9rpB2W+r8ztmCHmfnbMCiKlsXesC1e5jWgoMOCIbR4=";
+      hash = "sha256-Og7X6sGSdK4yofZScKVaSu5ZOMxLjiyteZRTaLrNQyQ=";
       arch = "linux-x64";
     };
     aarch64-linux = {
-      hash = "sha256-XhJ4ZAzTyW8aMf3iTtgNZkSasRRq/kGSt6jrGdwfu7Q=";
+      hash = "sha256-G8QsXe0ikbnLO1qGsYeHyKHnpio8rTfrVPwPLytakJY=";
       arch = "linux-arm64";
     };
     aarch64-darwin = {
-      hash = "sha256-ky6kGUwZ4Wuplwsl+0gofCi4J0TdAnCsH7fcQ7UEN6Y=";
+      hash = "sha256-WSqq71dddh7VggTPUCkJF1z5GfzUvLCN4fNTYtGNDE4=";
       arch = "darwin-arm64";
     };
   };
@@ -30,7 +30,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = base // {
     name = "tombi";
     publisher = "tombi-toml";
-    version = "1.11.3";
+    version = "1.11.4";
   };
   meta = {
     description = "TOML Language Server";
