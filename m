From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] criterion: 2.4.2 -> 2.4.3
Date: Sun, 26 Oct 2025 03:43:55 +0000
Message-ID: <455711.patch.56e9b39daca0@nixpkgs.nixlore.dev>
In-Reply-To: <455711@nixpkgs.nixlore.dev>
References: <455711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455711/commits/56e9b39daca0f65e4d0f2cd06a41eb24e4d9f7ba
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- https://github.com/Snaipe/Criterion/compare/v2.4.2...v2.4.3
---
 pkgs/by-name/cr/criterion/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/cr/criterion/package.nix b/pkgs/by-name/cr/criterion/package.nix
index ee8814fdeea6..e730cc4e6dc3 100644
--- a/pkgs/by-name/cr/criterion/package.nix
+++ b/pkgs/by-name/cr/criterion/package.nix
@@ -9,6 +9,7 @@
   cmake,
   ninja,
   protobuf,
+  gitMinimal,
   libffi,
   libgit2,
   dyncall,
@@ -38,14 +39,14 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "criterion";
-  version = "2.4.2";
+  version = "2.4.3";
 
   src = fetchFromGitHub {
     owner = "Snaipe";
     repo = "Criterion";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-5GH7AYjrnBnqiSmp28BoaM1Xmy8sPs1atfqJkGy3Yf0=";
+    hash = "sha256-X4m/uCyanS7HLtf6GyK4XuaT5i+HQt1PZC7gd813IVQ=";
   };
 
   nativeBuildInputs = [
@@ -54,6 +55,7 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     pkg-config
     protobuf
+    gitMinimal
   ];
 
   buildInputs = [
