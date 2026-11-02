From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-release: 1.1.6 -> 1.1.7
Date: Mon, 02 Nov 2026 23:37:37 +0000
Message-ID: <582469.patch.08e49b955bad@nixpkgs.nixlore.dev>
In-Reply-To: <582469@nixpkgs.nixlore.dev>
References: <582469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582469/commits/08e49b955bad8e955beff36580effabcdf6939fc
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d8bbcca1e07e48c04ee2b71d885f108b740e5dcd)
---
 pkgs/by-name/ca/cargo-release/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-release/package.nix b/pkgs/by-name/ca/cargo-release/package.nix
index c6cc9564e60c..59112af82e22 100644
--- a/pkgs/by-name/ca/cargo-release/package.nix
+++ b/pkgs/by-name/ca/cargo-release/package.nix
@@ -13,16 +13,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-release";
-  version = "1.1.6";
+  version = "1.1.7";
 
   src = fetchFromGitHub {
     owner = "crate-ci";
     repo = "cargo-release";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-w+7kvJQBlb40W+vRAXmySOaL513501fj25PkWI8lQTw=";
+    hash = "sha256-mchPi5n+4Noykl2GUXNeLAKCMbxCU+mXBbk+bLav1rM=";
   };
 
-  cargoHash = "sha256-rU8HQBrK/0aRCz5hvUQCMxRCbP2N98S+0gvVNqkap7s=";
+  cargoHash = "sha256-c+cyxqkRNUZYSbd+w9fjgGgfHN1WWCbvYZidhOEGUds=";
 
   nativeBuildInputs = [
     pkg-config
