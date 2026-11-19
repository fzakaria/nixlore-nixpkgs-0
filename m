From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speakeasy-cli: 1.806.0 -> 1.813.1
Date: Thu, 19 Nov 2026 14:04:34 +0000
Message-ID: <590473.patch.37bcb43e7c96@nixpkgs.nixlore.dev>
In-Reply-To: <590473@nixpkgs.nixlore.dev>
References: <590473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590473/commits/37bcb43e7c963aadfdf25a745cb566aa443d97df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speakeasy-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/speakeasy-cli/package.nix b/pkgs/by-name/sp/speakeasy-cli/package.nix
index 6a11bc8fd96c..39ad9a88eb65 100644
--- a/pkgs/by-name/sp/speakeasy-cli/package.nix
+++ b/pkgs/by-name/sp/speakeasy-cli/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "speakeasy-cli";
-  version = "1.806.0";
+  version = "1.813.1";
 
   sourceRoot = ".";
   src =
@@ -33,15 +33,15 @@ stdenv.mkDerivation (finalAttrs: {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://github.com/speakeasy-api/speakeasy/releases/download/v${finalAttrs.version}/speakeasy_linux_amd64.zip";
-        hash = "sha256-wmbL+ycQFjPvu8gfPiZ5UjtzXWMbClqCQgOrK7Q8iB8=";
+        hash = "sha256-dj2F7bge4HOmvtwbBCDXn65ggPnICsVZ6XcamnGmKdw=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://github.com/speakeasy-api/speakeasy/releases/download/v${finalAttrs.version}/speakeasy_darwin_arm64.zip";
-        hash = "sha256-Dog9dtsNjmg4NMoSTB3NC0z8UiircaWA4EW6vN+jCN4=";
+        hash = "sha256-4dI3id7Ner/ndq+18VdFX6IQcrV263a2zkP4Plomz54=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://github.com/speakeasy-api/speakeasy/releases/download/v${finalAttrs.version}/speakeasy_linux_arm64.zip";
-        hash = "sha256-TG9yzGTtW1GAgwsRjJO1yNewjKREqkuBzXbajVjVMzk=";
+        hash = "sha256-Uyp8cZwOADjtVj1sW6daSceQftLN9DTp/PuoBstA1ck=";
       };
     };
     updateScript = writeShellScript "update-speakeasy" ''
