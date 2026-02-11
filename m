From: "ollybeck" <14896256+ollybeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] opencode-desktop: 1.1.53 -> 1.1.56
Date: Wed, 11 Feb 2026 10:14:51 +0000
Message-ID: <489378.patch.0f9993171f0b@nixpkgs.nixlore.dev>
In-Reply-To: <489378@nixpkgs.nixlore.dev>
References: <489378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489378/commits/0f9993171f0b32f8d9312ce42d7d973db69c9bb4
X-GitHub-Login: adamgrav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/anomalyco/opencode/releases/tag/v1.1.56
---
 pkgs/by-name/op/opencode-desktop/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencode-desktop/package.nix b/pkgs/by-name/op/opencode-desktop/package.nix
index 83127971a25e..90fea1093fd4 100644
--- a/pkgs/by-name/op/opencode-desktop/package.nix
+++ b/pkgs/by-name/op/opencode-desktop/package.nix
@@ -32,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     ;
 
   cargoRoot = "packages/desktop/src-tauri";
-  cargoHash = "sha256-zdqquibtTpMAoY9qjzjGNnq3+GFXKYGj9K3+hKpcsag=";
+  cargoHash = "sha256-4uW6HssksoYxHpDvKEarlh/X36uDXsJeYg6nEcZcLPE=";
   buildAndTestSubdir = finalAttrs.cargoRoot;
 
   nativeBuildInputs = [
