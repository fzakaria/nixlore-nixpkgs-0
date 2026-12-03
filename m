From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tombi: 1.11.3 -> 1.11.4
Date: Thu, 03 Dec 2026 13:11:29 +0000
Message-ID: <597054.patch.ec071b530bdf@nixpkgs.nixlore.dev>
In-Reply-To: <597054@nixpkgs.nixlore.dev>
References: <597054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597054/commits/ec071b530bdf08f5257b3204c48b5aa49eb0fefb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tombi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/to/tombi/package.nix b/pkgs/by-name/to/tombi/package.nix
index cb44d370d302..b2c75714fc81 100644
--- a/pkgs/by-name/to/tombi/package.nix
+++ b/pkgs/by-name/to/tombi/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tombi";
-  version = "1.11.3";
+  version = "1.11.4";
 
   __structuredAttrs = true;
 
@@ -17,7 +17,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tombi-toml";
     repo = "tombi";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vdfrp4NvdfsBxK+0PRluZ8ZbywydqhlqBlSmz5fSJjc=";
+    hash = "sha256-1cffTgZWjr4At/iaJTamncxuuzqKcoxYy1Bk0kj7KXA=";
   };
 
   # Tests relies on the presence of network
@@ -26,7 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--package"
     "tombi-cli"
   ];
-  cargoHash = "sha256-0K6V+hdfr/hpfpTimjGmTpe2mJ9Z//eTLtqdsCtMRoo=";
+  cargoHash = "sha256-eG8j+qYYKoe700ynlECITuuek466c6dCwKI+d9xXMlI=";
 
   postPatch = ''
     substituteInPlace Cargo.toml \
