From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] speakeasy-cli: 1.802.0 -> 1.803.2
Date: Mon, 26 Oct 2026 18:37:11 +0000
Message-ID: <579338.patch.d369aa789f36@nixpkgs.nixlore.dev>
In-Reply-To: <579338@nixpkgs.nixlore.dev>
References: <579338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579338/commits/d369aa789f3676b361cccbfb05d88d499bbd3157
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sp/speakeasy-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sp/speakeasy-cli/package.nix b/pkgs/by-name/sp/speakeasy-cli/package.nix
index 204c75cd154d..bc00ed70fe6f 100644
--- a/pkgs/by-name/sp/speakeasy-cli/package.nix
+++ b/pkgs/by-name/sp/speakeasy-cli/package.nix
@@ -11,7 +11,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "speakeasy-cli";
-  version = "1.802.0";
+  version = "1.803.2";
 
   sourceRoot = ".";
   src =
@@ -33,15 +33,15 @@ stdenv.mkDerivation (finalAttrs: {
     sources = {
       "x86_64-linux" = fetchurl {
         url = "https://github.com/speakeasy-api/speakeasy/releases/download/v${finalAttrs.version}/speakeasy_linux_amd64.zip";
-        hash = "sha256-U6Cxas9OxE2aKybaPBC0vF7MSHxf3nOvUFOagUTmWt8=";
+        hash = "sha256-uOzbbV0c0WkBwTn7tYJwwWCQLZ5ISP5unpowPktrP1I=";
       };
       "aarch64-darwin" = fetchurl {
         url = "https://github.com/speakeasy-api/speakeasy/releases/download/v${finalAttrs.version}/speakeasy_darwin_arm64.zip";
-        hash = "sha256-wxCqjKm0TtrtP2rnJrDU+ohS8Bbu3UaoqN6RVT9Hb8Q=";
+        hash = "sha256-dcizCH4nINA2ZOnRury6HO3011MsxA2sURXDARNfCBM=";
       };
       "aarch64-linux" = fetchurl {
         url = "https://github.com/speakeasy-api/speakeasy/releases/download/v${finalAttrs.version}/speakeasy_linux_arm64.zip";
-        hash = "sha256-q6zoesHV4JZKd+bX89Ahz72toaeSoJtmtprl4j9rNRE=";
+        hash = "sha256-41r3gQkeqQodWkhY9udpNHRf22Lxy5Oyc4BMAtQhOME=";
       };
     };
     updateScript = writeShellScript "update-speakeasy" ''
