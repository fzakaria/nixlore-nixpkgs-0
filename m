From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hexpatch: 1.13.0 -> 1.13.1
Date: Sun, 06 Sep 2026 07:16:22 +0000
Message-ID: <560448.patch.b4171e8a5d26@nixpkgs.nixlore.dev>
In-Reply-To: <560448@nixpkgs.nixlore.dev>
References: <560448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560448/commits/b4171e8a5d2613662718e291cc875a676d5751a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/he/hexpatch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/he/hexpatch/package.nix b/pkgs/by-name/he/hexpatch/package.nix
index 2587067b30f0..5db0a2954fe6 100644
--- a/pkgs/by-name/he/hexpatch/package.nix
+++ b/pkgs/by-name/he/hexpatch/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hexpatch";
-  version = "1.13.0";
+  version = "1.13.1";
 
   src = fetchFromGitHub {
     owner = "Etto48";
     repo = "HexPatch";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MJNTqCesHGuKkTu3igvU5XSfZRHh2BTabfJmE62+hh4=";
+    hash = "sha256-t6iwJxtQBVYqrTcScITSjj3rs/3tIkQ/+udy3C8UhZo=";
   };
 
-  cargoHash = "sha256-AUrYy63WLgibbsD4nHexNwQBQaqJi6645OFMM2phglc=";
+  cargoHash = "sha256-fgLhsJGPF0EjhP0NnIM3+XtD2Y+lYWqvGnQgrWIb2aY=";
 
   nativeBuildInputs = [
     cmake
