From: "Kirill Radzikhovskyy" <kirillrdy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gel: 7.7.0 -> 7.10.2
Date: Sat, 13 Dec 2025 21:56:25 +0000
Message-ID: <470552.patch.4d62aa6576c3@nixpkgs.nixlore.dev>
In-Reply-To: <470552@nixpkgs.nixlore.dev>
References: <470552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470552/commits/4d62aa6576c3a021b0ce2f69481e1a0dc79e1892
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/geldata/gel-cli/compare/v7.7.0...v7.10.2
---
 pkgs/by-name/ge/gel/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ge/gel/package.nix b/pkgs/by-name/ge/gel/package.nix
index e3d3056a7f37..00adee1a1533 100644
--- a/pkgs/by-name/ge/gel/package.nix
+++ b/pkgs/by-name/ge/gel/package.nix
@@ -16,18 +16,18 @@
 }:
 rustPlatform.buildRustPackage rec {
   pname = "gel";
-  version = "7.7.0";
+  version = "7.10.2";
 
   src = fetchFromGitHub {
     owner = "geldata";
     repo = "gel-cli";
     tag = "v${version}";
-    hash = "sha256-4dFajTGYczolQXnpcRBPWCD68EUiPVDRGIMwGh/K2UY=";
+    hash = "sha256-Fy4J7puunqB5TeUsafnOotoWNvtTGiMJZ06YII14zIM=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-4LLGg+f8Q7jskQr/wY0eCDkn9bC+zDpMvyF5D0A1oG4=";
+    hash = "sha256-VRZjI8C0u+6MkQgzt0PApeUtrGR5UqvnLZxityMGnDo=";
   };
 
   nativeBuildInputs = [
@@ -68,6 +68,7 @@ rustPlatform.buildRustPackage rec {
   meta = {
     description = "Gel cli";
     homepage = "https://docs.geldata.com/reference/cli";
+    changelog = "https://github.com/geldata/gel-cli/compare/v7.7.0...v7.10.2";
     license = with lib.licenses; [
       asl20
       # or
