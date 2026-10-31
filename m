From: "kashw2" <supra4keanu@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eas-cli: 24.8.0 -> 27.2.0
Date: Sat, 31 Oct 2026 00:34:53 +0000
Message-ID: <581203.patch.56f1297ba4a0@nixpkgs.nixlore.dev>
In-Reply-To: <581203@nixpkgs.nixlore.dev>
References: <581203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581203/commits/56f1297ba4a0a628aee64cd4953858b45ff0dafb
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/expo/eas-cli/releases/tag/v27.2.0
---
 pkgs/by-name/ea/eas-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
index e208bc5be8c4..7c23ee996afd 100644
--- a/pkgs/by-name/ea/eas-cli/package.nix
+++ b/pkgs/by-name/ea/eas-cli/package.nix
@@ -11,12 +11,12 @@
   python3,
 }:
 let
-  version = "24.8.0";
+  version = "27.2.0";
   src = fetchFromGitHub {
     owner = "expo";
     repo = "eas-cli";
     rev = "v${version}";
-    hash = "sha256-HypTLf16HxL2Jile5ACulNJw8L6Xr+Bxgt6eNFRWYo8=";
+    hash = "sha256-esdKou1O5ZiJqUsd8bFVmz8mVqq7wJdV7Lj6FdxB7kY=";
 
     # Remove after upstream updates to Yarn 4.15
     # https://github.com/expo/eas-cli/blob/main/package.json#L38
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = yarn-berry_4.fetchYarnBerryDeps {
     inherit src missingHashes;
-    hash = "sha256-oSy6t6vDeFVfkUp6Dw5PNt1+6MXx2FQIEnzJCPW0ufw=";
+    hash = "sha256-cvr/hSI7VZepRt6uz7J2gkzPaWXq9kjJImTDM+dfOGs=";
   };
 
   nativeBuildInputs = [
