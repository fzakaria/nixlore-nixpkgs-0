From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hexpatch: 1.12.6 -> 1.13.0
Date: Tue, 21 Jul 2026 18:25:44 +0000
Message-ID: <544302.patch.74f03a7efa32@nixpkgs.nixlore.dev>
In-Reply-To: <544302@nixpkgs.nixlore.dev>
References: <544302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544302/commits/74f03a7efa32e5150f0bb4c49d144bc0136d25a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hexpatch/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/he/hexpatch/package.nix b/pkgs/by-name/he/hexpatch/package.nix
index a9b7ca3f44a3..2587067b30f0 100644
--- a/pkgs/by-name/he/hexpatch/package.nix
+++ b/pkgs/by-name/he/hexpatch/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hexpatch";
-  version = "1.12.6";
+  version = "1.13.0";
 
   src = fetchFromGitHub {
     owner = "Etto48";
     repo = "HexPatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-72OfAQxQJqiaihSZ0QhKJAsnL0ILkdfwr9k7cSb6Obw=";
+    hash = "sha256-MJNTqCesHGuKkTu3igvU5XSfZRHh2BTabfJmE62+hh4=";
   };
 
-  cargoHash = "sha256-8iE9fDereQuQD02hI6UmvOa8JlFyoMZ++4yALKLLPzU=";
+  cargoHash = "sha256-AUrYy63WLgibbsD4nHexNwQBQaqJi6645OFMM2phglc=";
 
   nativeBuildInputs = [
     cmake
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     '';
     homepage = "https://etto48.github.io/HexPatch/";
     changelog = "https://github.com/Etto48/HexPatch/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.mit;
+    license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ ratcornu ];
     mainProgram = "hexpatch";
   };
