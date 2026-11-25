From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.tombi-toml.tombi: 1.11.2 -> 1.11.3
Date: Wed, 25 Nov 2026 19:12:40 +0000
Message-ID: <593236.patch.2a3d33e32113@nixpkgs.nixlore.dev>
In-Reply-To: <593236@nixpkgs.nixlore.dev>
References: <593236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593236/commits/2a3d33e321139b8a414f667ac7eaad7e6b263b75
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../vscode/extensions/tombi-toml.tombi/default.nix        | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix b/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix
index b583e9f6613c..f8f7006fdae1 100644
--- a/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/tombi-toml.tombi/default.nix
@@ -7,15 +7,15 @@
 let
   supported = {
     x86_64-linux = {
-      hash = "sha256-2LeIIUd3rl/97uEOIsOmJ7I3Htxw5zgJ2NsSoQMF784=";
+      hash = "sha256-M9rpB2W+r8ztmCHmfnbMCiKlsXesC1e5jWgoMOCIbR4=";
       arch = "linux-x64";
     };
     aarch64-linux = {
-      hash = "sha256-xHdU87SXWDqWtRBKmajh3Ymyn3FeMPbNrENxmHiWbvQ=";
+      hash = "sha256-XhJ4ZAzTyW8aMf3iTtgNZkSasRRq/kGSt6jrGdwfu7Q=";
       arch = "linux-arm64";
     };
     aarch64-darwin = {
-      hash = "sha256-+NJfVDJX/gHa8/mK9I/2T1MZIlaywxnxLQ9T52sFDCI=";
+      hash = "sha256-ky6kGUwZ4Wuplwsl+0gofCi4J0TdAnCsH7fcQ7UEN6Y=";
       arch = "darwin-arm64";
     };
   };
@@ -30,7 +30,7 @@ vscode-utils.buildVscodeMarketplaceExtension {
   mktplcRef = base // {
     name = "tombi";
     publisher = "tombi-toml";
-    version = "1.11.2";
+    version = "1.11.3";
   };
   meta = {
     description = "TOML Language Server";
