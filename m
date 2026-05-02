From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] speakeasy-cli: 1.803.2 -> 1.806.0
Date: Sat, 02 May 2026 12:15:00 +0000
Message-ID: <515858.patch.97652896fd8a@nixpkgs.nixlore.dev>
In-Reply-To: <515858@nixpkgs.nixlore.dev>
References: <515858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515858/commits/97652896fd8a4fdc484243cb874a3bd8309ce278
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speakeasy-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/speakeasy-cli/package.nix b/pkgs/by-name/sp/speakeasy-cli/package.nix
index bc00ed70fe6f..6a11bc8fd96c 100644
--- a/pkgs/by-name/sp/speakeasy-cli/package.nix
+++ b/pkgs/by-name/sp/speakeasy-cli/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "speakeasy-cli";
-  version = "1.803.2";
+  version = "1.806.0";
 
   sourceRoot = ".";
   src =
@@ -33,15 +33,15 @@ stdenv.mkDerivation (finalAttrs: {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://github.com/speakeasy-api/speakeasy/releases/download/v${finalAttrs.version}/speakeasy_linux_amd64.zip";
-        hash = "sha256-uOzbbV0c0WkBwTn7tYJwwWCQLZ5ISP5unpowPktrP1I=";
+        hash = "sha256-wmbL+ycQFjPvu8gfPiZ5UjtzXWMbClqCQgOrK7Q8iB8=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://github.com/speakeasy-api/speakeasy/releases/download/v${finalAttrs.version}/speakeasy_darwin_arm64.zip";
-        hash = "sha256-dcizCH4nINA2ZOnRury6HO3011MsxA2sURXDARNfCBM=";
+        hash = "sha256-Dog9dtsNjmg4NMoSTB3NC0z8UiircaWA4EW6vN+jCN4=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://github.com/speakeasy-api/speakeasy/releases/download/v${finalAttrs.version}/speakeasy_linux_arm64.zip";
-        hash = "sha256-41r3gQkeqQodWkhY9udpNHRf22Lxy5Oyc4BMAtQhOME=";
+        hash = "sha256-TG9yzGTtW1GAgwsRjJO1yNewjKREqkuBzXbajVjVMzk=";
       };
     };
     updateScript = writeShellScript "update-speakeasy" ''
