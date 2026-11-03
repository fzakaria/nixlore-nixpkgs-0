From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maa-cli: 0.7.7 -> 0.7.8
Date: Tue, 03 Nov 2026 15:27:07 +0000
Message-ID: <582723.patch.28ffcc1cff1a@nixpkgs.nixlore.dev>
In-Reply-To: <582723@nixpkgs.nixlore.dev>
References: <582723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582723/commits/28ffcc1cff1a9568bb973754c1973032726ccff1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/maa-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ma/maa-cli/package.nix b/pkgs/by-name/ma/maa-cli/package.nix
index decd37aa9dc1..802b24048418 100644
--- a/pkgs/by-name/ma/maa-cli/package.nix
+++ b/pkgs/by-name/ma/maa-cli/package.nix
@@ -14,13 +14,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "maa-cli";
-  version = "0.7.7";
+  version = "0.7.8";
 
   src = fetchFromGitHub {
     owner = "MaaAssistantArknights";
     repo = "maa-cli";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-mV9RBqNyM8VD2b8k31d+Rydl8RxixM8DPhLUu61Tqx4=";
+    hash = "sha256-5qfA37es0wgVV8c8RqLrG4dtqc4T12w1OXf220h+eio=";
   };
 
   nativeBuildInputs = [
@@ -37,7 +37,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   buildNoDefaultFeatures = true;
   buildFeatures = [ "git2" ];
 
-  cargoHash = "sha256-8jURI0gZej9uemgRiNALlOSV2dwc71LT8S+0lQNTmV8=";
+  cargoHash = "sha256-TQIW+1BiOcTSx9XjitE8nqPet2KKg2TMDbx0I5jasUw=";
 
   # maa-cli would only search libMaaCore.so and resources in itself's path
   # https://github.com/MaaAssistantArknights/maa-cli/issues/67
