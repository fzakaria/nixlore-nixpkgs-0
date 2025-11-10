From: "brittonr" <b@robitzs.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] goose-cli: 1.11.0 -> 1.13.1
Date: Mon, 10 Nov 2025 10:11:59 +0000
Message-ID: <460299.patch.fa7605c459f7@nixpkgs.nixlore.dev>
In-Reply-To: <460299@nixpkgs.nixlore.dev>
References: <460299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460299/commits/fa7605c459f7166088c228678f9f4da5d1632093
X-GitHub-Login: brittonr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/goose-cli/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/goose-cli/package.nix b/pkgs/by-name/go/goose-cli/package.nix
index b8869a459448..cc8df032b783 100644
--- a/pkgs/by-name/go/goose-cli/package.nix
+++ b/pkgs/by-name/go/goose-cli/package.nix
@@ -27,16 +27,16 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "goose-cli";
-  version = "1.11.0";
+  version = "1.13.1";
 
   src = fetchFromGitHub {
     owner = "block";
     repo = "goose";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-0pDJp/sWFn16HlWU+OYk0K9kIbNohC8NckZywinBRH8=";
+    hash = "sha256-61MFtAhz7yq2wStNWDIlBo+OubBVor0NnpOAX8nQ8K0=";
   };
 
-  cargoHash = "sha256-bspPOgMEnSjICJWIicrD7B+APuUvlVZFarpwzzdLwPc=";
+  cargoHash = "sha256-YR/QUEE+EbwytiL0xkCr/EYE0O2/B/KmuLaF6TA7N6I=";
 
   nativeBuildInputs = [
     pkg-config
@@ -110,6 +110,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       cloudripper
       thardin
+      brittonr
     ];
     platforms = lib.platforms.linux ++ lib.platforms.darwin;
   };
