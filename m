From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] miro: 0.10.1 -> 0.12.0
Date: Tue, 03 Nov 2026 12:34:42 +0000
Message-ID: <582667.patch.04bb6a6e4465@nixpkgs.nixlore.dev>
In-Reply-To: <582667@nixpkgs.nixlore.dev>
References: <582667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582667/commits/04bb6a6e4465d67f4ce212dea71940521d8026fa
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/miro/package.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/miro/package.nix b/pkgs/by-name/mi/miro/package.nix
index ac7d16ad6f87..0d5b0fdcd948 100644
--- a/pkgs/by-name/mi/miro/package.nix
+++ b/pkgs/by-name/mi/miro/package.nix
@@ -18,21 +18,23 @@
   libarchive,
   brotli,
   versionCheckHook,
+  gtk3,
+  xdotool,
   nix-update-script,
 }:
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "miro";
-  version = "0.10.1";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "vincent-uden";
     repo = "miro";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aCXPaUir4sd27S9CEdPbgaas2mstAxONcIWmZMpX6a8=";
+    hash = "sha256-crDsYiuAOp4uJpwn1eVB3gOedkn+IHHxerKAX8AcvUc=";
   };
 
-  cargoHash = "sha256-/XlkdtZNx05WgdlHZ2WWUrjadiAUJz6x25jSKiO/H34=";
+  cargoHash = "sha256-ww0VUDCKslHoOhnBlAQu4vO8M3hX78wEgl16vBLp4KE=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
@@ -54,6 +56,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     tesseract
     libarchive
     brotli
+    gtk3
+    xdotool
   ];
 
   env = {
