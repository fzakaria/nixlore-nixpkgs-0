From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] hevi: switch from github to codeberg source
Date: Wed, 02 Sep 2026 23:15:31 +0000
Message-ID: <559318.patch.6b776eea8142@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/6b776eea81429d33c8c6dd230f04c59ce0e7b587
X-GitHub-Login: raducu427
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
