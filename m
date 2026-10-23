From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] liteparse: 2.15.1 -> 2.17.0
Date: Fri, 23 Oct 2026 13:43:57 +0000
Message-ID: <577874.patch.fe2b64daec04@nixpkgs.nixlore.dev>
In-Reply-To: <577874@nixpkgs.nixlore.dev>
References: <577874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577874/commits/fe2b64daec04daba0214cfbe35ee95c901913a19
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/liteparse/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/liteparse/package.nix b/pkgs/by-name/li/liteparse/package.nix
index 8c1a697c810e..1202f9643cf8 100644
--- a/pkgs/by-name/li/liteparse/package.nix
+++ b/pkgs/by-name/li/liteparse/package.nix
@@ -64,14 +64,14 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "liteparse";
-  version = "2.15.1";
+  version = "2.17.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "run-llama";
     repo = "liteparse";
     tag = "crates-v${finalAttrs.version}";
-    hash = "sha256-fTW5LhNTaz+Hum3dUlm5MOn0jt7OWP7HGU/pgE5AG0Q=";
+    hash = "sha256-46q3sGRM37lgmQ7GiVXwIhUR/Do08fwRXCU7UJNEuMc=";
   };
 
   postPatch = ''
@@ -106,7 +106,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     tesseract
   ];
 
-  cargoHash = "sha256-cDUZI8ZOtE09f8Ytz/g5ArJsKoNUoRzFIHI9PMxUyEc=";
+  cargoHash = "sha256-eD96m1HRiC25+muqUZNPybloOUYbBE2+JQWHXKiTe+s=";
   cargoBuildFlags = [
     "--package"
     "liteparse"
