From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hevi: switch from github to codeberg source
Date: Tue, 18 Aug 2026 04:06:39 +0000
Message-ID: <553794.patch.470ce24daee6@nixpkgs.nixlore.dev>
In-Reply-To: <553794@nixpkgs.nixlore.dev>
References: <553794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553794/commits/470ce24daee634e105b4ea3f123a51e3bf11162a
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

as per the readme of the github repo:

> This repo was migrated to codeberg. The github repo is not a mirror.
> It won't receive any new commits. Please use the new repo.

the github repo is also now archived.
---
 pkgs/by-name/he/hevi/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/he/hevi/package.nix b/pkgs/by-name/he/hevi/package.nix
index b1a6bae5167b..e5c031b16d0e 100644
--- a/pkgs/by-name/he/hevi/package.nix
+++ b/pkgs/by-name/he/hevi/package.nix
@@ -1,6 +1,6 @@
 {
   callPackage,
-  fetchFromGitHub,
+  fetchFromCodeberg,
   lib,
   stdenv,
   zig_0_13,
@@ -13,8 +13,8 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "hevi";
   version = "1.1.0";
 
-  src = fetchFromGitHub {
-    owner = "Arnau478";
+  src = fetchFromCodeberg {
+    owner = "arnauc";
     repo = "hevi";
     tag = "v${finalAttrs.version}";
     hash = "sha256-wnpuM2qlbeDIupDPQPKdWmjAKepCG0+u3uxcLDFB09w=";
@@ -30,7 +30,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Hex viewer";
-    homepage = "https://github.com/Arnau478/hevi";
+    homepage = "https://codeberg.org/arnauc/hevi";
     license = lib.licenses.gpl3Only;
     maintainers = [ lib.maintainers.jmbaur ];
     mainProgram = "hevi";
