From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] eas-cli: 20.4.0 -> 24.8.0
Date: Mon, 28 Sep 2026 21:23:56 +0000
Message-ID: <568029.patch.3d018663f926@nixpkgs.nixlore.dev>
In-Reply-To: <568029@nixpkgs.nixlore.dev>
References: <568029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568029/commits/3d018663f926191ae863a714cb9d0021bc0ad485
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/expo/eas-cli/compare/v20.4.0...v24.8.0

Changelog: https://github.com/expo/eas-cli/releases/tag/v24.8.0
---
 pkgs/by-name/ea/eas-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ea/eas-cli/package.nix b/pkgs/by-name/ea/eas-cli/package.nix
index 3f61e5f469ea..69a2d1e6364d 100644
--- a/pkgs/by-name/ea/eas-cli/package.nix
+++ b/pkgs/by-name/ea/eas-cli/package.nix
@@ -11,12 +11,12 @@
   python3,
 }:
 let
-  version = "20.4.0";
+  version = "24.8.0";
   src = fetchFromGitHub {
     owner = "expo";
     repo = "eas-cli";
     rev = "v${version}";
-    hash = "sha256-WfzCV304xgTqiKBCsZc5rnzaC+UHA6c155FG+HWBY7s=";
+    hash = "sha256-HypTLf16HxL2Jile5ACulNJw8L6Xr+Bxgt6eNFRWYo8=";
 
     # Remove after upstream updates to Yarn 4.15
     # https://github.com/expo/eas-cli/blob/main/package.json#L38
@@ -48,7 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   yarnOfflineCache = yarn-berry_4.fetchYarnBerryDeps {
     inherit src missingHashes;
-    hash = "sha256-Iqdk0MpXeiKm5hgF68XOKvl0a+5LpXsNNcelCcbfj3s=";
+    hash = "sha256-oSy6t6vDeFVfkUp6Dw5PNt1+6MXx2FQIEnzJCPW0ufw=";
   };
 
   nativeBuildInputs = [
